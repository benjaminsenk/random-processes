# Chapter 8.2 - Yule process with random rate: the functions. Parameters: run.R.

# Population at time t in n independent worlds. Each world draws its birth rate
# once; given the rate b, the population is geometric with success exp(-b t).
ryule_at <- function(n, t, shape, rate) {
  b <- rgamma(n, shape, rate)
  ceiling(rexp(n) / -log1p(-exp(-b * t)))
}

# One path as birth times (at most max_size of them).
ryule_path <- function(t_max, shape, rate, max_size = 5000) {
  times <- cumsum(rexp(max_size, rgamma(1, shape, rate) * seq_len(max_size)))
  times[times <= t_max]
}

# P(Y_t > n): average of (1 - exp(-b t))^n over the rate b. For shape = 1 this is
# an exact Yule-Simon distribution.
ryule_tail <- function(n, t, shape, rate) {
  if (shape == 1) {
    rho <- rate / t
    return(rho * exp(lbeta(rho, n + 1)))
  }
  b <- qgamma((seq_len(20000) - 0.5) / 20000, shape, rate)
  vapply(n, function(k) mean(exp(k * log1p(-exp(-b * t)))), numeric(1))
}

ryule_mean <- function(t, shape, rate) ifelse(t < rate, (1 - t / rate)^(-shape), Inf)

# Figure: paths | tails at three times | running averages.
ryule_draw <- function(shape = 1, rate = 1, horizon = 1.5, n_paths = 30, n_sim = 100000) {
  t_max <- horizon * rate
  paths <- replicate(n_paths, ryule_path(t_max, shape, rate), simplify = FALSE)
  plot(NULL, xlim = c(0, t_max), ylim = c(1, 1e4), log = "y", main = "Each path has its own rate", xlab = "time t",
       ylab = expression(Y[t]))
  for (p in paths) lines(c(0, p, t_max), 1 + c(0, seq_along(p), length(p)), type = "s", col = fade(BLUE, 0.5))
  tt <- seq(0, rate * 0.9999, length.out = 2000)
  lines(tt, ryule_mean(tt, shape, rate), col = ORANGE, lwd = 2.5)
  abline(v = rate, lty = 2, col = ORANGE)
  key("topleft", c("simulated path", "expected value", "it becomes infinite"), c(BLUE, ORANGE, ORANGE),
      lty = c(1, 1, 2), lwd = c(1.2, 2.5, 1.5))

  times <- rate * c(0.5, 1, 1.5)
  cols <- c(BLUE, ORANGE, AQUA)
  n <- unique(round(10^seq(0, 4, length.out = 25)))
  plot(NULL, xlim = c(1, 1e4), ylim = c(20 / n_sim, 1.5), log = "xy", main = expression("Tail: P(" * Y[t] * " > n), log scales"),
       xlab = "n", ylab = "")
  for (i in 1:3) {
    y <- sort(ryule_at(n_sim, times[i], shape, rate))
    p <- 1 - findInterval(n, y) / n_sim
    points(n[p > 0], p[p > 0], pch = c(15, 16, 17)[i], col = cols[i])
    lines(n, ryule_tail(n, times[i], shape, rate), col = INK)
  }
  key("bottomleft", c(paste("t =", signif(times, 3)), "theory"), c(cols, INK), pch = c(15, 16, 17, NA), lty = c(NA, NA, NA, 1))

  n <- unique(round(10^seq(1, log10(n_sim), length.out = 300)))
  avg <- sapply(times[c(1, 3)], function(t) (cumsum(ryule_at(n_sim, t, shape, rate)) / seq_len(n_sim))[n])
  matplot(n, avg, type = "l", lty = 1, lwd = 2, log = "xy", col = cols[c(1, 3)], main = "Average over n worlds",
          xlab = "n", ylab = "average population")
  key("topleft", c(paste("t =", signif(times[1], 3), "(finite mean)"), paste("t =", signif(times[3], 3), "(infinite mean)")),
      cols[c(1, 3)], lwd = 2)
}
