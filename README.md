# Zhengchen Yu

**Bioinformatics · Zhejiang University**

I study gastrointestinal cancers and *Helicobacter pylori* infection at Zhejiang University. I use spatial transcriptomics to study how gene expression varies across tissue and structural biology to explore how RNA splicing can change a protein. My clinical research also covers maternal and fetal health.

[Google Scholar](https://scholar.google.com/citations?user=i-G_apIAAAAJ) · [ORCID](https://orcid.org/0000-0003-0192-0872) · [GitHub](https://github.com/11yuzhengchen)

[Spatial modeling](#predicting-gene-expression-across-tissue) · [CD36](#from-an-exon-to-a-protein-structure) · [Protein structures](#where-do-two-inhibitors-bind-otop1) · [Binding predictions](#evaluating-binding-predictions) · [Regulatory genomics](#do-sequence-predictions-overlap-experimental-evidence) · [Networks](#how-much-does-a-confidence-threshold-change-a-network) · [Enrichment](#which-genes-drive-the-enrichment-results) · [Microbiome](#paired-gut-samples) · [Metabolomics](#mouse-serum-metabolomics) · [Papers](#selected-publications)

Select any figure to view it at full resolution.

## Predicting gene expression across tissue

How well can neighboring tissue predict gene expression in a missing patch? I masked blocks in three colorectal cancer sections from [GSE280315](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE280315) and predicted *GPT2* counts in 24,313 tiles.

[![Observed GPT2 expression and predictions at one or multiple spatial scales](spatial/maps.png)](spatial/maps.png)

Most of the improvement came from using local expression. Combining scales gave a smaller gain in all three sections at 256 µm. When I doubled the block width, one section favored a single scale under both grid alignments.

[Explore the model and reproduce the analysis in R](https://github.com/11yuzhengchen/11yuzhengchen.github.io/tree/main/spatial)

## From an exon to a protein structure

Where does exon 6 sit in the folded CD36 protein? The four transcript models on the left encode two predicted protein sequences. On the right, I mapped the 60 amino acids encoded by exon 6 onto the [human CD36 crystal structure](https://www.rcsb.org/structure/5LGD).

<img src="figures/cd36-2a.png" width="54%" alt="Four GENCODE v50 transcript models and two predicted CD36 sequences"> <img src="figures/cd36-2b.png" width="44%" alt="CD36 ectodomain with residues 144–203 in purple and palmitate in gold">

The two residues flanking the purple segment are 21.8 Å apart in this structure. [Recalculate the distance from 5LGD](https://github.com/11yuzhengchen/11yuzhengchen.github.io/tree/main/structure).

## Which splice events occur on the same RNA molecule?

Short reads reveal individual splice junctions in *CD36*. To see whether changes in exons 4 and 9 occur together, I traced both regions along native RNA reads from monocytes.

[![CD36 junction usage, detection after subsampling, and splice combinations in long reads](figures/cd36.png)](figures/cd36.png)

The heatmap shows six megakaryocyte libraries and five monocyte libraries. Two monocyte samples came from the same donor. I pooled those draws for the depth-matched detection analysis. The final panel shows predicted translation products. Confirming those proteins would require separate measurements.

Data from [GSE159577](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE159577), [GSE297994](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE297994) and ENCODE experiments [384HOK](https://www.encodeproject.org/experiments/ENCSR384HOK/), [467YDA](https://www.encodeproject.org/experiments/ENCSR467YDA/), [992MUF](https://www.encodeproject.org/experiments/ENCSR992MUF/) and [000CUC](https://www.encodeproject.org/experiments/ENCSR000CUC/).

## RNA leaders and ribosome footprints

Two alternative first exons lead into different 5′ untranslated regions. I compared junction counts with transcript abundance across cell lines and primary cells. The tracks below show why total gene expression alone can miss a change in splice preference.

[![Junction tracks and read coverage across cell types, with donor trajectories during differentiation](figures/cd36-leaders.png)](figures/cd36-leaders.png)

[Cell line data](https://www.ncbi.nlm.nih.gov/bioproject/PRJNA523380) · [Adult differentiation](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE183266) · [Cord blood RNA](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE159577) · [Ribosome profiling](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE159578)

The alternative leader contains an upstream AUG. I compared the fraction of RNA fragments and ribosome footprints using the downstream junction, then estimated where the ribosomes sat relative to that AUG. Counting distinct sequences separately shows how repeated footprints affect the apparent peak.

<img src="figures/cd36-2e.png" width="52%" alt="Alternative RNA leaders and candidate upstream reading frame"> <img src="figures/cd36-2f.png" width="44%" alt="Junction use by donor and read type">

[![Inferred ribosomal P sites by donor and counting method](figures/cd36-2g.png)](figures/cd36-2g.png)

[Recreate the heatmap in R](https://github.com/11yuzhengchen/11yuzhengchen.github.io/tree/main/ribo) · At position zero, the share of footprints falls in all three donors when each distinct sequence is counted once.

## Where do two inhibitors bind OTOP1?

I used cryo-EM models of zebrafish OTOP1 to compare the outer pocket occupied by C2.36 with the central pocket occupied by C2.2. The dashed lines show distances between heavy atoms. The pale green side chain shows H574 in the aligned apo structure.

[![Outer and central binding sites of zebrafish OTOP1](figures/otop1.png)](figures/otop1.png)

[Original study](https://doi.org/10.1038/s41467-025-64392-0) · [9MFM](https://www.rcsb.org/structure/9MFM) · [9MFF](https://www.rcsb.org/structure/9MFF) · [6NF4](https://www.rcsb.org/structure/6NF4)

A second example shows how the UBA domain of Cbl-b contacts ubiquitin. The overview locates the interface, and the close-up identifies the residue pairs in the [2OOB crystal structure](https://www.rcsb.org/structure/2OOB).

[![Cbl-b UBA domain in complex with ubiquitin and a close-up of the interface](figures/ubiquitin.png)](figures/ubiquitin.png)

These two views answer different questions about the same interface. The contact map shows which residue pairs approach within 5 Å. The dot plot ranks residues by the surface area buried when the two chains come together.

<img src="figures/contacts.png" width="49%" alt="Interchain contact distances in 2OOB"> <img src="figures/area.png" width="49%" alt="Buried surface area on each side of the interface">

## Evaluating binding predictions

[![Docking search volume around the imatinib pocket of Abl kinase](figures/A01.png)](figures/A01.png)

The green box marks the search volume around the imatinib pocket in [Abl kinase](https://www.rcsb.org/structure/1IEP). The yellow cross marks the center of the search box.

[![Cumulative distributions of ligand pose errors on two test sets](figures/A08.png)](figures/A08.png)

I replotted the [DynamicBind benchmark](https://doi.org/10.1038/s41467-024-45461-2) to compare predicted poses with experimental structures. At any distance on the horizontal axis, the curves give the fraction of poses within that error. The histograms separate the six methods. Each curve uses the number of available top-ranked predictions shown beside its histogram, including errors above 5 Å. Of the 894 predictions below 2 Å, 126 exceeded the study’s clash score cutoff of 0.35.

[![Calculated and measured binding free energies across three targets](figures/A16.png)](figures/A16.png)

In this reanalysis of [Ross and colleagues’ data](https://doi.org/10.1038/s42004-023-01019-9), each point compares calculated and measured binding free energy for a ligand. The shaded bands span ±1 and ±2 kcal/mol around the line of equality. The reference data include experimental uncertainties for all MCL1 ligands and all galectin-3 ligands except 18i. For factor Xa, only prediction uncertainties are available.

## Do sequence predictions overlap experimental evidence?

I scanned the human *GLS* promoter with [JASPAR](https://jaspar.elixir.no/) motifs and aligned orthologous regions with MAFFT. Four nominal matches fall in three regions. The brown outline marks the region examined by [Lukey and colleagues](https://doi.org/10.1038/ncomms11321).

[![Predicted JUN and AP-1 motifs and local sequence alignments across species](figures/gls.png)](figures/gls.png)

The displayed P values are nominal. The sequence scan identifies candidates for binding assays. At R2, the alignment covers three primate species.

## How much does a confidence threshold change a network?

I matched 25 human dasatinib targets from [ChEMBL 37](https://www.ebi.ac.uk/chembl/explore/compound/CHEMBL1421) to [Open Targets](https://platform.opentargets.org/disease/MONDO_0005233) records for non-small cell lung cancer. Twenty met the disease association cutoff of 0.10. The matrix shows which assays were available for each target.

<img src="figures/venn.png" width="48%" alt="Overlap of compound and disease targets"> <img src="figures/assays.png" width="48%" alt="Coverage of IC50 and Kd measurements">

[![STRING physical associations at a score of 0.7](figures/network.png)](figures/network.png)

Raising the [STRING](https://string-db.org/) physical association threshold from 0.4 to 0.7 reduces the edge count from 56 to 23. Six proteins have no qualifying links at 0.7, up from one at 0.4. The physical network includes proteins that occur in the same complex.

[Reproduce the threshold comparison in Python](https://github.com/11yuzhengchen/11yuzhengchen.github.io/tree/main/network)

## Which genes drive the enrichment results?

Two pathway names can point back to the same set of proteins. I paired enrichment plots with a membership matrix so that readers can see where the evidence overlaps.

[![Gene Ontology biological process enrichment](figures/go_bp.png)](figures/go_bp.png)

[![KEGG pathway enrichment](figures/pathway.png)](figures/pathway.png)

[![Gene membership across the enriched KEGG pathways](figures/pathway_membership.png)](figures/pathway_membership.png)

[Gene Ontology](https://geneontology.org/) · [KEGG](https://www.kegg.jp/) · The KEGG analysis used 17 annotated targets and a background of 9,295 annotated genes. Benjamini–Hochberg adjustment covered all 365 pathways with 5 to 500 annotated genes.

[![GO molecular functions](figures/go_mf.png)](figures/go_mf.png)

[![GO cellular components](figures/go_cc.png)](figures/go_cc.png)

[Redraw all four enrichment plots in R](https://github.com/11yuzhengchen/11yuzhengchen.github.io/tree/main/enrichment)

## Paired gut samples

[![Paired Bray–Curtis ordination of caecal and colonic communities](figures/pcoa.png)](figures/pcoa.png)

Each line connects the caecal and colonic samples from one mouse. The 25 pairs span five experimental groups. Dispersion differed between sites, so the separation in this principal coordinates analysis may reflect both the spread and the centers of the two distributions.

## Mouse serum metabolomics

[![Volcano plot of 427 negative-ion annotations with the full range shown alongside the enlarged region](figures/volcano.png)](figures/volcano.png)

I compared serum from six control mice and six mice in a model of chronic obstructive pulmonary disease. The overview keeps all 427 annotations in view. The enlarged region highlights three chemical classes. Colors identify classes regardless of statistical significance. The plotted P values are unadjusted.

[![Row-standardized intensities of five metabolites in mouse serum](figures/metabolites.png)](figures/metabolites.png)

Each column represents one mouse. Row standardization highlights variation across animals for each metabolite. The asterisks denote nominal P values below 0.05.

## Pathway ranking

[![Running enrichment score for the pentose phosphate pathway under two dissolved oxygen conditions](figures/gsea.png)](figures/gsea.png)

This separate microbial analysis compares two dissolved oxygen conditions. The tick marks locate pathway genes in the ranked list. The pentose phosphate pathway had a normalized enrichment score of 1.517 (experiment-wide q = 0.102).

## Selected publications

- [The pentose phosphate pathway in gastrointestinal cancers](https://pubmed.ncbi.nlm.nih.gov/39859324/) · Review
- [Susceptibility-guided treatment for H. pylori infection](https://pubmed.ncbi.nlm.nih.gov/39924352/) · Multicenter randomized trial
- [Maternal BMI, pregnancy complications and size at birth](https://pubmed.ncbi.nlm.nih.gov/38871801/) · Cohort study
