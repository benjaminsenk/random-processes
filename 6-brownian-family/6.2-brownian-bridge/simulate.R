# Chapter 6.2 - Brownian bridge: the functions. Parameters are in run.R.

# Paths from a (at time 0) to b (at time t_max): take Brownian motion W and
# subtract a straight line, so that it ends in the right place.
bridge_paths <- function(n_paths, a, b, t_max, sigma = 1, n_steps = 500) {
  steps <- matrix(rnorm(n_steps * n_paths, 0, sigma * sqrt(t_max / n_steps)), n_steps)
  W <- rbind(0, apply(steps, 2, cumsum))
  share <- seq(0, 1, length.out = n_steps + 1)
  a + W - outer(share, W[n_steps + 1, ] - (b - a))
}

# The true maximum of each path, including the wiggles between grid points.
bridge_maximum <- function(X, dt, sigma = 1) {
  x <- X[-nrow(X), , drop = FALSE]
  y <- X[-1, , drop = FALSE]
  apply((x + y + sqrt((y - x)^2 - 2 * sigma^2 * dt * log(runif(length(x))))) / 2, 2, max)
}

bridge_max_cdf <- function(m, a, b, t_max, sigma = 1) {
  ifelse(m < max(a, b), 0, 1 - exp(-2 * (m - a) * (m - b) / (sigma^2 * t_max)))
}

# Figure: paths | standard deviation over time | the maximum.
bridge_draw <- function(a = 0, b = 0, sigma = 1, t_max = 1, n_paths = 20, n_sim = 5000) {
  n_steps <- 500
  tt <- seq(0, t_max, length.out = n_steps + 1)
  X <- bridge_paths(n_sim, a, b, t_max, sigma, n_steps)
  sd_t <- sigma * sqrt(tt * (t_max - tt) / t_max)
  plot_curves(tt, X[, seq_len(n_paths), drop = FALSE], a + (b - a) * tt / t_max, sd_t,
              ylab = expression(X[t]))

  i <- seq(1, n_steps + 1, by = 25)
  plot_compare(tt[i], apply(X[i, ], 1, sd), sd_t, x_theory = tt, main = "Standard deviation",
               xlab = "time t", ylab = expression(sd(X[t])))

  plot_density(bridge_maximum(X, t_max / n_steps, sigma), function(m) {
    ifelse(m < max(a, b), 0, 2 * (2 * m - a - b) / (sigma^2 * t_max) *
             exp(-2 * (m - a) * (m - b) / (sigma^2 * t_max)))
  }, main = "Highest point", xlab = "maximum")
}
