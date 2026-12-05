#!/usr/bin/env bash
# Rebuilds the complete TRNG testing environment from scratch:
#   - clones the three test suites at the exact commits that were verified
#   - builds NIST STS, SP 800-90B and TestU01 (TestU01 installed locally into the project)
#   - builds the TestU01 adapter and runs every self-test
#   - creates the Python virtual environment
#
# Prerequisite (needs your password once, run it yourself):
#   sudo apt update && sudo apt install -y build-essential libbz2-dev libdivsufsort-dev \
#        libjsoncpp-dev libssl-dev libmpfr-dev libgmp-dev python3-venv autoconf automake libtool git
#
# Usage:  bash setup.sh [--skip-venv] [--skip-selftests]
# Safe to re-run: finished steps are skipped.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKIP_VENV=0; SKIP_TESTS=0
for a in "$@"; do
  case "$a" in
    --skip-venv) SKIP_VENV=1 ;;
    --skip-selftests) SKIP_TESTS=1 ;;
    *) echo "unknown option: $a"; exit 2 ;;
  esac
done

# Verified versions (2026-12-05)
STS_URL=https://github.com/terrillmoore/NIST-Statistical-Test-Suite.git
STS_COMMIT=d8421ac6498ba7efdd1833d4f6e7eab72f9e8854
EA_URL=https://github.com/usnistgov/SP800-90B_EntropyAssessment.git
EA_COMMIT=87c104d0ed4cbc96103e7b8b38d6f2c7e0a6b289
TU_URL=https://github.com/umontreal-simul/TestU01-2009.git
TU_COMMIT=57e98bf33880daedc930739c81e39b89a8d24dba

step() { printf '\n==== %s\n' "$*"; }

step "Checking build tools"
missing=()
for c in gcc g++ make git python3; do command -v "$c" >/dev/null || missing+=("$c"); done
for h in bzlib.h divsufsort.h json/json.h openssl/sha.h mpfr.h gmp.h; do
  echo "#include <$h>" | g++ -I/usr/include/jsoncpp -x c++ -E - >/dev/null 2>&1 || missing+=("header:$h")
done
if [ ${#missing[@]} -gt 0 ]; then
  echo "Missing: ${missing[*]}"
  echo "Install the prerequisites listed at the top of this script, then re-run."
  exit 1
fi
echo "OK"

mkdir -p "$ROOT"/data/{python_rng,fpga_raw,fpga_processed} "$ROOT"/suites \
         "$ROOT"/results/{nist_sts,nist_90b,testu01,reports,figures}

fetch() {  # fetch <dir> <url> <commit>   (shallow fetch of one exact commit)
  local dir="$1" url="$2" commit="$3"
  if [ -d "$dir/.git" ]; then
    echo "$dir exists at $(git -C "$dir" rev-parse --short HEAD) (expected ${commit:0:7})"
    return
  fi
  git init -q "$dir"
  git -C "$dir" remote add origin "$url"
  git -C "$dir" fetch -q --depth 1 origin "$commit"
  git -C "$dir" -c advice.detachedHead=false checkout -q FETCH_HEAD
  echo "$dir at $(git -C "$dir" rev-parse --short HEAD)"
}

step "Fetching test suites"
fetch "$ROOT/suites/nist_sts" "$STS_URL" "$STS_COMMIT"
fetch "$ROOT/suites/nist_90b" "$EA_URL" "$EA_COMMIT"
fetch "$ROOT/suites/testu01" "$TU_URL" "$TU_COMMIT"

step "Building NIST STS (sts/assess and sts-fast/assess-fast)"
( cd "$ROOT/suites/nist_sts" && ./setup.sh >/dev/null && make -s -C sts && make -s -C sts-fast ) \
  > "$ROOT/suites/build-sts.log" 2>&1 || { echo "FAILED - see $ROOT/suites/build-sts.log"; exit 1; }
echo "(compiler warnings from the original NIST code are normal; see suites/build-sts.log)"
ls -l "$ROOT/suites/nist_sts/sts/assess" "$ROOT/suites/nist_sts/sts-fast/assess-fast"

step "Building SP 800-90B tools"
make -s -C "$ROOT/suites/nist_90b/cpp" -j"$(nproc)" all > "$ROOT/suites/build-90b.log" 2>&1 \
  || { echo "FAILED - see $ROOT/suites/build-90b.log"; exit 1; }
ls "$ROOT"/suites/nist_90b/cpp/ea_*

step "Building and installing TestU01 into suites/testu01/install"
if [ ! -f "$ROOT/suites/testu01/install/lib/libtestu01.a" ]; then
  # A fresh checkout gives all files ~equal timestamps; make may then think the 2009
  # autotools output is stale and try to regenerate it with autoconf 2.61 (unavailable).
  # Touch generated files in dependency order so the shipped configure is used as-is.
  ( cd "$ROOT/suites/testu01" && touch aclocal.m4 && sleep 1 && touch configure \
      && sleep 1 && find . -name Makefile.in -exec touch {} + && touch include/config.h.in )
  ( cd "$ROOT/suites/testu01" && ./configure -q --prefix="$ROOT/suites/testu01/install" \
      && make -s -j"$(nproc)" && make -s install ) > "$ROOT/suites/build-testu01.log" 2>&1 \
    || { echo "FAILED - see $ROOT/suites/build-testu01.log"; exit 1; }
fi
ls "$ROOT/suites/testu01/install/lib/libtestu01.so"

step "Building TestU01 adapter"
make -s -C "$ROOT/scripts/testu01_adapter" TRNG_HOME="$ROOT"

if [ "$SKIP_TESTS" = 0 ]; then
  step "Self-test 1/3: NIST STS on the digits of pi (10 x 100,000 bits)"
  ( cd "$ROOT/suites/nist_sts/sts" && ../sts-fast/assess-fast 100000 < ../test/data-pi-all-10-streams.txt >/dev/null \
      && grep -q "0.534146     10/10      Frequency" experiments/AlgorithmTesting/finalAnalysisReport.txt \
      && echo "PASS: matches the published reference result" ) || { echo "FAIL: STS reference run"; exit 1; }

  step "Self-test 2/3: SP 800-90B NIST selftest (11 reference files, about 1-2 minutes)"
  ( cd "$ROOT/suites/nist_90b/cpp/selftest" && ./selftest ) | tee /tmp/ea_selftest.$$
  if awk '/Maximum delta/ { if ($NF+0 >= 1e-6) bad=1 } END { exit bad }' /tmp/ea_selftest.$$; then
    echo "PASS: all deltas < 1e-6"
  else
    echo "FAIL: SP 800-90B selftest"; exit 1
  fi
  rm -f /tmp/ea_selftest.$$

  step "Self-test 3/3: TestU01 link test (SmallCrush on xorshift32, ~5 s)"
  "$ROOT/scripts/testu01_adapter/linktest" | grep -E "LINKTEST|All other tests|were passed" \
    && echo "PASS: TestU01 links and runs (xorshift32 is expected to fail some tests)"
fi

if [ "$SKIP_VENV" = 0 ]; then
  step "Python virtual environment (.venv)"
  [ -d "$ROOT/.venv" ] || python3 -m venv "$ROOT/.venv"
  "$ROOT/.venv/bin/python" -m pip install -q --upgrade pip
  "$ROOT/.venv/bin/python" -m pip install -q -r "$ROOT/requirements.txt"
  "$ROOT/.venv/bin/python" -c "import numpy, pandas, scipy, matplotlib; print('Python packages OK')"
fi

step "Done. Start each session with:  source $ROOT/env.sh"
