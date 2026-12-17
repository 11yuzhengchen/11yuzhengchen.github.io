library(ggplot2)

# Each donor contributes one positional distribution per counting convention.
counts <- read.csv("counts.csv")
stopifnot(all(table(counts$donor, counts$position) == 1),
          identical(sort(unique(counts$position)), -4:10),
          identical(sort(unique(counts$donor)), 1:3))
d <- rbind(transform(counts, n = footprints, y = 9 - donor),
           transform(counts, n = distinct, y = 5 - donor))
d$total <- ave(d$n, d$y, FUN = sum)
d$pct <- 100 * d$n / d$total
d$label <- sub("[.]0$", "", sprintf("%.1f", d$pct))
aug <- subset(d, position == 0)

ink <- "#191B1D"
red <- "#A7263A"
grey <- "#5D6063"
# The two ramps use the same percentage scale. The AUG column has its own hue.
ramps <- list(colorRamp(c("#EFF0F1", grey)), colorRamp(c("#F7E7E9", red)))
shade <- function(value, at_aug) {
  cols <- ramps[[1]](value / 100)
  cols[at_aug, ] <- ramps[[2]](value[at_aug] / 100)
  rgb(cols, maxColorValue = 255)
}
d$fill <- shade(d$pct, d$position == 0)
key <- expand.grid(value = 0:100, at_aug = c(TRUE, FALSE))
key$fill <- shade(key$value, key$at_aug)

# Text sizes are in points. A single text object represents each label.
label <- function(x, y, text, pt = 5.45, colour = ink, bold = FALSE, h = 0.5) {
  annotate("text", x = x, y = y, label = text, size = pt, size.unit = "pt",
           family = "Arial", colour = colour, hjust = h,
           fontface = if (bold) "bold" else "plain")
}
pos <- -4:10
active <- subset(d, n > 0)
p <- ggplot() +
  geom_tile(data = d, aes(position, y, fill = fill), width = .96, height = .94) +
  scale_fill_identity() +
  label(active$position, active$y, active$label, 5.25,
        ifelse(active$pct >= 60, "white", ink)) +
  annotate("segment", x = 5.5, xend = 5.5, y = c(5.5, 1.5), yend = c(8.5, 4.5),
           colour = grey, linewidth = .18, linetype = "22") +
  label(-6.55, 9.9, "Ribosomal P sites at the upstream AUG", 7.2, bold = TRUE, h = 0) +
  label(-6.55, c(9, 5), c("All footprints", "Distinct sequences"), 6.3, bold = TRUE, h = 0) +
  label(-5.6, aug$y, paste("Donor", aug$donor)) +
  label(11.95, c(9, 5), "At AUG", 5.45, red, TRUE) +
  label(11.95, aug$y, paste0(aug$n, "/", aug$total), 6, red, TRUE) +
  label(pos, 1.06, pos, 5.25, ifelse(pos == 0, red, ink)) +
  label(3, .33, "Position relative to the upstream AUG (nt)", 6) +
  label(-6.55, -.75, "P sites (%)", 5.45, h = 0) +
  geom_tile(data = key, aes(-.6 + value * .055, ifelse(at_aug, -.57, -.93), fill = fill),
            width = .11, height = .31) +
  label(-.6 + (0:4) * 1.375, -1.48, (0:4) * 25, 5.25) +
  label(-.95, c(-.57, -.99), c("At AUG", "Other sites"), 5, c(red, grey), h = 1) +
  annotate("segment", x = 6.35, xend = 7.55, y = -.75, yend = -.75,
           colour = grey, linewidth = .18, linetype = "22") +
  label(7.85, -.75, "Splice junction", 5.45, h = 0) +
  coord_cartesian(xlim = c(-6.72, 13.27), ylim = c(-1.86, 10.42), expand = FALSE) +
  theme_void() + theme(plot.margin = margin(0, 0, 0, 0),
                       plot.background = element_rect(fill = "white", colour = NA))

w <- 100 / 25.4
h <- 61 / 25.4
svglite::svglite("ribo.svg", width = w, height = h, fix_text_size = FALSE)
print(p)
invisible(dev.off())
ragg::agg_png("ribo.png", width = w, height = h, units = "in", res = 600)
print(p)
invisible(dev.off())
if (capabilities("aqua")) {
  quartz(type = "pdf", file = "ribo.pdf", width = w, height = h)
} else {
  cairo_pdf("ribo.pdf", width = w, height = h)
}
print(p)
invisible(dev.off())
