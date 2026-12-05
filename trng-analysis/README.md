# TRNG statistical testing environment

**Generation and Quality Assessment of TRNGs on an FPGA Board**.

This folder contains a reproducible pipeline that applies the same statistical tests to three kinds of random data:

| Category | Folder | What it is |
|---|---|---|
| `fpga_raw` | `data/fpga_raw/` | neoTRNG output on the PYNQ-Z2 **before** post-processing |
| `fpga_processed` | `data/fpga_processed/` | neoTRNG output **after** post-processing |
| `python_rng` | `data/python_rng/` | Software RNG baseline |

Three test frameworks are used:

| Suite | What it answers | Source |
|---|---|---|
| NIST SP 800-22 STS | Does the bit sequence show detectable statistical defects? (15 tests) | [terrillmoore/NIST-Statistical-Test-Suite](https://github.com/terrillmoore/NIST-Statistical-Test-Suite), a mirror of NIST STS 2.1.2 plus a faster, output-identical build |
| NIST SP 800-90B | How much min-entropy per sample does the noise source provide (estimate)? | [usnistgov/SP800-90B_EntropyAssessment](https://github.com/usnistgov/SP800-90B_EntropyAssessment) (official NIST code) |
| TestU01 | Further batteries: Rabbit, Alphabit (for bit sequences) and SmallCrush | [umontreal-simul/TestU01-2009](https://github.com/umontreal-simul/TestU01-2009) (official, v1.2.3) |

---

## 1. Quick start (every working session)

Open **Ubuntu 24.04** from the Windows Start menu, then:

```bash
cd ~/trng-analysis
source env.sh                     # activates Python + TestU01 paths (this terminal only)

python scripts/generate_sw_rng.py # creates 12.5 MB baseline in data/python_rng/
python scripts/run_sts.py         data/python_rng/<file>.bin
python scripts/run_90b.py         data/python_rng/<file>.bin
python scripts/run_testu01.py     data/python_rng/<file>.bin
python scripts/compare_results.py
```

Replace the file path with any other data file; nothing else changes.


---

## 2. Folder layout

```text
trng-analysis/
├── data/
│   ├── python_rng/        software baseline (input files, never modified)
│   ├── fpga_raw/          neoTRNG raw output
│   └── fpga_processed/    neoTRNG post-processed output
├── suites/                third-party test suites (untouched sources + builds)
│   ├── nist_sts/          sts/assess (original), sts-fast/assess-fast
│   ├── nist_90b/          cpp/ea_non_iid, ea_iid, ea_restart, ...
│   └── testu01/           source; install/ = locally installed library
├── scripts/               our own standalone scripts
│   ├── generate_sw_rng.py software baseline with a recorded seed (reproducible)
│   ├── run_sts.py         NIST SP 800-22
│   ├── run_90b.py         NIST SP 800-90B
│   ├── run_testu01.py     TestU01 batteries
│   ├── compare_results.py tables + figures across all runs
│   └── testu01_adapter/   C program connecting data files to TestU01
├── results/
│   ├── nist_sts/<category>/<file>_<timestamp>/   one folder per run
│   ├── nist_90b/<category>/...
│   ├── testu01/<category>/...
│   ├── reports/           comparison tables (.md, .csv)
│   └── figures/           comparison charts (.png)
├── env.sh                 source this at the start of a session
├── setup.sh               rebuilds everything from scratch
├── requirements.txt       direct Python dependencies (pinned)
└── requirements-lock.txt  full pinned Python environment
```

---

## 3. Installing from scratch (new laptop / teammate)

Tested on Windows 11 + WSL2 + Ubuntu 24.04.5 LTS (GCC 13.3, Python 3.12.3). Disk use: about 170 MB for the suites plus 620 MB for the Python environment.

**Step 1: Ubuntu in WSL** (Windows PowerShell):

```powershell
wsl --install -d Ubuntu-24.04
```

Then open *Ubuntu 24.04* from the Start menu once and create a Linux username and password.

**Step 2: system packages** (Ubuntu terminal, asks for your password once):

```bash
sudo apt update && sudo apt install -y build-essential libbz2-dev libdivsufsort-dev \
     libjsoncpp-dev libssl-dev libmpfr-dev libgmp-dev python3-venv autoconf automake libtool git
```

Why these: `build-essential` provides gcc/g++/make for all suites. The `lib*-dev` packages are required by SP 800-90B (bzip2, divsufsort, jsoncpp, OpenSSL, MPFR, GMP, as listed in its README and Dockerfile). `python3-venv` is for the virtual environment.

**Step 3: get this project folder** (copy it, or clone your team's repository) into `~/trng-analysis`, then:

```bash
cd ~/trng-analysis
bash setup.sh
```

`setup.sh` downloads the three suites at the **exact commits listed below**, builds them, installs TestU01 locally into `suites/testu01/install` (no system folders are touched), builds the adapter, runs all self-tests and creates `.venv`. It takes about 3 minutes plus the Python download, and is safe to re-run.

| Suite | Commit used and verified |
|---|---|
| NIST STS | `d8421ac6498ba7efdd1833d4f6e7eab72f9e8854` |
| SP 800-90B | `87c104d0ed4cbc96103e7b8b38d6f2c7e0a6b289` (tool version 1.1.8) |
| TestU01 | `57e98bf33880daedc930739c81e39b89a8d24dba` (TestU01 1.2.3) |

### What `setup.sh` does manually (for reference)

```bash
# NIST STS
cd suites/nist_sts && ./setup.sh && make -C sts && make -C sts-fast && cd ../..
# SP 800-90B
make -C suites/nist_90b/cpp -j$(nproc) all
cd suites/nist_90b/cpp/selftest && ./selftest && cd -       # every "Maximum delta" must be < 1e-6
# TestU01 (local install)
cd suites/testu01 && ./configure --prefix=$PWD/install && make -j$(nproc) && make install && cd ../..
make -C scripts/testu01_adapter
# Python
python3 -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt
```



## 4. Data format

All scripts expect standard **packed binary `.bin` files** (8 bits per byte, **most significant bit first**). Original input files are never modified.

**SP 800-90B input representation.** The NIST tools read one sample per byte and use the lowest `bits_per_symbol` bits of each byte. With `--bits-per-symbol 1` (the default), `run_90b.py` automatically unpacks the packed `.bin` file into a temporary one-bit-per-byte file (`0x00`/`0x01`, deleted after the run). With `--bits-per-symbol 8`, each byte is treated as an 8-bit sample. If the FPGA produces samples of 2–7 bits, store **one sample per byte** in the low bits and run with `--bits-per-symbol N`.


## 5. Running each suite

All scripts take the input file as their first argument. `--help` shows every option. Useful common options:

- `--label "text"`: describe the source, e.g. `--label "neoTRNG raw, NUM_CELLS=3, 100 MHz, board A"`. Stored in metadata.
- `--category fpga_raw|fpga_processed|python_rng`: only needed if the file is not inside the matching `data/` folder.
- `--tag text`: appended to the result folder name.

### NIST SP 800-22 (`run_sts.py`)

```bash
python scripts/run_sts.py data/fpga_processed/out.bin                              # n = 1e6, max streams
python scripts/run_sts.py data/fpga_processed/out.bin --streams 100
python scripts/run_sts.py data/fpga_processed/out.bin --stream-length 100000 --tag n100k
python scripts/run_sts.py FILE --impl nist          # use NIST's original binary instead of assess-fast
python scripts/run_sts.py FILE --param serial=14    # blockfrequency, nonoverlapping, overlapping, apen, serial, linearcomplexity
```

The script drives the interactive `assess` program automatically (input file → all 15 tests → parameters → number of streams → binary or ASCII mode). Each run gets its own working folder, so runs never overwrite each other.

- Pass criteria (SP 800-22 Rev 1a, §4.2.1–4.2.2, α = 0.01). **Proportion:** at least `int((0.99 − 3·√(0.99·0.01/m))·m)` of the m sequences must pass. This is exactly NIST's code; for example 79/83, 7/8 or 96/100. **Uniformity:** P-value_T ≥ 0.0001, evaluated only when m ≥ 55. Our pass/fail columns reproduce the `*` marks in NIST's own report.
- Output: `finalAnalysisReport.txt` (NIST's report), `sts_summary.csv`, `summary.json`, `experiments/` (per-test details), `sts.log`.

### NIST SP 800-90B (`run_90b.py`)

```bash
python scripts/run_90b.py data/fpga_raw/capture.bin                       # non-IID track, 1 bit/sample
python scripts/run_90b.py data/fpga_raw/capture.bin --mode both           # + IID track (permutation tests)
python scripts/run_90b.py FILE --bits-per-symbol 8                        # bytes as 8-bit samples
python scripts/run_90b.py FILE --max-samples 1000000                      # only the first 1M samples
python scripts/run_90b.py data/fpga_processed/out.bin --conditioned       # -c: h' of conditioned output
```

Output: `non_iid.json` / `iid.json` (NIST's own JSON, every estimator), `*.log`, `summary.json`. The headline number is **`hAssessed`**: the min-entropy estimate per sample, which is the minimum over all estimators.

You can also run the NIST tools directly:

```bash
suites/nist_90b/cpp/ea_non_iid -i -a -v -o out.json data/converted/fpga_raw/capture.bits.bin 1
suites/nist_90b/cpp/ea_iid     -i -a -v -o iid.json data/converted/fpga_raw/capture.bits.bin 1
# restart tests need a 1000x1000 "row dataset" (SP 800-90B §3.1.4) collected over 1000 restarts:
suites/nist_90b/cpp/ea_restart -n -v restart_matrix.bin 1 <H_I>
```

### TestU01 (`run_testu01.py`)

```bash
python scripts/run_testu01.py data/fpga_processed/out.bin                   # Rabbit + Alphabit, whole file
python scripts/run_testu01.py FILE --battery alphabit --nbits 33554432      # first 2^25 bits
python scripts/run_testu01.py FILE --battery blockalphabit
python scripts/run_testu01.py FILE --battery smallcrush                     # only with >= 908 MB of data
```

TestU01 is a C **library**, not a program that reads files. `scripts/testu01_adapter/tu01_runner.c` is the bridge. It calls `bbattery_RabbitFile`, `bbattery_AlphabitFile` and `bbattery_BlockAlphabitFile`, which TestU01 provides for binary files, and for SmallCrush wraps the file with `ufile_CreateReadBin`. TestU01 reads 32-bit big-endian words, so the bit order matches STS (MSB first). If a file runs out, TestU01 stops with an error and **never** re-reads data.

- **Rabbit** (39 statistics) and **Alphabit** (17 statistics) are designed for bit sequences; Alphabit was designed specifically for hardware RNGs. They are the right TestU01 batteries for our data.
- **SmallCrush** (15 statistics) tests a generator of uniform numbers in [0,1) and needs ~908 MB from a file. It is mainly meaningful for software generators, for example by linking Python's generator algorithm directly into C. The script refuses to run it on smaller files.
- A p-value outside [0.001, 0.999] is flagged *suspect* (TestU01's convention); below 1e-10 or above 1 − 1e-10 is a clear failure.

### Comparing everything (`compare_results.py`)

```bash
python scripts/compare_results.py                 # newest run per (file, settings)
python scripts/compare_results.py --all-runs
python scripts/compare_results.py --input data/fpga_raw/a.bin --input data/fpga_processed/b.bin
```

This writes `results/reports/comparison_<time>.md` and `.csv`, plus figures in `results/figures/`: STS pass proportions, SP 800-90B min-entropy per bit, and the TestU01 p-value spread. Files are matched by SHA-256, so renaming a file does not break the comparison.

---

## 6. Adding new FPGA data (for teammates)

1. Copy the file into the right folder (from Windows, through `\\wsl.localhost\Ubuntu-24.04\home\<user>\trng-analysis\data\...`):
   - raw (before post-processing) → `data/fpga_raw/`
   - post-processed → `data/fpga_processed/`
2. Use a descriptive name without spaces, e.g. `neotrng_raw_3cells_100MHz_2026-12-10.bin`.
3. Optionally make it read-only so nothing can modify it: `chmod a-w data/fpga_raw/<file>.bin`
4. Check it, then run the suites:

```bash
source env.sh
F=data/fpga_raw/neotrng_raw_3cells_100MHz_2026-12-10.bin
L="neoTRNG raw, 3 cells, 100 MHz, board A, captured 2026-12-10"
python scripts/run_90b.py        "$F" --mode both --label "$L"
python scripts/run_sts.py        "$F" --label "$L"
python scripts/run_testu01.py    "$F" --label "$L"
python scripts/compare_results.py
```

**Please tell the analysis side for every capture:** whether bits are packed MSB-first or LSB-first, the sample width, whether de-biasing or other processing was enabled, the clock frequency and neoTRNG generics, and how the data left the board. Every run records the file's SHA-256, size, format, category, label, all settings, the suite commits and the full command line in `metadata.json`.

**Bit order:** the pipeline assumes MSB first within each byte, the usual convention and what STS and TestU01 expect. If the PYNQ capture code packs bits LSB-first, the byte-level statistics are unchanged, but some sequence tests see a different bit order. Agree on one convention.

---


