# Run Rscript plot.R in the directory containing targets.csv and edges.csv.
# https://github.com/igraph/rigraph and https://github.com/thomasp85/ggraph
# Requires Arial, igraph, ggraph, svglite and rsvg.
library(igraph)
library(ggraph)

targets <- subset(read.csv("targets.csv"), association >= 0.10)
edges <- subset(read.csv("edges.csv"), score >= 0.70 &
                  a %in% targets$gene & b %in% targets$gene)
net <- graph_from_data_frame(edges, directed = FALSE, vertices = targets)
isolated <- degree(net) == 0
stopifnot(is_simple(net), vcount(net) == 20, ecount(net) == 23, sum(isolated) == 6)

# Fixed coordinates keep names clear of edges. Distances carry no biological meaning.
# https://ggraph.data-imaginist.com/reference/layout_tbl_graph_manual.html
positions <- read.table(text = "
gene     x   y  dx  dy
ABL2    15 108   0   8
ABL1    47  82 -14   0
HCK     79 109   0   8
LYN    121 108   0   8
YES1   149  67  14   2
LCK    145  92  13   2
FYN     67  47  -1  -8
SRC    113  44   0  -8
EPHB3   18  57   0  -8
RET    160  41   0  -8
EPHB2  189  68 -11  11
EPHA2  210 106   0   8
EPHA1  237  79   0  -8
EPHA4  225  42   0  -8", header = TRUE)
positions <- rbind(positions, data.frame(gene = names(which(isolated)),
                   x = seq(16, 236, length.out = sum(isolated)), y = 13, dx = 0, dy = -8))
stopifnot(setequal(positions$gene, V(net)$name))
coords <- positions[match(V(net)$name, positions$gene), ]
V(net)$dx <- coords$dx
V(net)$dy <- coords$dy
V(net)$colour <- ifelse(isolated, "#C5D0D4", "#18788D")

# geom_edge_link0 converts widths to grid units using ggplot2's .pt.
w <- 252
h <- 144
p <- ggraph(net, layout = "manual", x = coords$x, y = coords$y) +
  geom_edge_link0(aes(width = (0.25 + 0.70 * score) / (.pt * 0.75)),
                  colour = "#91A2AA", alpha = 0.65, lineend = "square") +
  scale_edge_width_identity() +
  geom_node_point(aes(fill = colour), shape = 21, colour = "white",
                  size = 1.87, stroke = 0.35) +
  scale_fill_identity() +
  geom_node_text(aes(x = x + dx, y = y + dy, label = name), family = "Arial",
                 size = 7 / .pt, colour = "#191B1D") +
  annotate("text", x = w / 2, y = 137, label = "Physical associations among dasatinib targets",
           family = "Arial", fontface = "bold", size = 8 / .pt, colour = "#191B1D") +
  annotate("text", x = c(56, 120, 197), y = 127,
           label = c(paste(sum(!isolated), "linked targets"), paste(ecount(net), "associations"),
                     "STRING cutoff 0.70"),
           family = "Arial", size = 7 / .pt, colour = "#5D6063") +
  annotate("text", x = w / 2, y = 22, label = paste(sum(isolated), "isolated targets"),
           family = "Arial", size = 7 / .pt, colour = "#5D6063") +
  coord_fixed(xlim = c(0, w), ylim = c(0, h), expand = FALSE) +
  theme_void()

ggsave("network.svg", p, device = svglite::svglite, width = w / 72, height = h / 72,
       bg = "white", fix_text_size = FALSE)
# Quartz keeps each label in its own PDF text object on macOS.
if (capabilities("aqua")) {
  quartz(type = "pdf", file = "network.pdf", width = w / 72, height = h / 72)
} else {
  cairo_pdf("network.pdf", width = w / 72, height = h / 72)
}
print(p)
invisible(dev.off())
rsvg::rsvg_png("network.svg", "network.png", width = 8 * w, height = 8 * h)
