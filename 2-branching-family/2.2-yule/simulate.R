# Chapter 2.2 - Yule process: the functions. Parameters are in run.R.

# One path on [0, t_max], as birth times. With k individuals alive the next
# birth comes after an Exp(beta * k) waiting time.
yule_path <- function(beta, t_max, y0 = 1) {
  times <- numeric(0)
  now <- 0
  while (now <= t_max) {
    k <- y0 + length(times) + 0:99
    chunk <- now + cumsum(rexp(100, rate = beta * k))
    times <- c(times, chunk)
    now <- tail(chunk, 1)
  }
  times[times <= t_max]
}

# P(Y_t <= n): y0 plus a negative binomial.
yule_cdf <- function(n, t, beta, y0 = 1) {
  pnbinom(n - y0, size = y0, prob = exp(-beta * t))
}

# Figure: paths (log scale) | distribution of Y_t | rescaled paths.
yule_draw <- function(beta, t_max, y0 = 1, n_paths = 20, n_sim = 5000) {
  paths <- replicate(n_sim, yule_path(beta, t_max, y0), simplify = FALSE)

  plot_paths(head(paths, n_paths), t_max, function(t) y0 * exp(beta * t),
             start = y0, log = "y", main = "Sample paths (log scale)",
             ylab = expression(Y[t]))

  plot_distribution(counts_at(paths, t_max, y0),
                    function(n) yule_cdf(n, t_max, beta, y0),
                    main = paste("Population at time", t_max),
                    xlab = expression(Y[t]), theory = "negative binomial")

  tt <- seq(0, t_max, length.out = 400)
  W <- sapply(head(paths, 8), function(p) exp(-beta * tt) * count_at(p, tt, y0))
  matplot(tt, W, type = "l", lty = 1, lwd = 1.5, col = fade(BLUE, 0.7),
          ylim = c(0, max(W)), xlab = "time t", ylab = expression(e^{-beta * t} * Y[t]),
          main = "Each path settles at its own level")
  abline(h = y0, col = ORANGE, lwd = 2.5)
}
