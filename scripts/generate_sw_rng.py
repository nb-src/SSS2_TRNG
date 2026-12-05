from __future__ import annotations

import argparse
import platform
import random
import sys
from pathlib import Path

import numpy as np

import trnglib as T

DEFAULT_BYTES = 12_500_000      # 100 STS streams of 1,000,000 bits
CHUNK = 1 << 24                 # fixed chunk size: part of the recipe for reproducibility


def human(n: int) -> str:
    for unit, div in (("gb", 10**9), ("mb", 10**6), ("kb", 10**3)):
        if n % div == 0:
            return f"{n // div}{unit}"
    return f"{n}b"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--bytes", type=int, default=DEFAULT_BYTES, help=f"output size (default {DEFAULT_BYTES:,})")
    ap.add_argument("--generator", choices=("pcg64", "mt19937"), default="pcg64",
                    help="pcg64 = numpy.random.default_rng (default); mt19937 = Python's random module")
    ap.add_argument("--seed", type=int, help="seed to use (default: fresh 128-bit seed from the OS, recorded)")
    ap.add_argument("-o", "--output", help="output path (default: data/python_rng/...)")
    args = ap.parse_args()

    seed = args.seed if args.seed is not None else np.random.SeedSequence().entropy
    if args.output:
        out = Path(args.output).expanduser().resolve()
    else:
        out = T.DATA / "python_rng" / f"sw_{args.generator}_{human(args.bytes)}_seed{seed}.bin"
    if out.exists():
        T.die(f"{out} already exists; refusing to overwrite")
    out.parent.mkdir(parents=True, exist_ok=True)

    if args.generator == "pcg64":
        rng = np.random.default_rng(seed)
        draw = rng.bytes
        recipe = "numpy.random.default_rng(seed).bytes(chunk), chunks of 16 MiB"
    else:
        rng = random.Random(seed)
        draw = rng.randbytes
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

    sha = T.sha256_file(out)
    T.write_json(out.with_name(out.name + ".provenance.json"), {
        "created": T.now_iso(), "command_line": " ".join(sys.argv),
        "generator": args.generator, "seed": str(seed), "seed_was_given": args.seed is not None,
        "recipe": recipe, "size_bytes": args.bytes, "sha256": sha,
        "format": "packed, MSB first (bytes written as produced by the generator)",
        "python": platform.python_version(), "numpy": np.__version__,
        "reproduce": f"python scripts/generate_sw_rng.py --generator {args.generator} --bytes {args.bytes} --seed {seed}",
    })
    print(f"SHA-256  : {sha}")
    print(f"Provenance: {out.name}.provenance.json  (contains the seed; keep it with the file)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
