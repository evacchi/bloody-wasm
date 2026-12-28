"""Converts wasmbench JSON results to github-action-benchmark's
customSmallerIsBetter format, and prints a Markdown table to stderr.

    python3 bench/to_action.py results/shootout-*.json > benchmark.json
"""
import json
import sys

NS_PER_MS = 1_000_000

out = []
rows = []
for path in sys.argv[1:]:
    with open(path) as f:
        r = json.load(f)
    ms = r["median_ns"] / NS_PER_MS
    samples = ", ".join(f"{s / NS_PER_MS:.1f}" for s in r["all_samples_ns"])
    out.append({
        "name": r["benchmark"],
        "unit": "ms",
        "value": round(ms, 3),
        "extra": f"median of {r['iterations']} (warmup {r['warmup']}); samples ms: {samples}",
    })
    rows.append(f"| {r['benchmark']} | {ms:.1f} |")

json.dump(out, sys.stdout, indent=2)
print("| benchmark | median ms |\n|---|---|\n" + "\n".join(rows), file=sys.stderr)
