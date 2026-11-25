import numpy as np
from pathlib import Path
import time 

total_bytes = 1 * 1024 * 1024
rng = np.random.default_rng()

start = time.perf_counter()
data = rng.integers(0, 256, size = total_bytes, dtype=np.uint8)
data.tofile("sw_numpy_1mb.bin")
elapsed = time.perf_counter() - start
print(f"Wrote {Path('sw_numpy_1mb.bin').stat().st_size:,} bytes in {elapsed:.4f}s")
 