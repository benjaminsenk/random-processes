# Chapter 6.3 - Geometric Brownian motion: the functions. Parameters: run.R.

# Matrix of paths: the exponential of a Brownian motion with drift mu - sigma^2 / 2.
gbm_paths <- function(n_paths, s0, mu, sigma, t_max, n_steps = 300) {
  dt <- t_max / n_steps
  steps <- matrix(rnorm(n_steps * n_paths, (mu - sigma^2 / 2) * dt, sigma * sqrt(dt)), n_steps)
  s0 * exp(rbind(0, apply(steps, 2, cumsum)))
}

# Figure: paths | distribution of S_t | probability of being below the start.
gbm_draw <- function(s0 = 100, mu = 0.05, sigma = 0.5, t_max = 10, n_paths = 20, n_sim = 5000) {
  n_steps <- 300
  tt <- seq(0, t_max, length.out = n_steps + 1)
  X <- gbm_paths(n_sim, s0, mu, sigma, t_max, n_steps)
  plot_curves(tt, X[, seq_len(n_paths), drop = FALSE], s0 * exp(mu * tt), log = "y",
              main = "Sample paths (log scale)", ylab = expression(S[t]))
  lines(tt, s0 * exp((mu - sigma^2 / 2) * tt), col = INK, lwd = 2, lty = 2)
  key("top", "median", INK, lty = 2, lwd = 2)

  plot_density(X[n_steps + 1, ],
               function(x) dlnorm(x, log(s0) + (mu - sigma^2 / 2) * t_max, sigma * sqrt(t_max)),
               main = paste("Value at time", t_max), xlab = expression(S[t]), theory = "lognormal",
               trim = c(0, 0.95), ylab = "")

  i <- seq(16, n_steps + 1, by = 15)
  plot_compare(tt[i], rowMeans(X[i, ] < s0), pnorm(-(mu - sigma^2 / 2) * sqrt(tt[i]) / sigma),
               ylim = c(0, 1), main = "Below the starting value", xlab = "time t",
               ylab = "probability")
}
