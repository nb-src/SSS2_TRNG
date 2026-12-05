from __future__ import annotations

import datetime as _dt
import hashlib
import json
import os
import platform
import shlex
import subprocess
import sys
from pathlib import Path
from typing import NoReturn

import numpy as np


PROJECT = Path(os.environ.get("TRNG_HOME", Path(__file__).resolve().parent.parent))
DATA = PROJECT / "data"
RESULTS = PROJECT / "results"
SUITES = PROJECT / "suites"

CATEGORIES = ("python_rng", "fpga_raw", "fpga_processed")

STS_DIR = SUITES / "nist_sts"
STS_ASSESS = {"fast": STS_DIR / "sts-fast" / "assess-fast", "nist": STS_DIR / "sts" / "assess"}
STS_TEMPLATES = STS_DIR / "sts" / "templates"
EA_DIR = SUITES / "nist_90b" / "cpp"
TU01_HOME = SUITES / "testu01" / "install"
TU01_RUNNER = PROJECT / "scripts" / "testu01_adapter" / "tu01_runner"

# Data formats understood by the pipeline
FMT_PACKED = "packed"            # 8 bits per byte, MSB first (normal binary file)
FMT_UNPACKED = "unpacked-bits"   # one bit per byte, each byte 0x00 or 0x01 (SP 800-90B, 1 bit/sample)
FMT_ASCII = "ascii-bits"         # text of '0' and '1' characters (whitespace ignored)
FORMATS = (FMT_PACKED, FMT_UNPACKED, FMT_ASCII)

CHUNK = 1 << 24  # 16 MiB read chunk, keeps memory use bounded for large captures



def now_iso() -> str:
    return _dt.datetime.now().astimezone().isoformat(timespec="seconds")


def timestamp() -> str:
    return _dt.datetime.now().strftime("%Y%m%d-%H%M%S")


def die(msg: str, code: int = 1) -> "NoReturn":  
    print(f"ERROR: {msg}", file=sys.stderr)
    sys.exit(code)


def human_bytes(n: int) -> str:
    for unit in ("B", "KiB", "MiB", "GiB"):
        if n < 1024 or unit == "GiB":
            return f"{n:.0f} {unit}" if unit == "B" else f"{n:.2f} {unit}"
        n /= 1024
    return str(n)


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while chunk := f.read(CHUNK):
            h.update(chunk)
    return h.hexdigest()


def git_commit(repo: Path) -> str | None:
    try:
        out = subprocess.run(["git", "-C", str(repo), "rev-parse", "HEAD"],
                             capture_output=True, text=True, check=True)
        return out.stdout.strip()
    except Exception:
        return None


def suite_versions() -> dict:
    return {
        "nist_sts_commit": git_commit(STS_DIR),
        "nist_90b_commit": git_commit(SUITES / "nist_90b"),
        "testu01_commit": git_commit(SUITES / "testu01"),
    }

def resolve_input(path_str: str) -> Path:
    """Return an absolute path to an existing, non-empty regular file."""
    p = Path(path_str).expanduser()
    if not p.exists():
        die(f"input file does not exist: {p}")
    if not p.is_file():
        die(f"input is not a regular file: {p}")
    if p.stat().st_size == 0:
        die(f"input file is empty: {p}")
    return p.resolve()


def infer_category(path: Path, override: str | None = None) -> str:
    """Category = the data/<category>/ folder the file is in (or --category)."""
    if override:
        if override not in CATEGORIES and override != "other":
            die(f"unknown category '{override}', use one of {CATEGORIES + ('other',)}")
        return override
    try:
        rel = path.resolve().relative_to(DATA.resolve())
        if rel.parts and rel.parts[0] in CATEGORIES:
            return rel.parts[0]
        if len(rel.parts) > 1 and rel.parts[0] == "converted" and rel.parts[1] in CATEGORIES:
            return rel.parts[1]
    except ValueError:
        pass
    return "other"


def detect_format(path: Path) -> str:
    seen = np.zeros(256, dtype=bool)
    with open(path, "rb") as f:
        while chunk := f.read(CHUNK):
            seen[np.frombuffer(chunk, dtype=np.uint8)] = True
            if seen.sum() > 6:
                return FMT_PACKED
    values = set(np.flatnonzero(seen).tolist())
    if values <= {0, 1}:
        return FMT_UNPACKED
    if values <= {ord("0"), ord("1"), 9, 10, 13, 32}:
        return FMT_ASCII
    return FMT_PACKED


def count_bits(path: Path, fmt: str) -> int:
    size = path.stat().st_size
    if fmt == FMT_PACKED:
        return size * 8
    if fmt == FMT_UNPACKED:
        return size
    n = 0
    with open(path, "rb") as f:
        while chunk := f.read(CHUNK):
            n += chunk.count(b"0") + chunk.count(b"1")
    return n


def iter_bits(path: Path, fmt: str):
    with open(path, "rb") as f:
        while chunk := f.read(CHUNK):
            a = np.frombuffer(chunk, dtype=np.uint8)
            if fmt == FMT_PACKED:
                yield np.unpackbits(a)
            elif fmt == FMT_UNPACKED:
                yield a
            else:
                yield (a[(a == ord("0")) | (a == ord("1"))] - ord("0")).astype(np.uint8)


