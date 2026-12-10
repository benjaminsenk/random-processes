# Chapter 8.6 - Matryoshka walk: the functions. Parameters are in run.R.

# Steps 1..n of n_paths walks, one column each. Step i copies step floor(i / 2)
# with probability p; otherwise it is a fresh coin toss.
matryoshka_steps <- function(n, p, n_paths = 1) {
  x <- matrix(sample(c(-1, 1), n * n_paths, replace = TRUE), n)
  first <- 2
  while (first <= n) {                       # one generation at a time
    i <- first:min(2 * first - 1, n)
    copy <- matrix(runif(length(i) * n_paths) < p, length(i))
    parent <- x[i %/% 2, , drop = FALSE]
    x[i, ] <- ifelse(copy, parent, x[i, , drop = FALSE])
    first <- 2 * first
  }
  x
}
matryoshka_walk <- function(n, p, n_paths = 1) {
  rbind(0, apply(matryoshka_steps(n, p, n_paths), 2, cumsum))
}

# Exact variance of S_n. down[v] = sum of p^(distance to v) over v and all its
# descendants up to n. Then Var = down[1]^2 + (1 - p^2) * sum of the other squares.
matryoshka_var <- function(n, p) {
  vapply(n, function(m) {
    down <- rep(1, m)
    for (v in rev(seq_len(m))[-m]) down[v %/% 2] <- down[v %/% 2] + p * down[v]
    down[1]^2 + (1 - p^2) * sum(down[-1]^2)
  }, numeric(1))
}

# Exact distribution of S_n for n = 2^k - 1: P(S_n = -n), P(-n + 2), ..., P(n).
matryoshka_pmf <- function(k, p) {
  up <- c(0, 1)                              # law of the number of + steps, if step 1 is +
  for (j in seq_len(k - 1)) {
    child <- (1 + p) / 2 * up + (1 - p) / 2 * rev(up)
    up <- c(0, pmax(convolve(child, rev(child), type = "open"), 0))
  }
  (up + rev(up)) / 2
}

# Figure: paths | distribution | how fast it spreads
matryoshka_draw <- function(p = 0.9, k = 10, n_paths = 10, n_sim = 2000) {
  n <- 2^k - 1
  X <- matryoshka_walk(n, p, n_sim)
  few <- seq_len(min(n_paths, n_sim))
  plot_curves(0:n, X[, few, drop = FALSE], main = "Every doubling repeats the past",
              ylab = expression(S[n]), xlab = "step n")
  abline(v = 2^(k - 1:3), lty = 3, col = GREY)

  cdf <- pmf_cdf(matryoshka_pmf(k, p))
  plot_distribution(X[n + 1, ], function(s) cdf((s + n) / 2), main = paste("Position after", n, "steps"),
                    xlab = expression(S[n]), theory = "exact", step = 2)

  at <- 2^(2:k) - 1
  v <- matryoshka_var(at, p) / at
  others <- sapply(c(0.5, sqrt(0.5)), function(q) matryoshka_var(at, q) / at)
  plot_compare(at, apply(X[at + 1, ], 1, var) / at, v, log = "xy", main = "Variance per step",
               xlab = "steps n (log scale)", ylab = expression(Var(S[n]) / n),
               ylim = c(0.8, 3 * max(v, others)))
  matlines(at, others, lty = c(2, 1), col = GREY, lwd = 1.5)
  text(at[k - 3], others[k - 3, ], c("p = 0.5", "p = 0.707"), pos = 3, col = "#666666", cex = 0.9)
}
