"""Run NIST SP 800-22 (STS) on a packed binary (.bin) file."""
from __future__ import annotations

import argparse
import csv
import datetime as dt
import hashlib
import json
import math
import os
import platform
import re
import shlex
import subprocess
import sys
from pathlib import Path

PROJECT = Path(os.environ.get("TRNG_HOME", Path(__file__).resolve().parent.parent))
DATA = PROJECT / "data"
RESULTS = PROJECT / "results"
STS_DIR = PROJECT / "suites" / "nist_sts"
STS_ASSESS = {"fast": STS_DIR / "sts-fast" / "assess-fast", "nist": STS_DIR / "sts" / "assess"}
STS_TEMPLATES = STS_DIR / "sts" / "templates"
CATEGORIES = ("python_rng", "fpga_raw", "fpga_processed")
CHUNK = 1 << 24

TEST_DIRS = [
    "Frequency", "BlockFrequency", "Runs", "LongestRun", "Rank", "FFT",
    "NonOverlappingTemplate", "OverlappingTemplate", "Universal", "LinearComplexity",
    "Serial", "ApproximateEntropy", "CumulativeSums", "RandomExcursions",
    "RandomExcursionsVariant",
]
PARAMS = {
    "blockfrequency": (1, 128),
    "nonoverlapping": (2, 9),
    "overlapping": (3, 9),
    "apen": (4, 10),
    "serial": (5, 16),
    "linearcomplexity": (6, 500),
}
ALPHA = 0.01
UNIFORMITY_THRESHOLD = 0.0001
MIN_STREAMS_UNIFORMITY = 55
ROW_RE = re.compile(r"^\s*((?:\d+\s+){10})(----|\d+\.\d+)\s*(\*?)\s+(\d+)/(\d+)\s*(\*?)\s+(\S+)\s*$")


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


def min_passes(m: int) -> int:
    """Minimum passing sequences, matching NIST sts/src/assess.c."""
    p = 1 - ALPHA
    return int((p - 3 * math.sqrt(p * ALPHA / m)) * m)


def parse_report(path: Path) -> list[dict]:
    rows, seen = [], {}
    for line in path.read_text(errors="replace").splitlines():
        mt = ROW_RE.match(line)
        if not mt:
            continue
        counts = [int(x) for x in mt.group(1).split()]
        pv = None if mt.group(2) == "----" else float(mt.group(2))
        passed, m = int(mt.group(4)), int(mt.group(5))
        name = mt.group(7)
        seen[name] = seen.get(name, 0) + 1
        prop_min = min_passes(m) / m if m else float("nan")
        unif_valid = m >= MIN_STREAMS_UNIFORMITY and pv is not None
        rows.append({
            "test": name, "instance": seen[name],
            **{f"C{i+1}": c for i, c in enumerate(counts)},
            "uniformity_pvalue": pv, "passed": passed, "sequences": m,
            "proportion": passed / m if m else float("nan"),
            "proportion_min": prop_min, "min_passes": min_passes(m) if m else None,
            "proportion_ok": (passed >= min_passes(m)) if m else None,
            "uniformity_valid": unif_valid,
            "uniformity_ok": (pv >= UNIFORMITY_THRESHOLD) if unif_valid else None,
            "nist_flagged": bool(mt.group(3) or mt.group(6)),
        })
    return rows


