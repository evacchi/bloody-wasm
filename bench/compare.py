"""Summarizes bench/compare.sh runs: per-program medians, B/A, and the
geometric mean of B/A.

    stdin lines:  name|ms ms ms...|ms ms ms...   (A runs | B runs)

Programs whose runs spread more than NOISY around their median, in A or
B, are flagged and left out of the geometric mean: some libsodium tests
swing 2-3x from run to run.
"""
import math
import statistics
import sys

# A spread (max - min) / median above this marks a program as noisy.
NOISY = 0.5
# Ratios flagged as a change.
FASTER = 0.95
SLOWER = 1.05


def spread(xs):
    m = statistics.median(xs)
    return (max(xs) - min(xs)) / m if m else math.inf


rows = []
for line in sys.stdin:
    name, a, b = line.rstrip("\n").split("|")
    a = [float(x) for x in a.split()]
    b = [float(x) for x in b.split()]
    if any(math.isnan(x) for x in a + b):
        print(f"{name:45} failed", flush=True)
        continue
    ma, mb = statistics.median(a), statistics.median(b)
    noisy = spread(a) > NOISY or spread(b) > NOISY
    rows.append((name, ma, mb, mb / ma, noisy))
    mark = "  noisy" if noisy else ""
    print(f"{name:45} {ma:10.2f} {mb:10.2f} {mb / ma:6.3f}{mark}", flush=True)

steady = [r for r in rows if not r[4]]
if not steady:
    sys.exit("no steady programs")
geo = math.exp(sum(math.log(r[3]) for r in steady) / len(steady))
faster = sum(r[3] < FASTER for r in steady)
slower = sum(r[3] > SLOWER for r in steady)
print(f"\n{len(steady)} steady programs ({len(rows) - len(steady)} noisy): "
      f"geomean B/A {geo:.3f}, {faster} >5% faster, {slower} >5% slower")
