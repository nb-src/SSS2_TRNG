"""Run TestU01 batteries on a packed binary (.bin) file."""
from __future__ import annotations

import argparse
import csv
import datetime as dt
import hashlib
import json
import os
import platform
import shlex
import subprocess
import sys
from pathlib import Path

PROJECT = Path(os.environ.get("TRNG_HOME", Path(__file__).resolve().parent.parent))
DATA = PROJECT / "data"
RESULTS = PROJECT / "results"
TU01_RUNNER = PROJECT / "scripts" / "testu01_adapter" / "tu01_runner"
CATEGORIES = ("python_rng", "fpga_raw", "fpga_processed")
CHUNK = 1 << 24

SMALLCRUSH_BYTES = 908_004_792
SUSPECT = (0.001, 0.999)
CLEAR_FAIL = (1e-10, 1 - 1e-10)


def now_iso() -> str:
    return dt.datetime.now().astimezone().isoformat(timespec="seconds")


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while chunk := f.read(CHUNK):
            h.update(chunk)
    return h.hexdigest()


def git_commit(repo: Path) -> str | None:
    try:
        return subprocess.check_output(["git", "-C", str(repo), "rev-parse", "HEAD"], text=True).strip()
    except Exception:
        return None


def infer_category(path: Path, override: str | None) -> str:
    if override:
        return override
    try:
        rel = path.resolve().relative_to(DATA.resolve())
        if rel.parts and rel.parts[0] in CATEGORIES:
            return rel.parts[0]
    except ValueError:
        pass
    return "other"


def parse_pvalues(log_text: str) -> list[dict]:
    rows = []
    for line in log_text.splitlines():
        if line.startswith("TU01_PVALUE\t"):
            _, idx, name, pv = line.split("\t", 3)
            p = float(pv)
            rows.append({
                "index": int(idx), "test": name, "pvalue": p,
                "suspect": not (SUSPECT[0] <= p <= SUSPECT[1]),
                "clear_fail": not (CLEAR_FAIL[0] <= p <= CLEAR_FAIL[1]),
            })
    return rows


def run_logged(cmd: list[str], log_path: Path, cwd: Path) -> int:
    with open(log_path, "w") as log:
        log.write(f"# command: {' '.join(shlex.quote(c) for c in cmd)}\n# cwd: {cwd}\n# started: {now_iso()}\n\n")
        log.flush()
        proc = subprocess.Popen(cmd, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                text=True, errors="replace")
        for line in proc.stdout:
            log.write(line)
        rc = proc.wait()
        log.write(f"\n# finished: {now_iso()}  exit code: {rc}\n")
    return rc


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("input", help="packed binary (.bin) file")
    ap.add_argument("--category", choices=CATEGORIES + ("other",), help="data category (default: from folder)")
    ap.add_argument("--label", help="free-text description of the data source")
    ap.add_argument("--battery", action="append", choices=("rabbit", "alphabit", "blockalphabit", "smallcrush"),
                    help="battery to run (repeatable; default: rabbit and alphabit)")
    ap.add_argument("--nbits", type=int, help="bits to test for rabbit/alphabit (default: whole file)")
    ap.add_argument("--tag", help="short tag appended to the result folder name")
    args = ap.parse_args()

    if not TU01_RUNNER.exists():
        sys.exit(f"ERROR: adapter not built: {TU01_RUNNER}\n  run: make -C {TU01_RUNNER.parent}")
    src = Path(args.input).expanduser().resolve()
    if not src.is_file() or src.stat().st_size == 0:
        sys.exit(f"ERROR: input must be an existing non-empty file: {src}")

    size_bytes = src.stat().st_size
    bits = size_bytes * 8
    nbits = args.nbits or bits
    if nbits > bits:
        sys.exit(f"ERROR: --nbits {nbits:,} exceeds {bits:,} bits in file")
    if nbits < 500:
        sys.exit("ERROR: need at least 500 bits")

    batteries = args.battery or ["rabbit", "alphabit"]
    if "smallcrush" in batteries and size_bytes < SMALLCRUSH_BYTES:
        print(f"SKIPPING smallcrush: needs {SMALLCRUSH_BYTES:,} bytes, file has {size_bytes:,}")
        batteries = [b for b in batteries if b != "smallcrush"]
        if not batteries:
            return 1

    cat = infer_category(src, args.category)
    ts = dt.datetime.now().strftime("%Y%m%d-%H%M%S")
    run_dir = RESULTS / "testu01" / cat / (f"{src.stem}_{ts}" + (f"_{args.tag}" if args.tag else ""))
    run_dir.mkdir(parents=True, exist_ok=False)

    info = {
        "path": str(src), "file_name": src.name, "category": cat,
        "size_bytes": size_bytes, "format": "packed", "data_bits": bits,
        "sha256": sha256_file(src),
    }
    meta = {
        "suite": "testu01", "started": now_iso(),
        "command_line": " ".join(shlex.quote(a) for a in sys.argv),
        "input": info, "source_label": args.label,
        "settings": {"batteries": batteries, "nbits": nbits, "adapter": str(TU01_RUNNER)},
        "suite_versions": {"testu01_commit": git_commit(PROJECT / "suites" / "testu01")},
        "host": {"platform": platform.platform(), "python": platform.python_version(), "machine": platform.machine()},
    }
    (run_dir / "metadata.json").write_text(json.dumps(meta, indent=2) + "\n")

    all_rows, summary = [], {}
    for b in batteries:
        cmd = [str(TU01_RUNNER), b, str(src)] + ([] if b == "smallcrush" else [str(nbits)])
        print(f"Running {b} ...")
        log = run_dir / f"{b}.log"
        rc = run_logged(cmd, log, cwd=run_dir)
        text = log.read_text(errors="replace")
        rows = parse_pvalues(text)
        if rc != 0 or "TU01_DONE" not in text:
            summary[b] = {"completed": False, "exit_code": rc}
            print(f"  {b}: FAILED (exit {rc}); see {log}")
            continue
        for r in rows:
            r["battery"] = b
        all_rows += rows
        s = {
            "completed": True, "exit_code": rc, "statistics": len(rows),
            "suspect": sum(r["suspect"] for r in rows),
            "clear_fail": sum(r["clear_fail"] for r in rows),
            "suspect_tests": [f"{r['test']} (p={r['pvalue']:.3g})" for r in rows if r["suspect"]],
        }
        summary[b] = s
        print(f"  {b}: {s['statistics']} statistics, {s['suspect']} suspect, {s['clear_fail']} clear failures")

    if all_rows:
        with open(run_dir / "summary.csv", "w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=["battery", "index", "test", "pvalue", "suspect", "clear_fail"])
            w.writeheader()
            w.writerows(all_rows)
    meta["finished"] = now_iso()
    meta["summary"] = summary
    (run_dir / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    (run_dir / "metadata.json").write_text(json.dumps(meta, indent=2) + "\n")
    print(f"Results: {run_dir}")
    return 0 if all(v.get("completed") for v in summary.values()) else 1


if __name__ == "__main__":
    sys.exit(main())
