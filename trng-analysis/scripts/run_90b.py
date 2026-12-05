"""Run NIST SP 800-90B entropy assessment on a packed binary (.bin) file."""
from __future__ import annotations

import argparse
import datetime as dt
import hashlib
import json
import os
import platform
import shlex
import subprocess
import sys
from pathlib import Path

import numpy as np

PROJECT = Path(os.environ.get("TRNG_HOME", Path(__file__).resolve().parent.parent))
DATA = PROJECT / "data"
RESULTS = PROJECT / "results"
EA_DIR = PROJECT / "suites" / "nist_90b" / "cpp"
CATEGORIES = ("python_rng", "fpga_raw", "fpga_processed")
CHUNK = 1 << 24

CATEGORY_NOTES = {
    "python_rng": "Input is software PRNG output (sanity/reference comparison only, not an entropy-source assessment).",
    "fpga_processed": "Input is post-processed output; SP 800-90B targets raw samples (consider --conditioned).",
}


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


def unpack_bits_to_file(src: Path, dst: Path, max_samples: int) -> None:
    """Unpack MSB-first packed bytes into 1-bit-per-byte samples for ea_non_iid / ea_iid."""
    written = 0
    with open(src, "rb") as f_in, open(dst, "wb") as f_out:
        while chunk := f_in.read(CHUNK):
            bits = np.unpackbits(np.frombuffer(chunk, dtype=np.uint8))
            if written + bits.size > max_samples:
                bits = bits[: max_samples - written]
            f_out.write(bits.tobytes())
            written += bits.size
            if written >= max_samples:
                break


def parse_json(path: Path) -> dict:
    data = json.loads(path.read_text())
    out = {
        "tool_version": data.get("toolVersion"),
        "iid_flag": data.get("IID"),
        "error_level": data.get("errorLevel"),
        "sha256_seen_by_tool": data.get("sha256"),
        "estimators": {},
    }
    for tc in data.get("testCases", []):
        desc = tc.get("testCaseDesc", "?")
        if desc == "Overall":
            out["overall"] = {k: v for k, v in tc.items() if k != "testCaseDesc"}
        else:
            vals = {k: v for k, v in tc.items() if k not in ("testCaseDesc", "permutationTestResults")}
            out["estimators"][desc] = vals
            if "hAssessed" in tc and "overall" not in out:
                out["overall"] = vals
    return out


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
    ap.add_argument("--bits-per-symbol", type=int, default=1, choices=range(1, 9), metavar="{1..8}",
                    help="bits per sample (default 1: unpacks packed bytes; 8: byte samples)")
    ap.add_argument("--mode", choices=("non_iid", "iid", "both"), default="non_iid", help="track to run (default non_iid)")
    ap.add_argument("--conditioned", action="store_true", help="use -c (conditioned estimate) instead of -i")
    ap.add_argument("--truncate", action="store_true", help="use -t (truncate bitstring to 1M bits; multi-bit only)")
    ap.add_argument("--max-samples", type=int, help="assess only the first N samples")
    ap.add_argument("--keep-converted", action="store_true", help="keep the temporary unpacked file")
    ap.add_argument("--tag", help="short tag appended to the result folder name")
    args = ap.parse_args()

    src = Path(args.input).expanduser().resolve()
    if not src.is_file() or src.stat().st_size == 0:
        sys.exit(f"ERROR: input must be an existing non-empty file: {src}")

    bps = args.bits_per_symbol
    size_bytes = src.stat().st_size
    if 1 < bps < 8:
        top = 0
        with open(src, "rb") as f:
            while chunk := f.read(CHUNK):
                top = max(top, max(chunk))
        if top >= (1 << bps):
            sys.exit(f"ERROR: --bits-per-symbol {bps} needs byte values < {1 << bps}, found {top}. Use 1 or 8 for packed bits.")

    samples_available = size_bytes * 8 if bps == 1 else size_bytes
    samples = min(samples_available, args.max_samples) if args.max_samples else samples_available
    if samples < 1_000_000:
        sys.exit(f"ERROR: SP 800-90B requires >= 1,000,000 samples; input has {samples:,}")

    cat = infer_category(src, args.category)
    if cat in CATEGORY_NOTES:
        print(f"NOTE: {CATEGORY_NOTES[cat]}\n")

    ts = dt.datetime.now().strftime("%Y%m%d-%H%M%S")
    run_dir = RESULTS / "nist_90b" / cat / (f"{src.stem}_{ts}" + (f"_{args.tag}" if args.tag else ""))
    run_dir.mkdir(parents=True, exist_ok=False)

    tool_input, converted = src, None
    if bps == 1:
        converted = run_dir / f"{src.stem}.unpacked.tmp"
        print(f"Unpacking {samples:,} bits (MSB first) to temporary file ...")
        unpack_bits_to_file(src, converted, samples)
        tool_input = converted

    flags = ["-c" if args.conditioned else "-i", "-t" if args.truncate else "-a", "-v"]
    if args.max_samples and converted is None:
        flags += ["-l", f"0,{samples}"]

    info = {
        "path": str(src), "file_name": src.name, "category": cat,
        "size_bytes": size_bytes, "format": "packed", "data_bits": size_bytes * 8,
        "sha256": sha256_file(src),
    }
    meta = {
        "suite": "nist_90b", "started": now_iso(),
        "command_line": " ".join(shlex.quote(a) for a in sys.argv),
        "input": info, "source_label": args.label,
        "settings": {
            "bits_per_symbol": bps, "mode": args.mode,
            "estimate": "conditioned (-c)" if args.conditioned else "initial (-i)",
            "bitstring": "truncated to 1e6 bits (-t)" if args.truncate else "all (-a)",
            "samples_assessed": samples, "tool_flags": flags,
        },
        "suite_versions": {"nist_90b_commit": git_commit(PROJECT / "suites" / "nist_90b")},
        "host": {"platform": platform.platform(), "python": platform.python_version(), "machine": platform.machine()},
    }
    (run_dir / "metadata.json").write_text(json.dumps(meta, indent=2) + "\n")

    results = {}
    for track in (["non_iid", "iid"] if args.mode == "both" else [args.mode]):
        exe = EA_DIR / f"ea_{track}"
        if not exe.exists():
            sys.exit(f"ERROR: executable not found: {exe}")
        out_json = run_dir / f"{track}.json"
        print(f"Running ea_{track} on {samples:,} samples of {bps} bit(s) ...")
        rc = run_logged([str(exe), *flags, "-o", str(out_json), str(tool_input), str(bps)],
                        run_dir / f"{track}.log", cwd=run_dir)
        if rc != 0 or not out_json.exists():
            meta[f"{track}_exit_code"] = rc
            (run_dir / "metadata.json").write_text(json.dumps(meta, indent=2) + "\n")
            sys.exit(f"ERROR: ea_{track} failed (exit {rc}); see {run_dir / (track + '.log')}")
        results[track] = parse_json(out_json)
        results[track]["exit_code"] = rc
        ov = results[track].get("overall", {})
        print(f"  ea_{track}: " + ", ".join(f"{k}={v:.6f}" if isinstance(v, float) else f"{k}={v}"
                                          for k, v in ov.items()))

    if converted is not None and not args.keep_converted:
        converted.unlink(missing_ok=True)
    meta["finished"] = now_iso()
    meta["results"] = results
    (run_dir / "summary.json").write_text(json.dumps(results, indent=2) + "\n")
    (run_dir / "metadata.json").write_text(json.dumps(meta, indent=2) + "\n")
    print(f"Results: {run_dir}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
