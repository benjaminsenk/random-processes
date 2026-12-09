# Chapter 7.6 - Parking process: the functions. Parameters are in run.R.

# Fill a street of the given length with cars of length 1, until no gap is left
# that could take another one. Returns the left ends, in order of arrival within
# each gap. (Cars in separate gaps do not influence each other, so the gaps can
# be filled one after another.)
park_street <- function(length) {
  cars <- numeric(0)
  from <- 0
  to <- length
  while (TRUE) {
    fits <- to - from >= 1
    if (!any(fits)) return(sort(cars))
    from <- from[fits]
    to <- to[fits]
    x <- from + runif(length(from)) * (to - from - 1)
    cars <- c(cars, x)
    new_from <- c(from, x + 1)
    to <- c(x, to)
    from <- new_from
  }
}

# Expected number of cars on streets of length 0, h, 2h, ..., from Renyi's equation
#   M(x + 1) = 1 + (2 / x) * integral of M from 0 to x.
park_mean <- function(x_max, h = 0.005) {
  k <- round(1 / h)
  n <- ceiling(x_max / h) + 1
  M <- numeric(n)
  total <- 0                            # integral of M so far (trapezoid rule)
  M[k + 1] <- 1
  for (i in seq_len(max(0, n - k - 1))) {
    total <- total + h * (M[i] + M[i + 1]) / 2
    M[i + k + 1] <- 1 + 2 * total / (i * h)
  }
  list(x = (seq_len(n) - 1) * h, M = M)
}

# Long streets: density of the gaps between neighbouring parked cars.
park_gap_density <- function(x) {
  t <- seq(1e-6, 60, length.out = 6000)
  h <- t[2] - t[1]
  b <- exp(-2 * cumsum((1 - exp(-t)) / t) * h)   # integral over t of (1 - e^-t) / t
  vapply(x, function(v) if (v < 0 || v > 1) 0 else 2 * sum(t * b * exp(-v * t)), numeric(1)) / sum(b)
}
park_constant <- 0.7475979

# Figure: streets | share of the street covered | gaps.
park_draw <- function(length = 40, n_sim = 300) {
  plot(NULL, xlim = c(0, length), ylim = c(0.5, 12.5), yaxt = "n", main = "Twelve full streets", xlab = "position",
       ylab = "")
  for (i in 1:12) {
    x <- park_street(length)
    segments(0, i - 0.3, length, i - 0.3, col = "#c8c8c8")
    rect(x, i - 0.3, x + 1, i + 0.3, col = BLUE, border = "white")
  }

  th <- park_mean(length)
  at <- unique(round(seq(1, length, length.out = 20), 1))
  sim <- vapply(at, function(l) mean(replicate(n_sim, length(park_street(l)))) / l, numeric(1))
  show <- th$x >= 0.5
  plot_compare(at, sim, th$M[show] / th$x[show], x_theory = th$x[show], ylim = c(0, 1.3),
               main = "Share of the street covered", xlab = "length of the street", ylab = "share")
  abline(h = park_constant, lty = 2, col = INK)

  gaps <- unlist(replicate(n_sim, diff(park_street(max(length, 10))) - 1, simplify = FALSE))
  plot_density(gaps, park_gap_density, main = "Gaps between cars", xlab = "gap", theory = "theory, long street",
               trim = c(0, 1))
}
