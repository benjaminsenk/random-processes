# Chapter 9.6 - Daydream: the functions. Parameters are in run.R.

# One sweep over an L x L canvas of hues (angles, in radians; opposite sides
# glued). Every cell copies the hue of one of five cells (itself or a neighbour),
# a little wrong. All cells do so at the same time.
dream_sweep <- function(H, drift) {
  L <- nrow(H)
  pick <- sample.int(5, L * L, replace = TRUE)
  r <- (as.vector(row(H)) - 1 + c(0, 1, -1, 0, 0)[pick]) %% L + 1
  k <- (as.vector(col(H)) - 1 + c(0, 0, 0, 1, -1)[pick]) %% L + 1
  matrix(H[cbind(r, k)] + rnorm(L * L, 0, drift), L)
}
dream_canvas <- function(L, n, drift) {
  H <- matrix(runif(L * L, 0, 2 * pi), L)
  for (s in seq_len(n)) H <- dream_sweep(H, drift)
  H
}

# Exact E cos(hue(x) - hue(y)) after n sweeps, for every displacement y - x.
dream_correlation <- function(L, n, drift) {
  before <- c(L, seq_len(L - 1))
  after <- c(2:L, 1)
  blur <- function(M) (M + M[before, ] + M[after, ] + M[, before] + M[, after]) / 5
  C <- matrix(0, L, L)
  C[1, 1] <- 1
  for (s in seq_len(n)) {
    C <- exp(-drift^2) * blur(blur(C))
    C[1, 1] <- 1
  }
  C
}

dream_picture <- function(H, main) {
  L <- nrow(H)
  empty_map(c(0, 1), c(0, 1), main)
  at <- (seq_len(L) - 0.5) / L
  wheel <- hcl(seq(0, 358, by = 2), 70, 70)
  image(at, at, floor((H %% (2 * pi)) / (2 * pi) * 180), zlim = c(0, 179), col = wheel, add = TRUE, useRaster = TRUE)
}

# Figure: canvas early | canvas late | how similar are cells?
dream_draw <- function(drift = 0.06, n = 400, L = 100, n_sim = 8) {
  early <- max(1, n %/% 20)
  H <- dream_canvas(L, early, drift)
  dream_picture(H, paste("After", early, "sweeps"))
  for (s in seq_len(n - early)) H <- dream_sweep(H, drift)
  dream_picture(H, paste("After", n, "sweeps"))

  lag <- 0:min(20, L %/% 2)
  sim <- rowMeans(replicate(n_sim, {
    H <- dream_canvas(L, n, drift)
    vapply(lag, function(k) {
      i <- (seq_len(L) + k - 1) %% L + 1
      (mean(cos(H - H[i, ])) + mean(cos(H - H[, i]))) / 2
    }, numeric(1))
  }))
  plot_compare(lag, sim, dream_correlation(L, n, drift)[lag + 1, 1], main = "Similarity of two cells",
               xlab = "distance", ylab = "E cos(difference of hues)", where = "topright")
}
