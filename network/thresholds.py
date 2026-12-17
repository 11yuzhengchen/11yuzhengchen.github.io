"""Count unique physical associations at different STRING score cutoffs."""
import csv
from pathlib import Path

root = Path(__file__).parent
with (root / "targets.csv").open() as f:
    genes = {r["gene"] for r in csv.DictReader(f)
             if r["association"] and float(r["association"]) >= 0.10}
with (root / "edges.csv").open() as f:
    edges = list(csv.DictReader(f))

print("cutoff  targets  edges  isolated")
for cutoff in (0.4, 0.5, 0.6, 0.7, 0.8, 0.9):
    pairs = {frozenset((r["a"], r["b"])) for r in edges
             if float(r["score"]) >= cutoff and r["a"] in genes and r["b"] in genes}
    isolated = genes.difference(*pairs)
    print(f"{cutoff:6.1f}  {len(genes):7}  {len(pairs):5}  {len(isolated):8}")
