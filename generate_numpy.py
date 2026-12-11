import hashlib
import json
import time
from pathlib import Path

import numpy as np

dataset_dir = Path(__file__).resolve().parent / "datasets"
dataset_dir.mkdir(exist_ok=True)

bits_per_sequence = 1_000_000
num_sequences = 100
total_bits = bits_per_sequence * num_sequences
total_bytes = total_bits // 8

output = dataset_dir / "numpy_pcg64_main.bin"
metadata_file = output.with_suffix(".json")

if output.exists() or metadata_file.exists():
    raise FileExistsError(output)

# use fixed seed for reproducibility
seed = 42
rng = np.random.Generator(np.random.PCG64(seed))

# measure generation time
start = time.perf_counter()

data = rng.bytes(total_bytes)

generation_time = time.perf_counter() - start

# save and hash generated data
digest = hashlib.sha256(data).hexdigest()

with output.open("xb") as f:
    f.write(data)

collection_time = time.perf_counter() - start

assert output.stat().st_size == total_bytes

metadata = {
    "dataset": output.name,
    "generator": "numpy",
    "algorithm": "PCG64",
    "numpy_version": np.__version__,
    "seed": seed,
    "bytes": total_bytes,
    "bits": total_bits,
    "bits_per_sequence": bits_per_sequence,
    "num_sequences": num_sequences,
    "dataset_sha256": digest,
    "generation_time_s": generation_time,
    "generation_rate_mbps": total_bits / generation_time / 10**6,
    "collection_time_s": collection_time,
    "collection_rate_mbps": total_bits / collection_time / 10**6,
}

with metadata_file.open("x") as f:
    json.dump(metadata, f, indent=4)

print("saved:", output)
print("generation rate:", metadata["generation_rate_mbps"], "Mbit/s")
print("collection rate:", metadata["collection_rate_mbps"], "Mbit/s")