def basic_stats(path: Path, fmt: str) -> dict:
    """Quick descriptive statistics (NOT a randomness test)."""
    ones = 0
    total = 0
    byte_hist = np.zeros(256, dtype=np.int64)
    for bits in iter_bits(path, fmt):
        ones += int(bits.sum())
        total += bits.size
    if fmt == FMT_PACKED:
        with open(path, "rb") as f:
            while chunk := f.read(CHUNK):
                byte_hist += np.bincount(np.frombuffer(chunk, dtype=np.uint8), minlength=256)
    stats = {"total_bits": total, "ones": ones, "zeros": total - ones,
             "ones_fraction": ones / total if total else None}
    if fmt == FMT_PACKED and byte_hist.sum() > 0:
        p = byte_hist[byte_hist > 0] / byte_hist.sum()
        stats["byte_shannon_entropy_bits"] = float(-(p * np.log2(p)).sum())
        stats["distinct_byte_values"] = int((byte_hist > 0).sum())
    return stats


def describe_input(path: Path, fmt: str | None = None, category: str | None = None,
                   with_hash: bool = True) -> dict:
    fmt = fmt or detect_format(path)
    info = {
        "path": str(path),
        "file_name": path.name,
        "category": infer_category(path, category),
        "size_bytes": path.stat().st_size,
        "format": fmt,
        "data_bits": count_bits(path, fmt),
        "modified": _dt.datetime.fromtimestamp(path.stat().st_mtime).astimezone().isoformat(timespec="seconds"),
    }
    if with_hash:
        info["sha256"] = sha256_file(path)
    return info


# Format conversion (always into a NEW file)

def convert_file(src: Path, src_fmt: str, dst: Path, dst_fmt: str, max_bits: int | None = None) -> int:
    """Convert src -> dst. Returns number of bits written. Never touches src."""
    if dst.resolve() == src.resolve():
        die("refusing to write the output over the input file")
    if dst.exists():
        die(f"output already exists, refusing to overwrite: {dst}")
    dst.parent.mkdir(parents=True, exist_ok=True)
    written = 0
    carry = np.zeros(0, dtype=np.uint8)
    with open(dst, "wb") as out:
        for bits in iter_bits(src, src_fmt):
            if max_bits is not None:
                bits = bits[: max(0, max_bits - written - carry.size)]
            if dst_fmt == FMT_UNPACKED:
                out.write(bits.tobytes())
                written += bits.size
            elif dst_fmt == FMT_ASCII:
                out.write((bits + ord("0")).astype(np.uint8).tobytes())
                written += bits.size
            else:  # packed: only whole bytes are written
                bits = np.concatenate([carry, bits])
                usable = bits.size - bits.size % 8
                out.write(np.packbits(bits[:usable]).tobytes())
                written += usable
                carry = bits[usable:]
            if max_bits is not None and written + carry.size >= max_bits:
                break
    if dst_fmt == FMT_PACKED and carry.size:
        print(f"note: {carry.size} trailing bit(s) did not fill a whole byte and were dropped")
    return written



# Results and metadata

def make_run_dir(suite: str, category: str, input_path: Path, tag: str | None = None) -> Path:
    name = f"{input_path.stem}_{timestamp()}" + (f"_{tag}" if tag else "")
    run_dir = RESULTS / suite / category / name
    run_dir.mkdir(parents=True, exist_ok=False)
    return run_dir


def base_metadata(suite: str, input_info: dict, settings: dict, source_label: str | None) -> dict:
    return {
        "suite": suite,
        "started": now_iso(),
        "command_line": " ".join(shlex.quote(a) for a in sys.argv),
        "input": input_info,
        "source_label": source_label,
        "settings": settings,
        "suite_versions": suite_versions(),
        "host": {"platform": platform.platform(), "python": platform.python_version(),
                 "machine": platform.machine()},
    }


def write_json(path: Path, obj: dict) -> None:
    path.write_text(json.dumps(obj, indent=2, default=str) + "\n")


def run_logged(cmd: list[str], log_path: Path, cwd: Path, stdin_text: str | None = None,
               echo: bool = False) -> int:
    """Run a command, saving stdout+stderr to log_path. Returns exit code."""
    with open(log_path, "w") as log:
        log.write(f"# command: {' '.join(shlex.quote(c) for c in cmd)}\n# cwd: {cwd}\n# started: {now_iso()}\n\n")
        log.flush()
        proc = subprocess.Popen(cmd, cwd=cwd, stdin=subprocess.PIPE if stdin_text is not None else None,
                                stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
                                errors="replace")
        if stdin_text is not None:
            proc.stdin.write(stdin_text)
            proc.stdin.close()
        for line in proc.stdout:
            log.write(line)
            if echo:
                sys.stdout.write(line)
        rc = proc.wait()
        log.write(f"\n# finished: {now_iso()}  exit code: {rc}\n")
    return rc


def add_common_args(parser) -> None:
    parser.add_argument("input", help="input data file (never modified)")
    parser.add_argument("--format", choices=FORMATS,
                        help="input format (default: auto-detect)")
    parser.add_argument("--category", choices=CATEGORIES + ("other",),
                        help="data category (default: taken from data/<category>/ folder)")
    parser.add_argument("--label", help="free-text description of the data source, "
                        "e.g. 'neoTRNG raw, 3 cells, 100 MHz, board #1'")
