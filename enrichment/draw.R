library(ggplot2)
titles <- c(go_bp="GO biological processes", go_mf="GO molecular functions",
            go_cc="GO cellular components", pathway="KEGG pathway enrichment")
for (key in commandArgs(TRUE)) {
  d <- read.delim(paste0(key, ".tsv"), check.names=FALSE, fileEncoding="UTF-8-BOM")
  stopifnot(all(d$adjusted_p <= 0.05), all(d$count >= 2),
            isTRUE(all.equal(d$fold_enrichment, d$count / d$query_n * d$universe / d$set_size)))
  d$term <- factor(d$term, levels=rev(d$term))
  limit <- 1.23 * max(d$fold_enrichment)
  at <- 2^seq(0, floor(log2(limit)), by=ceiling(log2(limit)/6))
  plot <- ggplot(d, aes(fold_enrichment, term)) +
    geom_point(aes(size=count, fill=-log10(adjusted_p)), shape=21, stroke=.23, colour="#234851") +
    scale_x_continuous("Fold enrichment", transform="log2", limits=c(1,limit), breaks=at, expand=c(0,0)) +
    scale_size_area("Genes", max_size=3.2, breaks=unique(range(d$count)), guide=guide_legend(order=2)) +
    scale_fill_gradientn("−log10(adj. P)", colours=c("#dceef2","#18788d","#113542"),
                         guide=guide_colourbar(order=1, display="rectangles")) +
    labs(title=titles[[key]], y=NULL) +
    theme_classic(base_family="Arial",base_size=9) +
    theme(text=element_text(colour="#191B1D"), axis.text=element_text(size=8,colour="#191B1D"),
          axis.text.x=element_text(margin=margin(t=1.2)),axis.text.y=element_text(margin=margin(r=2)),
          axis.ticks.y=element_blank(),axis.ticks.length=grid::unit(2,"pt"),
          axis.title.x=element_text(size=8.5,margin=margin(t=2)),axis.line=element_line(linewidth=.15),
          panel.grid.major.x=element_line(colour="#d9e1e5",linewidth=.14),
          plot.title=element_text(size=10,face="bold",hjust=.5,margin=margin(b=3)),plot.title.position="plot",
          plot.margin=margin(4,5,4,4),legend.title=element_text(size=8),
          legend.key.size=grid::unit(11,"pt"),legend.spacing.y=grid::unit(5,"pt"),
          legend.margin=margin(0,0,0,0),legend.box.spacing=grid::unit(6,"pt"))
  for (ext in c("svg","pdf","png")) {
    device <- switch(ext,svg=svglite::svglite,pdf=if (capabilities("aqua")) function(filename,...) grDevices::quartz(type="pdf",file=filename,...) else grDevices::cairo_pdf,png=ragg::agg_png)
    ggsave(paste0(key,".",ext),plot,device=device,width=if(key=="go_bp") 152 else 136,
           height=86,units="mm",dpi=360,bg="white")
  }
}
