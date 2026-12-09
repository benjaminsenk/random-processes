# Chapter 6.7 - Stable Levy process: the functions. Parameters are in run.R.

# Symmetric stable random numbers, E(exp(i s X)) = exp(-|s|^alpha), by the method
# of Chambers, Mallows and Stuck. alpha = 2 is normal, alpha = 1 is Cauchy.
stable_numbers <- function(n, alpha) {
  u <- runif(n, -pi / 2, pi / 2)
  if (abs(alpha - 1) < 1e-9) return(tan(u))
  sin(alpha * u) / cos(u)^(1 / alpha) *
    (cos((1 - alpha) * u) / rexp(n))^((1 - alpha) / alpha)
}

# Paths of the process: increments over time dt are dt^(1/alpha) * (stable number).
stable_paths <- function(n_paths, alpha, t_max, n_steps = 1000) {
  steps <- matrix(stable_numbers(n_steps * n_paths, alpha), n_steps) *
    (t_max / n_steps)^(1 / alpha)
  rbind(0, apply(steps, 2, cumsum))
}

# In the plane: steps in a uniform direction, with a stable length.
stable_flight <- function(n, alpha) {
  angle <- runif(n, 0, 2 * pi)
  size <- abs(stable_numbers(n, alpha))
  cbind(cumsum(c(0, size * cos(angle))), cumsum(c(0, size * sin(angle))))
}

# Figure: paths | a flight in the plane | how likely are huge values.
stable_draw <- function(alpha = 1.5, t_max = 1, n_paths = 5, n_sim = 100000) {
  tt <- seq(0, t_max, length.out = 1001)
  X <- stable_paths(n_paths, alpha, t_max)
  # Break the line at big jumps, so that they look like jumps.
  jump <- rbind(FALSE, abs(diff(X)) > 0.06 * diff(range(X)))
  plot(NULL, xlim = c(0, t_max), ylim = range(X), main = paste("Sample paths, alpha =", alpha),
       xlab = "time t", ylab = expression(X[t]))
  for (j in seq_len(n_paths)) {
    piece <- cumsum(jump[, j])
    for (g in unique(piece)) lines(tt[piece == g], X[piece == g, j], col = fade(BLUE, 0.7))
  }

  f <- stable_flight(3000, alpha)
  empty_map(range(f[, 1]), range(f[, 2]), "A flight in the plane, light to dark")
  segments(f[-3001, 1], f[-3001, 2], f[-1, 1], f[-1, 2], col = blues(3000))
  points(0, 0, pch = 16, col = ORANGE, cex = 1.3)

  x <- sort(abs(stable_numbers(n_sim, alpha)))
  at <- 10^seq(-0.5, log10(x[n_sim - 20]), length.out = 25)
  plot(at, 1 - findInterval(at, x) / n_sim, log = "xy", pch = 15, col = fade(BLUE, 0.7),
       ylim = c(10 / n_sim, 3), main = expression("Tail: P(|" * X[1] * "| > x), log scales"),
       xlab = "x", ylab = "")
  xx <- 10^seq(-0.5, 6, length.out = 300)
  lines(xx, 2 * pnorm(-xx / sqrt(2)), col = GREY, lwd = 2)
  if (alpha < 2) {
    const <- 2 * gamma(alpha) * sin(pi * alpha / 2) / pi
    lines(xx[xx > 2], const * xx[xx > 2]^(-alpha), col = ORANGE, lwd = 2.5)
  }
  key("bottomleft", c("simulated", if (alpha < 2) "power law, for large x", "normal"),
      c(fade(BLUE, 0.7), if (alpha < 2) ORANGE, GREY), pch = c(15, if (alpha < 2) NA, NA),
      lwd = c(NA, if (alpha < 2) 2.5, 2))
}
