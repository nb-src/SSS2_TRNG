# Source this file to set up the TRNG analysis environment:
#     source ~/trng-analysis/env.sh
# It only affects the current terminal session.

export TRNG_HOME="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# TestU01 local install (built from suites/testu01 with --prefix=.../install)
export TESTU01_HOME="$TRNG_HOME/suites/testu01/install"
export C_INCLUDE_PATH="$TESTU01_HOME/include${C_INCLUDE_PATH:+:$C_INCLUDE_PATH}"
export LIBRARY_PATH="$TESTU01_HOME/lib${LIBRARY_PATH:+:$LIBRARY_PATH}"
export LD_LIBRARY_PATH="$TESTU01_HOME/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

# Python virtual environment
if [ -f "$TRNG_HOME/.venv/bin/activate" ]; then
    # shellcheck disable=SC1091
    source "$TRNG_HOME/.venv/bin/activate"
fi
