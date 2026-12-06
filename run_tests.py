import argparse
import hashlib
import json
import os
import re
import shutil
import subprocess
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

root = Path(__file__).resolve().parent

dataset_dir = root / "datasets"
result_dir = root / "results/batch"

sts_dir = root / "suites/nist-sts-2.1.2"
ea = root / "suites/nist-sp800-90b/cpp/ea_non_iid"
testu01 = root / "testu01_file"

bits_per_sequence = 1_000_000
num_sequences = 100

total_bits = bits_per_sequence * num_sequences
total_bytes = total_bits // 8

entropy_samples = 1_000_000


def sha256_file(path):
    digest = hashlib.sha256()
    
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            digest.update(chunk)
    
    return digest.hexdigest()


def verify_dataset(dataset):
    metadata_file = dataset.with_suffix(".json")
    
    with metadata_file.open() as f:
        metadata = json.load(f)
        
    if dataset.stat().st_size != total_bytes:
        raise ValueError("incorrect dataset size")
    
    digest = sha256_file(dataset)
    
    if digest != metadata["dataset_sha256"]:
        raise ValueError("dataset hash mismatch")
    
    return digest


def run_command(command, log, cwd=root, input_text=None, check=True):
    env = os.environ.copy()
    env["OMP_NUM_THREADS"] = "1"
    
    start = time.perf_counter()
    
    with log.open("w") as f:
        subprocess.run(
            command,
            cwd=str(cwd),
            input=input_text,
            text=True,
            stdout=f,
            stderr=subprocess.STDOUT,
            env=env,
            check=check,
        )
        
    return time.perf_counter() - start


def run_sts(dataset, output):
    with tempfile.TemporaryDirectory(prefix="sts-") as tmp:
        work = Path(tmp)
        
        # copy executable and templates
        shutil.copy2(sts_dir / "assess", work / "assess")
        shutil.copytree(sts_dir / "templates", work / "templates")
        
        # create empty experiment directories
        for path in (sts_dir / "experiments").rglob("*"):
            if path.is_dir():
                relative = path.relative_to(sts_dir)
                (work / relative).mkdir(parents=True, exist_ok=True)
                
        # use short path without spaces
        (work / "input.bin").symlink_to(dataset.resolve())
        
        # inputs to interactive nist prompts
        inputs = "\n".join(
            ["0", "input.bin", "1", "0", str(num_sequences), "1"]
        ) + "\n"
        
        elapsed = run_command(
            ["./assess", str(bits_per_sequence)],
            output / "run.log",
            cwd=work,
            input_text=inputs,
            check=False,  # TODO: STS seems to have a weird exit code on some runs; investigate this later
        )
        
        experiment = work / "experiments/AlgorithmTesting"
        report = experiment / "finalAnalysisReport.txt"
        
        text = report.read_text()
        
        # check report
        assert "generator is <input.bin>" in text
        assert "sample size = 100 binary sequences" in text
        
        rows = re.findall(r"^\s*\d+(?:\s+\d+){9}\s", text, re.MULTILINE)
        
        assert len(rows) == 188
        
        shutil.copytree(experiment, output, dirs_exist_ok=True)
        
    return elapsed


def run_90b(dataset, output):
    assessment = output / "assessment.json"
    
    command = [
        str(ea),
        "-c",
        "-a",
        "-v",
        "-l", f"0,{entropy_samples}",
        "-o", str(assessment),
        str(dataset),
        "8",
    ]
    
    elapsed = run_command(command, output / "run.log")
    
    # check json results
    with assessment.open() as f:
        result = json.load(f)
        
    assert result["errorLevel"] == 0
    assert result["sha256"] == sha256_file(dataset)
    
    overall = [
        case for case in result["testCases"]
        if case["testCaseDesc"] == "Overall"
    ]
    
    assert len(overall) == 1
    assert 0 <= overall[0]["hBitstring"] <= 1
    
    text = (output / "run.log").read_text()
    
    assert "Number of Binary Symbols: 8000000" in text
    
    return elapsed