def run_logged(cmd: list[str], log_path: Path, cwd: Path, stdin_text: str) -> int:
    with open(log_path, "w") as log:
        log.write(f"# command: {' '.join(shlex.quote(c) for c in cmd)}\n# cwd: {cwd}\n# started: {now_iso()}\n\n")
        log.flush()
        proc = subprocess.Popen(cmd, cwd=cwd, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                                stderr=subprocess.STDOUT, text=True, errors="replace")
        proc.stdin.write(stdin_text)
        proc.stdin.close()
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
    ap.add_argument("--stream-length", type=int, default=1_000_000, help="bits per sequence n (default 1,000,000)")
    ap.add_argument("--streams", type=int, help="number of sequences m (default: max in file)")
    ap.add_argument("--impl", choices=("fast", "nist"), default="fast", help="assess-fast (default) or original assess")
    ap.add_argument("--param", action="append", default=[], metavar="NAME=VALUE",
                    help=f"override a parameter; NAME in {list(PARAMS)}")
    ap.add_argument("--tag", help="short tag appended to the result folder name")
    args = ap.parse_args()

    src = Path(args.input).expanduser().resolve()
    if not src.is_file() or src.stat().st_size == 0:
        sys.exit(f"ERROR: input must be an existing non-empty file: {src}")
    exe = STS_ASSESS[args.impl]
    if not exe.exists():
        sys.exit(f"ERROR: STS executable not found: {exe}")

    size_bytes = src.stat().st_size
    bits = size_bytes * 8
    n = args.stream_length
    if n < 100:
        sys.exit("ERROR: stream length must be at least 100 bits")
    max_streams = bits // n
    m = args.streams or max_streams
    if m < 1 or m > max_streams:
        sys.exit(f"ERROR: requested {m} streams x {n:,} bits, but file only has {bits:,} bits")

    params = {k: v for k, (_, v) in PARAMS.items()}
    for p in args.param:
        k, _, v = p.partition("=")
        if k not in PARAMS or not v.isdigit():
            sys.exit(f"ERROR: bad --param '{p}'; use NAME=INTEGER with NAME in {list(PARAMS)}")
        params[k] = int(v)

    warnings = []
    if m < MIN_STREAMS_UNIFORMITY:
        warnings.append(f"only {m} streams: P-value uniformity check needs >= {MIN_STREAMS_UNIFORMITY}")
    if n < 387_840:
        warnings.append("stream length < 387,840 bits: Universal test is not valid")
    if n < 1_000_000:
        warnings.append("NIST recommends n >= 1,000,000 for several tests")
    for w in warnings:
        print(f"WARNING: {w}")

    cat = infer_category(src, args.category)
    ts = dt.datetime.now().strftime("%Y%m%d-%H%M%S")
    run_dir = RESULTS / "nist_sts" / cat / (f"{src.stem}_{ts}" + (f"_{args.tag}" if args.tag else ""))
    run_dir.mkdir(parents=True, exist_ok=False)
    (run_dir / "templates").symlink_to(STS_TEMPLATES)
    (run_dir / "input.bin").symlink_to(src)
    for d in TEST_DIRS:
        (run_dir / "experiments" / "AlgorithmTesting" / d).mkdir(parents=True)

    answers = ["0", "input.bin", "1"]
    for k, (num, default) in PARAMS.items():
        if params[k] != default:
            answers += [str(num), str(params[k])]
    answers += ["0", str(m), "1"]  # binary (packed) mode

    info = {
        "path": str(src), "file_name": src.name, "category": cat,
        "size_bytes": size_bytes, "format": "packed", "data_bits": bits,
        "sha256": sha256_file(src),
    }
    meta = {
        "suite": "nist_sts", "started": now_iso(),
        "command_line": " ".join(shlex.quote(a) for a in sys.argv),
        "input": info, "source_label": args.label,
        "settings": {
            "implementation": args.impl, "executable": str(exe),
            "stream_length_n": n, "streams_m": m, "bits_used": m * n,
            "parameters": params, "alpha": ALPHA, "uniformity_threshold": UNIFORMITY_THRESHOLD,
        },
        "suite_versions": {"nist_sts_commit": git_commit(STS_DIR)},
        "host": {"platform": platform.platform(), "python": platform.python_version(), "machine": platform.machine()},
        "warnings": warnings,
    }
    (run_dir / "metadata.json").write_text(json.dumps(meta, indent=2) + "\n")

    print(f"Running NIST STS ({args.impl}) on {src.name}: {m} streams x {n:,} bits ...")
    rc = run_logged([str(exe), str(n)], run_dir / "sts.log", cwd=run_dir, stdin_text="\n".join(answers) + "\n")
    log = (run_dir / "sts.log").read_text(errors="replace")
    report = run_dir / "experiments" / "AlgorithmTesting" / "finalAnalysisReport.txt"
    ok = report.exists() and "Statistical Testing Complete" in log and "ERROR" not in log

    meta["finished"] = now_iso()
    meta["exit_code"] = rc
    meta["run_completed"] = ok
    if not ok:
        (run_dir / "metadata.json").write_text(json.dumps(meta, indent=2) + "\n")
        sys.exit(f"ERROR: STS run did not complete; see {run_dir / 'sts.log'}")

    (run_dir / "finalAnalysisReport.txt").write_text(report.read_text())
    rows = parse_report(report)
    with open(run_dir / "sts_summary.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)

    prop_fail = [r for r in rows if r["proportion_ok"] is False]
    unif_fail = [r for r in rows if r["uniformity_ok"] is False]
    summary = {
        "report_rows": len(rows),
        "rows_proportion_ok": sum(r["proportion_ok"] is True for r in rows),
        "rows_proportion_failed": len(prop_fail),
        "rows_uniformity_checked": sum(r["uniformity_valid"] for r in rows),
        "rows_uniformity_failed": len(unif_fail),
        "failed_rows": list(dict.fromkeys(f"{r['test']}#{r['instance']}" for r in prop_fail + unif_fail)),
        "rows_flagged_by_nist": sum(r["nist_flagged"] for r in rows),
        "proportion_min_for_m": min_passes(m) / m,
        "min_passes_for_m": min_passes(m),
    }
    meta["summary"] = summary
    (run_dir / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    (run_dir / "metadata.json").write_text(json.dumps(meta, indent=2) + "\n")

    print(f"Done: {summary['rows_proportion_ok']}/{summary['report_rows']} rows pass proportion "
          f"(min {summary['min_passes_for_m']}/{m})")
    if summary["rows_uniformity_checked"]:
        print(f"Uniformity: {summary['rows_uniformity_checked']} checked, {summary['rows_uniformity_failed']} failed")
    else:
        print(f"Uniformity: not evaluated (needs >= {MIN_STREAMS_UNIFORMITY} streams)")
    if summary["failed_rows"]:
        print(f"Failed rows: {', '.join(summary['failed_rows'][:20])}")
    print(f"Results: {run_dir}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
