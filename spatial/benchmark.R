# Run from spatial/ with base R. Coordinates index 64-micrometre tiles.
tiles <- read.csv("tiles.csv")
stopifnot(!anyDuplicated(tiles[1:3]), all(tiles$depth >= 100),
          all(tiles$gpt2 >= 0), all(tiles$gpt2 <= tiles$depth))
sections <- split(tiles, tiles$section)
radii <- c(2, 5, 10)

# Summed-area tables give the exact training counts in each square.
predict_fold <- function(d, test) {
  nr <- max(d$row) + 1L
  nc <- max(d$col) + 1L
  index <- cbind(d$row + 1L, d$col + 1L)
  totals <- function(v) {
    a <- matrix(0, nr, nc)
    a[index[!test,,drop=FALSE]] <- v[!test]
    a <- rbind(0, cbind(0, t(apply(apply(a, 2, cumsum), 1, cumsum))))
    i <- index[test,1]
    j <- index[test,2]
    sapply(radii, function(r) {
      top <- pmax(1, i-r)
      left <- pmax(1, j-r)
      bottom <- pmin(nr+1, i+r+1)
      right <- pmin(nc+1, j+r+1)
      a[cbind(bottom,right)] - a[cbind(top,right)] -
        a[cbind(bottom,left)] + a[cbind(top,left)]
    })
  }
  rate <- sum(d$gpt2[!test]) / sum(d$depth[!test])
  local <- (totals(d$gpt2) + 1) / (totals(d$depth) + 1/rate)
  cbind(global=rate,local) * d$depth[test]
}

# The score is mean Poisson negative log likelihood, in nats per tile.
loss <- function(y, mu) -mean(dpois(y, mu, log=TRUE))
crossfit <- function(d, side, shift) {
  fold <- ((d$row+shift) %/% side) %% 2 + 2 * (((d$col+shift) %/% side) %% 2)
  x <- matrix(NA_real_, nrow(d), 4)
  for (k in 0:3) x[fold==k,] <- predict_fold(d, fold==k)
  stopifnot(all(is.finite(x)), all(x>0))
  x
}
evaluate <- function(side,shift) {
  x <- lapply(sections,crossfit,side=side,shift=shift)
  do.call(rbind,lapply(names(sections),function(id) {
    train <- setdiff(names(sections),id)
    score <- function(w) mean(vapply(train,function(i)
      loss(sections[[i]]$gpt2, drop(x[[i]] %*% w)), numeric(1)))
    single <- which.min(apply(diag(4)[,2:4],2,score))
    # Optimize over the closed simplex, allowing exactly zero weights.
    objective <- function(v) score(c(1-sum(v),v))
    gradient <- function(v) {
      w <- c(1-sum(v),v)
      g <- Reduce("+",lapply(train,function(i)
        colMeans(x[[i]] * (1 - sections[[i]]$gpt2 / drop(x[[i]] %*% w))))) / length(train)
      g[-1] - g[1]
    }
    fit <- constrOptim(rep(.25,3),objective,gradient,rbind(diag(3),rep(-1,3)),
                       c(0,0,0,-1),control=list(reltol=1e-12),outer.eps=1e-10)
    w <- c(1-sum(fit$par),fit$par)
    g <- c(0,gradient(fit$par))
    gap <- sum(w*g) - min(g)
    stopifnot(fit$convergence==0, all(w>=0), gap < 1e-5)
    d <- sections[[id]]
    mu <- drop(x[[id]] %*% w)
    if (side==4 && shift==0) {
      d$expected <- mu
      d$global <- x[[id]][,1]
      d$single <- x[[id]][,single+1]
      write.csv(d,paste0(id,"-predictions.csv"),row.names=FALSE)
    }
    data.frame(section=id,block_um=64*side,shift_um=64*shift,tiles=nrow(d),
               single_radius=radii[single],global=loss(d$gpt2,x[[id]][,1]),
               single=loss(d$gpt2,x[[id]][,single+1]),mixed=loss(d$gpt2,mu),
               gap=gap,w_global=w[1],w_2=w[2],w_5=w[3],w_10=w[4])
  }))
}
results <- rbind(evaluate(4,0),evaluate(4,2),evaluate(8,0),evaluate(8,4))
write.csv(results,"scores.csv",row.names=FALSE)
print(round(transform(results[6:8],gain=results$single-results$mixed),5))