def run_testu01(dataset, output):
    timings = {}
    
    for battery in ["alphabit", "rabbit"]:
        log = output / (battery + ".log")
        
        command = [str(testu01), battery, str(dataset), str(total_bits)]
        
        timings[battery] = run_command(command, log)
        
        # check summary
        text = log.read_text()
        
        assert "Summary results of " + battery.capitalize() in text
        
        assert re.search(r"Number of bits:\s+100000000\b", text)
        
        assert re.search(r"Number of statistics:\s+[1-9]\d*", text)
        
    return timings


suites = {
    "sts": ("nist_sts", run_sts),
    "90b": ("nist_90b", run_90b),
    "testu01": ("testu01", run_testu01),
}

executables = {"sts": sts_dir / "assess", "90b": ea, "testu01": testu01}


def run_suite(suite, dataset, digest):
    folder, runner = suites[suite]
    
    output = result_dir / folder / dataset.stem
    output.parent.mkdir(parents=True, exist_ok=True)
    
    info = {
        "dataset": dataset.name,
        "dataset_sha256": digest,
        "suite": suite,
        "executable_sha256": sha256_file(executables[suite]),
        "total_bits": total_bits,
        "bits_per_sequence": bits_per_sequence,
        "num_sequences": num_sequences,
        "entropy_samples": entropy_samples,
        "testu01_batteries": ["alphabit", "rabbit"],
    }
    
    # skip completed tests
    if output.exists():
        with (output / "completed.json").open() as f:
            previous = json.load(f)
            
        if all(previous.get(k) == v for k, v in info.items()):
            return "already completed"
        
        raise RuntimeError("existing results do not match")
    
    # temporary output directory
    partial = Path(
        tempfile.mkdtemp(prefix=dataset.stem + ".part-", dir=output.parent)
    )
    
    try:
        elapsed = runner(dataset, partial)
        
        info["runtime_s"] = elapsed
        
        with (partial / "completed.json").open("w") as f:
            json.dump(info, f, indent=4)
        
        partial.rename(output)
        
    except Exception as e:
        raise RuntimeError(f"assessment failed; logs: {partial}") from e
        
    return "completed"


def main():
    parser = argparse.ArgumentParser()
    
    parser.add_argument(
        "--suite",
        choices=["all", "sts", "90b", "testu01"],
        default="all",
    )
    
    parser.add_argument("--jobs", type=int, default=1)
    
    parser.add_argument("datasets", nargs="*", type=Path)
    
    args = parser.parse_args()
    
    if args.jobs < 1:
        parser.error("--jobs must be positive")
        
    if args.datasets:
        datasets = [path.resolve() for path in args.datasets]
    else:
        datasets = sorted(dataset_dir.glob("*_main.bin"))
        
    if args.suite == "all":
        selected_suites = list(suites)
    else:
        selected_suites = [args.suite]
        
    # check executables
    for suite in selected_suites:
        if not executables[suite].is_file():
            raise FileNotFoundError(executables[suite])
        
    # verify datasets
    verified = []
    
    for dataset in datasets:
        digest = verify_dataset(dataset)
        verified.append((dataset, digest))
        
    if not verified:
        parser.error("no complete datasets found")
        
    print("datasets:", len(verified))
    print("suites:", selected_suites)
    print("workers:", args.jobs)
    
    failures = 0
    
    with ThreadPoolExecutor(max_workers=args.jobs) as executor:
        tasks = {}
        
        for dataset, digest in verified:
            for suite in selected_suites:
                task = executor.submit(run_suite, suite, dataset, digest)
                
                tasks[task] = (suite, dataset)
                
        for task in as_completed(tasks):
            suite, dataset = tasks[task]
            
            try:
                status = task.result()
                
                print(suite, dataset.name, status, flush=True)
                
            except Exception as e:
                failures += 1
                
                print(
                    suite,
                    dataset.name,
                    "ERROR:", e,
                    "|",
                    "cause:", repr(e.__cause__),
                    flush=True
                )
                
    print("failed assessments:", failures)
    
    return int(failures > 0)


if __name__ == "__main__":
    raise SystemExit(main())
