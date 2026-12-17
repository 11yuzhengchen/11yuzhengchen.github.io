# Enrichment plots

Run `Rscript draw.R go_bp go_cc go_mf pathway` in this folder with Arial, ggplot2 4.0, svglite and ragg installed. The four tables contain the terms selected for display from the [dasatinib example](../network/). Each row retains the original test and adjusted P values. The script checks enrichment ratios and redraws the panels without rerunning the tests.

Each analysis used its own annotated background. Terms were filtered at an adjusted P value of 0.05 with a minimum of two overlapping genes. Circle area represents overlap size, and darker fill indicates a smaller Benjamini–Hochberg adjusted P value.

Sources include [g:Profiler](https://biit.cs.ut.ee/gprofiler/), [Gene Ontology](https://geneontology.org/) and [KEGG](https://www.kegg.jp/).
