# Chapter 6.4 - Ornstein-Uhlenbeck process: the functions. Parameters: run.R.

# Matrix of paths, using the exact step from one grid time to the next:
#   X -> level + (X - level) * exp(-pull * dt) + normal noise
ou_paths <- function(n_paths, x0, level, pull, sigma, t_max, n_steps = 300) {
  dt <- t_max / n_steps
  keep <- exp(-pull * dt)
  noise <- sigma * sqrt((1 - keep^2) / (2 * pull))
  X <- matrix(x0, n_steps + 1, n_paths)
  for (s in seq_len(n_steps)) {
    X[s + 1, ] <- level + (X[s, ] - level) * keep + rnorm(n_paths, 0, noise)
  }
  X
}

ou_mean <- function(t, x0, level, pull) level + (x0 - level) * exp(-pull * t)
ou_sd <- function(t, pull, sigma) sigma * sqrt((1 - exp(-2 * pull * t)) / (2 * pull))

# Figure: paths | distribution of X_t | memory.
ou_draw <- function(x0 = 4, level = 0, pull = 1, sigma = 1, t_max = 6, n_paths = 20, n_sim = 5000) {
  tt <- seq(0, t_max, length.out = 301)
  X <- ou_paths(n_sim, x0, level, pull, sigma, t_max)
  plot_curves(tt, X[, seq_len(n_paths), drop = FALSE], ou_mean(tt, x0, level, pull),
              ou_sd(tt, pull, sigma))

  plot_density(X[301, ], function(x) dnorm(x, ou_mean(t_max, x0, level, pull), ou_sd(t_max, pull, sigma)),
               main = paste("Value at time", t_max), xlab = expression(X[t]), theory = "normal",
               trim = c(0.001, 0.999))

  # One long path that starts at its level.
  long <- ou_paths(1, level, level, pull, sigma, 2000 / pull, 40000)
  lag <- seq(0, 4 / pull, length.out = 17)
  sim <- acf(long[, 1], lag.max = 80, plot = FALSE)$acf[seq(1, 81, by = 5)]
  plot_compare(lag, sim, exp(-pull * lag), main = "Memory fades exponentially", xlab = "time lag",
               ylab = "correlation", where = "topright")
}
