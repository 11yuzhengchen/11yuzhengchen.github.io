source("benchmark.R")
stopifnot(identical(as.integer(table(tiles$section)),c(7447L,8418L,8448L)),
          all(tapply(tiles$gpt2,tiles$section,sum)==c(1054,5085,5331)))
for (id in names(sections)) {
  d <- sections[[id]]
  test <- (d$row %/% 4) %% 2 == 0 & (d$col %/% 4) %% 2 == 0
  p <- predict_fold(d,test)
  altered <- d
  altered$gpt2[test] <- 25
  stopifnot(identical(p,predict_fold(altered,test)))
  # Check the fast window sums against direct coordinate filtering.
  rate <- sum(d$gpt2[!test])/sum(d$depth[!test])
  for (j in round(seq(1,sum(test),length.out=25))) {
    i <- which(test)[j]
    dist <- pmax(abs(d$row-d$row[i]),abs(d$col-d$col[i]))
    direct <- sapply(radii,function(r){
      keep <- !test & dist<=r
      d$depth[i]*(sum(d$gpt2[keep])+1)/(sum(d$depth[keep])+1/rate)
    })
    stopifnot(max(abs(direct-p[j,-1]))<1e-10)
  }
}
