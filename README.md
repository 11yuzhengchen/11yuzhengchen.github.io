# Zhengchen Yu

**Bioinformatics · Zhejiang University**

I study gastrointestinal cancer and *Helicobacter pylori* infection. I also work on clinical questions in maternal and fetal health. Here are four examples of how I use public data to explore molecular mechanisms and test how much an analysis depends on its assumptions.

[Google Scholar](https://scholar.google.com/citations?user=i-G_apIAAAAJ) · [ORCID](https://orcid.org/0000-0003-0192-0872) · [GitHub](https://github.com/11yuzhengchen)

## Which splice events occur on the same RNA molecule?

Short reads reveal individual splice junctions in *CD36*. To see whether changes in exons 4 and 9 occur together, I traced both regions along native RNA reads from monocytes.

[![CD36 junction usage, detection after subsampling, and splice combinations in long reads](figures/cd36.png)](figures/cd36.png)

The heatmap shows six megakaryocyte libraries and five monocyte libraries. Two monocyte samples came from the same donor. I pooled those draws for the depth-matched detection analysis. The final panel shows predicted translation products. Confirming those proteins would require separate measurements.

Data from [GSE159577](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE159577), [GSE297994](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE297994) and ENCODE experiments [384HOK](https://www.encodeproject.org/experiments/ENCSR384HOK/), [467YDA](https://www.encodeproject.org/experiments/ENCSR467YDA/), [992MUF](https://www.encodeproject.org/experiments/ENCSR992MUF/) and [000CUC](https://www.encodeproject.org/experiments/ENCSR000CUC/).

## Where do two inhibitors bind OTOP1?

I used cryo-EM models of zebrafish OTOP1 to compare the outer pocket occupied by C2.36 with the central pocket occupied by C2.2. The dashed lines show distances between heavy atoms. The pale green side chain shows H574 in the aligned apo structure.

[![Outer and central binding sites of zebrafish OTOP1](figures/otop1.png)](figures/otop1.png)

[Original study](https://doi.org/10.1038/s41467-025-64392-0) · [9MFM](https://www.rcsb.org/structure/9MFM) · [9MFF](https://www.rcsb.org/structure/9MFF) · [6NF4](https://www.rcsb.org/structure/6NF4)

A second example shows how the UBA domain of Cbl-b contacts ubiquitin. The overview locates the interface, and the close-up identifies the residue pairs in the [2OOB crystal structure](https://www.rcsb.org/structure/2OOB).

[![Cbl-b UBA domain in complex with ubiquitin and a close-up of the interface](figures/ubiquitin.png)](figures/ubiquitin.png)

## Do sequence predictions overlap experimental evidence?

I scanned the human *GLS* promoter with [JASPAR](https://jaspar.elixir.no/) motifs and aligned orthologous regions with MAFFT. Four nominal matches fall in three regions. The brown outline marks the region examined by [Lukey and colleagues](https://doi.org/10.1038/ncomms11321).

[![Predicted JUN and AP-1 motifs and local sequence alignments across species](figures/gls.png)](figures/gls.png)

The displayed P values are nominal. A motif match alone cannot establish JUN binding. For R2, only three primate sequences could be aligned, so the comparison tells us little about conservation in rodents.

## How much does a confidence threshold change a network?

I matched 25 human dasatinib targets from [ChEMBL 37](https://www.ebi.ac.uk/chembl/explore/compound/CHEMBL1421) to [Open Targets](https://platform.opentargets.org/disease/MONDO_0005233) records for non-small cell lung cancer. Twenty met the disease association cutoff of 0.10. The matrix shows which assays were available for each target.

<img src="figures/assays.png" width="48%" alt="Coverage of IC50 and Kd measurements"> <img src="figures/network.png" width="48%" alt="STRING physical associations at a score of 0.7">

Raising the [STRING](https://string-db.org/) physical association threshold from 0.4 to 0.7 reduces the edge count from 56 to 23. Six proteins have no qualifying links at 0.7, up from one at 0.4. These associations can reflect membership in a complex and cannot establish drug efficacy.

[Reproduce the threshold comparison in Python](https://github.com/11yuzhengchen/11yuzhengchen.github.io/tree/main/network)

## Selected publications

- [The pentose phosphate pathway in gastrointestinal cancers](https://pubmed.ncbi.nlm.nih.gov/39859324/) · Review
- [Susceptibility-guided treatment for H. pylori infection](https://pubmed.ncbi.nlm.nih.gov/39924352/) · Multicenter randomized trial
- [Maternal BMI, pregnancy complications and size at birth](https://pubmed.ncbi.nlm.nih.gov/38871801/) · Cohort study
