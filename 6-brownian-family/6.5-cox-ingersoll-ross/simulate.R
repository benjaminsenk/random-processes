# Chapter 6.5 - Cox-Ingersoll-Ross process: the functions. Parameters: run.R.

# Exact step over a time dt: X -> scale * (noncentral chi-squared variable).
cir_scale <- function(dt, pull, sigma) sigma^2 * (1 - exp(-pull * dt)) / (4 * pull)
cir_step <- function(x, dt, level, pull, sigma) {
  scale <- cir_scale(dt, pull, sigma)
  scale * rchisq(length(x), df = 4 * pull * level / sigma^2, ncp = x * exp(-pull * dt) / scale)
}

cir_paths <- function(n_paths, x0, level, pull, sigma, t_max, n_steps = 300) {
  X <- matrix(x0, n_steps + 1, n_paths)
  for (s in seq_len(n_steps)) X[s + 1, ] <- cir_step(X[s, ], t_max / n_steps, level, pull, sigma)
  X
}

cir_density <- function(x, t, x0, level, pull, sigma) {
  scale <- cir_scale(t, pull, sigma)
  dchisq(x / scale, 4 * pull * level / sigma^2, x0 * exp(-pull * t) / scale) / scale
}
cir_cdf <- function(x, t, x0, level, pull, sigma) {
  scale <- cir_scale(t, pull, sigma)
  pchisq(x / scale, 4 * pull * level / sigma^2, x0 * exp(-pull * t) / scale)
}

# Figure: paths | distribution at an early time | long-run distribution.
cir_draw <- function(x0 = 3, level = 1, pull = 1, sigma = 0.8, t_max = 6, t_early = 0.5,
                     n_paths = 20, n_sim = 5000) {
  tt <- seq(0, t_max, length.out = 301)
  X <- cir_paths(n_paths, x0, level, pull, sigma, t_max)
  plot_curves(tt, X, level + (x0 - level) * exp(-pull * tt))

  plot_density(cir_step(rep(x0, n_sim), t_early, level, pull, sigma),
               function(x) cir_density(x, t_early, x0, level, pull, sigma),
               main = paste("Value at time", t_early), xlab = expression(X[t]),
               theory = "noncentral chi-squared")

  # One long path, looked at every 1 / pull units of time.
  long <- numeric(20000)
  long[1] <- level
  for (i in 2:20000) long[i] <- cir_step(long[i - 1], 1 / pull, level, pull, sigma)
  plot_density(long, function(x) dgamma(x, 2 * pull * level / sigma^2, 2 * pull / sigma^2),
               main = "Long run of one path", xlab = expression(X[t]), theory = "Gamma")
}
