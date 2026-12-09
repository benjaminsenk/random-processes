# Chapter 6.1 - Brownian motion: the functions. Parameters are in run.R.

# Matrix of paths at times 0, dt, ..., t_max: one column per path.
bm_paths <- function(n_paths, t_max, drift = 0, sigma = 1, n_steps = 500) {
  dt <- t_max / n_steps
  steps <- matrix(rnorm(n_steps * n_paths, drift * dt, sigma * sqrt(dt)), n_steps)
  rbind(0, apply(steps, 2, cumsum))
}

# The true maximum of each path. Between two grid points a and b the path keeps
# wiggling; its maximum there can be drawn exactly (u is uniform on (0, 1)).
bm_maximum <- function(X, dt, sigma = 1) {
  a <- X[-nrow(X), , drop = FALSE]
  b <- X[-1, , drop = FALSE]
  u <- runif(length(a))
  apply((a + b + sqrt((b - a)^2 - 2 * sigma^2 * dt * log(u))) / 2, 2, max)
}

# P(maximum up to time t <= x)
bm_max_cdf <- function(x, t, drift = 0, sigma = 1) {
  s <- sigma * sqrt(t)
  pnorm((x - drift * t) / s) - exp(2 * drift * x / sigma^2) * pnorm((-x - drift * t) / s)
}

# Figure: paths | the maximum | a path in the plane.
bm_draw <- function(drift = 0, sigma = 1, t_max = 1, n_paths = 20, n_sim = 5000) {
  n_steps <- 500
  tt <- seq(0, t_max, length.out = n_steps + 1)
  X <- bm_paths(n_sim, t_max, drift, sigma, n_steps)
  plot_curves(tt, X[, seq_len(n_paths), drop = FALSE], drift * tt, sigma * sqrt(tt),
              ylab = expression(B[t]))

  h <- 1e-4 * sigma * sqrt(t_max)
  plot_density(bm_maximum(X, t_max / n_steps, sigma),
               function(x) (bm_max_cdf(x + h, t_max, drift, sigma) -
                              bm_max_cdf(x - h, t_max, drift, sigma)) / (2 * h),
               main = paste("Highest point up to time", t_max), xlab = "maximum")

  n <- 10000
  x <- bm_paths(2, t_max, drift, sigma, n)
  empty_map(range(x[, 1]), range(x[, 2]), "In the plane, light to dark")
  segments(x[-(n + 1), 1], x[-(n + 1), 2], x[-1, 1], x[-1, 2], col = blues(n))
  points(0, 0, pch = 16, col = ORANGE, cex = 1.3)
}
