# SSS2 TRNG

Evaluation of neoTRNG 3.4 on the PYNQ-Z2 using different parameter configurations, with and without de-biasing.

## Setup

Initialize the submodules:

```bash
git submodule update --init --recursive
```

## FPGA and data collection

- Vivado 2022.2
- PYNQ 2.5
- Python 3.6.5 on PYNQ

Scripts:

- `connect_pynq.sh`: connect to PYNQ.
- `sync_notebook.sh`: sync debugging notebook.
- `sync_experiment_notebook.sh`: sync experiments notebook.

Notebooks:

- `notebook.ipynb`: hardware debugging and verification.
- `experiments.ipynb`: data collection and throughput measurements.

Use the bitstreams in `design_bitstreams/experiments/`.

Run the experiments notebook on PYNQ and copy the generated `.bin` and `.json` files to `datasets/` on the laptop.

## Test suite installation

Install dependencies (Ubuntu 22.04):

```bash
sudo apt install build-essential git autoconf automake libtool \
    libbz2-dev libdivsufsort-dev libjsoncpp-dev libssl-dev \
    libmpfr-dev libgmp-dev
```

### NIST SP 800-22 STS

From the repository root:

```bash
make -C suites/nist-sts-2.1.2 -B
```

### NIST SP 800-90B

```bash
make -C suites/nist-sp800-90b/cpp -j4
```

### TestU01

Build outside the repository to avoid issues with spaces in paths and outdated Autotools files.

From the repository root:

```bash
build_dir=$(mktemp -d "$HOME/testu01-build.XXXXXX")

git -C suites/testu01-1.2.3 archive HEAD \
    | tar -x -C "$build_dir"

(
    cd "$build_dir"
    autoreconf -fi

    ./configure \
        --prefix="$HOME/.local/testu01-1.2.3" \
        --enable-static \
        --disable-shared

    make -j4
    make install
)
```

Compile the file-testing wrapper:

```bash
TESTU01="$HOME/.local/testu01-1.2.3"

gcc -O2 testu01_file.c \
    -I"$TESTU01/include" \
    -L"$TESTU01/lib" \
    -ltestu01 -lprobdist -lmylib -lgmp -lm \
    -o testu01_file
```

## Running tests

From the repository root:

```bash
python3 run_tests.py --jobs 4
```

Run individual suites:

```bash
python3 run_tests.py --suite sts --jobs 4
python3 run_tests.py --suite 90b --jobs 4
python3 run_tests.py --suite testu01 --jobs 4
```

Test settings:

- STS: 100 sequences of 1,000,000 bits, all tests.
- SP 800-90B: conditioned non-IID assessment, first 8,000,000 bits.
- TestU01: Alphabit and Rabbit, 100,000,000 bits.

## Data and results

- `datasets/`: binary datasets and collection metadata.
- `results/`: initial manual test results.
- `results/batch/`: automated test results.

Completed batch runs are skipped when rerunning the script.

The `biased_` prefix indicates that the von Neumann de-biaser is disabled. The output is still mixed by neoTRNG.

## References

- [neoTRNG](https://github.com/stnolting/neoTRNG)
- [NIST SP 800-22](https://csrc.nist.gov/pubs/sp/800/22/r1/upd1/final)
- [NIST SP 800-90B](https://csrc.nist.gov/pubs/sp/800/90/b/final)
- [SP 800-90B implementation](https://github.com/usnistgov/SP800-90B_EntropyAssessment)
- [TestU01](https://github.com/umontreal-simul/TestU01-2009)
