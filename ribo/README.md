# Ribosomal P sites at the upstream AUG of *CD36*

![Ribosomal P sites by position and donor](../figures/cd36-2g.png)

The first base of the upstream AUG was the most frequent inferred P-site position in all three donors. Counting each distinct footprint sequence once reduced the fraction at this position in each donor. Ribosome occupancy alone cannot establish where translation initiates.

## Reading the heatmap

Each row shows percentages for one donor under one counting rule. Blank cells represent zero counts. Red marks position 0, the first nucleotide of the upstream AUG. The dashed line separates positions +5 and +6 at the splice junction. Fractions on the right give the count at position 0 divided by the row total. The two blocks summarize the same libraries.

## Data and scope

The [public ribosome profiling study GSE159578](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE159578) includes three cord blood-derived megakaryocyte-enriched samples (GSM4832654, GSM4832656 and GSM4832658, in row order). Six technical runs were pooled for each donor. The analysis retained 27–30 nt footprints spanning the downstream junction into exon 3 with at least eight nucleotides on each side. P sites were assigned 12 nucleotides from the 5′ end. These selection rules restrict the observable positions to −4 through +10, with fewer eligible lengths at the left edge.

[The count table](counts.csv) contains one row per donor and nucleotide position. The last two columns give the number of footprints and the number of distinct sequences. The script recomputes the percentages and renders the figure from these counts. It does not align raw reads.

## Reproduce the plot

Run `Rscript draw.R` from this directory with Arial installed. The script writes SVG, PDF and a 600 dpi PNG. PDF export uses Quartz on macOS and Cairo elsewhere.

Tested with R 4.3.2, [ggplot2](https://github.com/tidyverse/ggplot2) 4.0.2, [svglite](https://github.com/r-lib/svglite) 2.2.1 and [ragg](https://github.com/r-lib/ragg) 1.4.0.
