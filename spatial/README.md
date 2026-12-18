# How far does spatial information travel in colorectal cancer tissue?

I masked patches of tissue and predicted the number of GPT2 transcripts captured in each 64 µm tile. The main question was how much a model gains from looking beyond a single neighborhood.

**Most of the gain came from using nearby tissue.** With 256 µm blocks, selecting one neighborhood reduced the mean prediction loss from 0.66635 to 0.60432. Combining scales reduced it further to 0.60238. When the missing blocks grew to 512 µm, the single scale performed better in P1 under both grid alignments.

![Observed and predicted GPT2 expression across three colorectal cancer sections](maps.png)

Rows show three donors. Each predicted tile comes from a fold in which the entire block containing that tile was hidden. The maps use array coordinates and a shared square-root color scale capped at 200 GPT2 counts per million total unique molecular identifiers (UMIs). Light gray marks measured zeros and white marks locations outside the analysis. The model predicts expected counts, so the two prediction columns look smoother than the observations.

## What the model can use

The task is interpolation within a partially observed tissue section. Total UMI depth is known at each tile. GPT2 counts in the masked blocks are hidden together. I split each section into four folds using the two row and column parity bits of the block grid.

- **Depth only.** Estimate one GPT2 rate from the unmasked part of the section and multiply it by each tile’s depth.
- **Single scale.** Sum visible counts in a square neighborhood with a radius of 2, 5 or 10 tiles. Select the radius with the lowest average loss on the other two donors.
- **Multiscale.** Learn a nonnegative weighted average of the four predictions, including the depth-only model. The weights sum to one. Fit them on blocked predictions from the other two donors, giving each section equal weight.

For a neighborhood with GPT2 count Y and depth D, the smoothed rate is (Y + 1) / (D + 1/r), where r is the visible section rate. This gamma–Poisson estimate returns r when a neighborhood contains no visible tissue. Summed-area tables compute the window totals. The code checks convergence and the optimality gap of each weight fit.

## What changed with the mask?

Mean Poisson negative log likelihood in nats per tile, with lower values indicating better predictions. Each section contributes equally to the overall mean.

| Donor | Depth only | Single scale | Multiscale |
| --- | ---: | ---: | ---: |
| P1 | 0.34662 | 0.33416 | 0.33181 |
| P2 | 0.87491 | 0.81792 | 0.81504 |
| P5 | 0.77753 | 0.66088 | 0.66029 |

At 256 µm, all three donor splits selected a five-tile radius (320 µm). The extra gain from mixing scales ranged from 0.00058 to 0.00288 nats per tile. I repeated the comparison after shifting both grid axes by half a block and again at twice the block width. [All 12 comparisons and weights](scores.csv) are available.

### Does depth alone explain the pattern?

I redistributed each section’s observed GPT2 total across tiles in proportion to depth, holding the masks and learned weights fixed. Across 100 simulations per section, the median gain over the depth-only model was negative in every section. With the original counts the gain was positive in every section. This comparison tests a depth-only explanation. Cell composition and tissue architecture can both contribute spatial information.

[Observed gains and simulated ranges](controls.csv) · [Model code](benchmark.R) · [Negative control](control.R)

## Reproduce the analysis

From this directory, run the following commands in R. The numerical analysis uses base R. Rendering the maps requires Arial, svglite and ragg.

```r
source("check.R")
source("control.R")
source("maps.R")
```

The checks compare fast and direct window sums and perturb held-out counts to test for leakage. Running the scripts produces the scores, control summaries, per-tile predictions and maps. The supplied [input table](tiles.csv) starts at the aggregated count stage.

### Data and interpretation

[Oliveira et al., Nature Genetics (2025)](https://doi.org/10.1038/s41588-025-02193-3) · [GEO GSE280315](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE280315)

I used all three colorectal cancer sections (P1CRC, P2CRC and P5CRC). I retained on-tissue 8 µm bins with at least 100 UMIs inside the registered image, including GPT2 zeros. Dividing the native row and column indices by eight and taking the floor gives the 64 µm tile coordinates. Within each tile I summed total UMIs and GPT2 UMIs separately. The resulting 24,313 tiles represent three biological donors. The scores describe these sections and the specified masking task. A fully unseen section would require an additional source of information.
