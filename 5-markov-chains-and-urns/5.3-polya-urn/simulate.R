# Chapter 5.3 - Polya urn: the functions. Parameters are in run.R.

# Number of red balls drawn so far, after 0..n draws: one column per urn.
polya_paths <- function(n_urns, n, red, blue, add) {
  K <- matrix(0, n + 1, n_urns)
  for (i in seq_len(n)) {
    share <- (red + add * K[i, ]) / (red + blue + add * (i - 1))
    K[i + 1, ] <- K[i, ] + (runif(n_urns) < share)
  }
  K
}

# P(k red among n draws), k = 0..n: the beta-binomial distribution.
polya_pmf <- function(n, red, blue, add) {
  k <- 0:n
  exp(lchoose(n, k) + lbeta(k + red / add, n - k + blue / add) - lbeta(red / add, blue / add))
}

# Figure: share of red | its limit | probability that draw k is red.
polya_draw <- function(red = 1, blue = 1, add = 1, n = 300, n_paths = 20, n_sim = 5000) {
  K <- polya_paths(n_sim, n, red, blue, add)
  share <- (red + add * K) / (red + blue + add * (0:n))
  plot(NULL, xlim = c(0, n), ylim = c(0, 1), main = "Each urn settles at its own level",
       xlab = "draws", ylab = "share of red balls")
  matlines(0:n, share[, seq_len(n_paths)], lty = 1, col = fade(BLUE, 0.6), lwd = 1.3)

  plot_density(share[n + 1, ], function(x) dbeta(x, red / add, blue / add),
               main = paste("Share of red after", n, "draws"), xlab = "share of red balls",
               theory = "Beta, the limit", trim = c(0, 1))

  k <- unique(round(seq(1, n, length.out = 30)))
  red_now <- rowMeans(K[k + 1, , drop = FALSE] - K[k, , drop = FALSE])
  plot_compare(k, red_now, rep(red / (red + blue), length(k)), ylim = c(0, 1),
               main = "Probability that draw k is red", xlab = "draw k", ylab = "probability")
}
