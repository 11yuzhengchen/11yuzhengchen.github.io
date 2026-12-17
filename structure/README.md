# Mapping exon 6 onto human CD36

Run `python3 structure/cd36.py` from the repository root with Python 3.8 or later. The script downloads [5LGD](https://www.rcsb.org/structure/5LGD) from the Protein Data Bank. For offline use, pass a local copy as the first argument.

Exon 6 of ENST00000447544.7 encodes residues 144–203. The script reads chain A and computes the Euclidean distance between the two flanking alpha carbons, Ala143 and Tyr204. The result is 21.8 Å in the deposited structure. The distance describes the intact protein and does not predict the conformation of a shorter isoform.

Structure from [Hsieh et al., Nature Communications (2016)](https://doi.org/10.1038/ncomms12837).
