"""Measure the exon 6 flanking distance in the human CD36 ectodomain (5LGD)."""
from math import dist
from pathlib import Path
from sys import argv
from urllib.request import urlopen

if len(argv) == 2:
    pdb = Path(argv[1]).read_text()
else:
    with urlopen("https://files.rcsb.org/download/5LGD.pdb", timeout=30) as response:
        pdb = response.read().decode("ascii")

ca = {}
for line in pdb.splitlines():
    if line.startswith("ATOM  ") and line[21] == "A" and line[12:16].strip() == "CA":
        if line[16] in (" ", "A"):
            ca[int(line[22:26])] = tuple(float(line[i:i+8]) for i in (30, 38, 46))

distance = dist(ca[143], ca[204])
print(f"5LGD chain A, Ala143 to Tyr204 (Cα): {distance:.1f} Å")
assert round(distance, 1) == 21.8
