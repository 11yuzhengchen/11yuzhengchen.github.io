# Sensitivity of a physical association network to the STRING cutoff

From the repository root, run `python3 network/thresholds.py`. The analysis uses only the Python standard library and the two local CSV files.

- **targets.csv** contains the 25 gene symbols selected from human single-protein assays for [dasatinib](https://www.ebi.ac.uk/chembl/explore/compound/CHEMBL1421) in ChEMBL 37 and their [Open Targets 26.09](https://platform.opentargets.org/disease/MONDO_0005233) direct association scores for non-small cell lung carcinoma. The activity filter retained exact Kd or IC50 measurements from 0 to 1,000 nM with direct target assignment and confidence score 9.
- **edges.csv** contains human physical association scores from [STRING 12.5](https://string-db.org/) for those targets at scores of at least 0.4. Lower cutoffs cannot be evaluated from this extract.

The script holds the disease score cutoff at 0.10, counts each unordered pair once and includes isolated targets. At 0.7, expect 20 targets, 23 edges and 6 isolated targets. This reproduces the network counts from the filtered extracts. The upstream database queries are outside this example.

To regenerate the network figure, run `Rscript plot.R` inside this directory with Arial and the R packages igraph, ggraph, ggplot2, svglite and rsvg installed. Node placement is fixed for readability. Line width encodes the STRING score.
