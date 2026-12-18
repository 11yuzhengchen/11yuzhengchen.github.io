# Negative control for spatial information at a fixed observed depth.
source("benchmark.R")
set.seed(280315)
out <- lapply(names(sections),function(id) {
  d <- sections[[id]]
  w <- as.numeric(results[results$section==id & results$block_um==256 & results$shift_um==0,10:13])
  score_gain <- function(y) {
    d$gpt2 <- y
    x <- crossfit(d,4,0)
    loss(y,x[,1])-loss(y,drop(x %*% w))
  }
  observed <- score_gain(d$gpt2)
  null <- replicate(100,score_gain(as.numeric(rmultinom(1,sum(d$gpt2),d$depth))))
  data.frame(section=id, observed=observed, median=median(null),
             low=unname(quantile(null,.025)), high=unname(quantile(null,.975)))
})
controls <- do.call(rbind,out)
write.csv(controls,"controls.csv",row.names=FALSE)
print(controls)
