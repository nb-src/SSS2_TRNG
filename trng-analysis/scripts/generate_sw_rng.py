"""Generate a reproducible packed binary baseline using PCG64 (NumPy) or MT19937."""
from __future__ import annotations

import argparse
import datetime as dt
import hashlib
import json
import os
import platform
import random
import sys
from pathlib import Path

import numpy as np

PROJECT = Path(os.environ.get("TRNG_HOME", Path(__file__).resolve().parent.parent))
DEFAULT_BYTES = 12_500_000  # 100 STS streams of 1,000,000 bits
CHUNK = 1 << 24             # 16 MiB chunks (part of the reproducibility recipe)


def human_size(n: int) -> str:
    for unit, div in (("gb", 10**9), ("mb", 10**6), ("kb", 10**3)):
        if n % div == 0:
            return f"{n // div}{unit}"
    return f"{n}b"


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while chunk := f.read(CHUNK):
            h.update(chunk)
    return h.hexdigest()


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--bytes", type=int, default=DEFAULT_BYTES, help=f"output size (default {DEFAULT_BYTES:,})")
    ap.add_argument("--generator", choices=("pcg64", "mt19937"), default="pcg64",
                    help="pcg64 = numpy.random.default_rng (default); mt19937 = Python's random module")
    ap.add_argument("--seed", type=int, help="seed to use (default: fresh 128-bit OS seed, recorded)")
    ap.add_argument("-o", "--output", help="output path (default: data/python_rng/...)")
    args = ap.parse_args()

    seed = args.seed if args.seed is not None else np.random.SeedSequence().entropy
    out = (Path(args.output).expanduser().resolve() if args.output else
           PROJECT / "data" / "python_rng" / f"sw_{args.generator}_{human_size(args.bytes)}_seed{seed}.bin")
    if out.exists():
        sys.exit(f"ERROR: {out} already exists; refusing to overwrite")
    out.parent.mkdir(parents=True, exist_ok=True)

    if args.generator == "pcg64":
        draw = np.random.default_rng(seed).bytes
        recipe = "numpy.random.default_rng(seed).bytes(chunk), chunks of 16 MiB"
    else:
        draw = random.Random(seed).randbytes
        recipe = "random.Random(seed).randbytes(chunk), chunks of 16 MiB"

    print(f"Generator: {args.generator}   seed: {seed}")
    print(f"Writing {args.bytes:,} bytes to {out}")
    left = args.bytes
    with open(out, "xb") as f:
        while left:
            n = min(CHUNK, left)
            f.write(draw(n))
            left -= n
    out.chmod(0o444)

    sha = sha256_file(out)
    provenance = {
        "created": dt.datetime.now().astimezone().isoformat(timespec="seconds"),
        "command_line": " ".join(sys.argv),
        "generator": args.generator,
        "seed": str(seed),
        "seed_was_given": args.seed is not None,
        "recipe": recipe,
        "size_bytes": args.bytes,
        "sha256": sha,
        "format": "packed, MSB first",
        "python": platform.python_version(),
        "numpy": np.__version__,
        "reproduce": f"python scripts/generate_sw_rng.py --generator {args.generator} --bytes {args.bytes} --seed {seed}",
    }
    out.with_name(out.name + ".provenance.json").write_text(json.dumps(provenance, indent=2) + "\n")
    print(f"SHA-256  : {sha}")
    print(f"Provenance: {out.name}.provenance.json")
    return 0


if __name__ == "__main__":
    sys.exit(main())
