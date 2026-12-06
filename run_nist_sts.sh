#!/usr/bin/env bash

set -euo pipefail
shopt -s nullglob

cd "$(dirname "$0")"

root="$PWD"
dataset_dir="$root/datasets"
result_dir="$root/results/nist_sts"

bits_per_sequence=1000000
num_sequences=100
expected_bytes=$((bits_per_sequence*num_sequences/8))

mkdir -p "$result_dir"

# use separate working dir for nist
work_dir=$(mktemp -d "$root/.nist-run.XXXXXX")
cp -a "$root/suites/nist-sts-2.1.2/." "$work_dir/"

cd "$work_dir"

for dataset in "$dataset_dir"/*_main.bin; do
    name=$(basename "$dataset" .bin)
    output="$result_dir/$name"
    input="../datasets/$name.bin"

    echo
    echo "$name"

    # check dataset size
    size=$(stat -c%s "$dataset")

    if [[ "$size" -ne "$expected_bytes" ]]; then
        echo "incorrect dataset size: $size"
        continue
    fi

    # skip completed tests
    if [[ -f "$output/finalAnalysisReport.txt" ]]; then
        echo "already tested"
        continue
    fi

    mkdir -p "$output"

    # clear old results from temporary nist dir
    find experiments/AlgorithmTesting -type f -delete

    # run nist and record output and timing
    {
        time printf '%s\n' \
            0 \
            "$input" \
            1 \
            0 \
            "$num_sequences" \
            1 | ./assess "$bits_per_sequence"
    } > "$output/run.log" 2>&1

    # check whether testing completed
    grep -q "Statistical Testing Complete" "$output/run.log"

    report="experiments/AlgorithmTesting/finalAnalysisReport.txt"

    test -s "$report"
    grep -Fq "generator is <$input>" "$report"

    # save test results
    cp -a experiments/AlgorithmTesting/. "$output/"

    echo "saved: $output"

done

echo
echo "finished"
echo "temporary nist dir: $work_dir"
