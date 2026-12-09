# Chapter 5.2 - Ehrenfest urn: the functions. Parameters are in run.R.

# Number of balls in the left urn at steps 0..n. The chosen ball is in the left
# urn with probability x / N, and then it moves to the right; otherwise it comes in.
ehrenfest_path <- function(n, N, x0) {
  u <- runif(n) * N
  x <- numeric(n + 1)
  x[1] <- x0
  for (s in seq_len(n)) x[s + 1] <- if (u[s] < x[s]) x[s] - 1 else x[s] + 1
  x
}

ehrenfest_mean <- function(n, N, x0) N / 2 + (x0 - N / 2) * (1 - 2 / N)^n

# Figure: paths | long-run distribution | time to return to a state.
ehrenfest_draw <- function(N = 30, x0 = 30, n = 150, n_paths = 15, n_long = 100000) {
  x0 <- min(x0, N)
  X <- replicate(n_paths, ehrenfest_path(n, N, x0))
  plot_curves(0:n, X, mean = ehrenfest_mean(0:n, N, x0), ylab = "balls on the left", xlab = "step n")

  long <- ehrenfest_path(n_long, N, round(N / 2))
  plot_distribution(long, function(k) pbinom(k, N, 0.5), theory = "binomial",
                    main = paste("Long run,", format(n_long, scientific = FALSE), "steps"), xlab = "balls on the left")

  # States visited at least 20 times: average time between visits.
  visits <- split(seq_along(long), long)
  visits <- visits[lengths(visits) >= 20]
  state <- as.numeric(names(visits))
  plot_compare(state, vapply(visits, function(v) mean(diff(v)), numeric(1)),
               1 / dbinom(0:N, N, 0.5), x_theory = 0:N, xlim = c(0, N), log = "y",
               ylim = c(1, 2^N * 10), main = "Steps until a state returns (log scale)",
               xlab = "balls on the left", ylab = "steps", where = "top")
}
