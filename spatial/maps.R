# Run after benchmark.R. The array coordinates preserve the native grid orientation.
library(grid)
maps <- lapply(c("P1CRC","P2CRC","P5CRC"),function(id) read.csv(paste0(id,"-predictions.csv")))
pal <- colorRampPalette(c("#EEF0F1","#7CCFC1","#127878","#173456","#582768"),space="Lab")(256)
cap <- 200
for (ext in c("svg","pdf","png")) {
  switch(ext,svg=svglite::svglite("maps.svg",6.3,6.48,fix_text_size=FALSE),
         pdf=if (capabilities("aqua")) quartz(type="pdf",file="maps.pdf",width=6.3,height=6.48) else cairo_pdf("maps.pdf",6.3,6.48),
         png=ragg::agg_png("maps.png",6.3,6.48,units="in",res=320))
  grid.newpage()
  pushViewport(viewport(xscale=c(0,454),yscale=c(467,0),gp=gpar(fontfamily="Arial",col="#182735")))
  grid.text(c("Observed","Single scale","Multiscale"),c(91,235,379),10,
            default.units="native",gp=gpar(fontsize=10,fontface="bold"))
  for (i in 1:3) {
    d <- maps[[i]]
    y <- 87+139*(i-1)
    grid.text(sub("CRC","",d$section[1]),10,y,rot=90,default.units="native",
              gp=gpar(fontsize=10,fontface="bold"))
    for (j in 1:3) {
      field <- c("gpt2","single","expected")[j]
      z <- d[[field]]*1e6/d$depth
      img <- matrix("#FFFFFF",105,105)
      img[cbind(d$row+1,d$col+1)] <- pal[1+floor(255*sqrt(pmin(z/cap,1)))]
      grid.raster(img,91+144*(j-1),y,width=134,height=134,default.units="native",interpolate=FALSE)
    }
  }
  grid.text("GPT2 per million UMIs",22,440,just="left",default.units="native",gp=gpar(fontsize=9))
  grid.raster(matrix(pal,nrow=1),223,439,width=178,height=8,default.units="native",interpolate=FALSE)
  ticks <- c(0,10,50,100,200)
  grid.text(c("0","10","50","100","200+"),134+178*sqrt(ticks/cap),451,default.units="native",gp=gpar(fontsize=8))
  grid.lines(c(380,380+134/6.72),c(440,440),default.units="native",gp=gpar(lwd=2,lineend="butt"))
  grid.text("1 mm",407,440,just="left",default.units="native",gp=gpar(fontsize=9))
  dev.off()
}
