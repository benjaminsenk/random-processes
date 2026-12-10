# Chapter 8.17 - Drunk sailors: the functions. Parameters are in run.R.

# Sailor i stands at x_i; 0 is the middle of the ship. They stagger (standard
# deviation `stagger` per unit of time), are pulled towards the middle, and slide
# down with the ship, whose tilt is the mean of all places:
#   dx = (-x + heavy * tilt) dt + stagger dB
# One ship: the tilt and the places over time, until |tilt| >= 1 (capsized).
sailors_ship <- function(n, heavy, stagger = 1, t_max = 30, dt = 0.01) {
  steps <- round(t_max / dt)
  x <- numeric(n)
  X <- matrix(NA_real_, steps + 1, n)
  X[1, ] <- x
  for (i in seq_len(steps)) {
    x <- x + dt * (heavy * mean(x) - x) + stagger * sqrt(dt) * rnorm(n)
    X[i + 1, ] <- x
    if (abs(mean(x)) >= 1) break
  }
  X <- X[seq_len(i + 1), , drop = FALSE]
  list(t = dt * (0:i), x = X, tilt = rowMeans(X))
}

# The tilt alone: d tilt = (heavy - 1) tilt dt + stagger / sqrt(n) dB. Times at which
# `ships` ships capsize. A correction catches excursions between two time steps.
sailors_capsize <- function(ships, n, heavy, stagger = 1, t_max = 1000, dt = 0.005) {
  s <- stagger / sqrt(n) * sqrt(dt)
  limit <- 1 - 0.5826 * s
  m <- numeric(ships)
  when <- rep(Inf, ships)
  who <- seq_len(ships)
  for (i in seq_len(t_max / dt)) {
    m <- m + dt * (heavy - 1) * m + s * rnorm(length(m))
    out <- abs(m) >= limit
    if (any(out)) {
      when[who[out]] <- i * dt
      who <- who[!out]
      m <- m[!out]
      if (!length(m)) break
    }
  }
  when
}
# Mean time until the ship capsizes.
sailors_mean_time <- function(n, heavy, stagger = 1) {
  c2 <- stagger^2 / n
  y <- seq(0, 1, length.out = 4001)
  h <- y[2]
  trap <- function(v) cumsum(c(0, (head(v, -1) + tail(v, -1)) / 2 * h))
  up <- exp((heavy - 1) * y^2 / c2)
  trap(2 / c2 / up * trap(up))[4001]
}

# Figure: one ship | is it stable? | does a larger crew help?
sailors_draw <- function(n = 30, heavy = 1.2, stagger = 1, n_sim = 300) {
  s <- sailors_ship(n, heavy, stagger)
  r <- max(abs(s$x)) * 1.2
  plot(NULL, xlim = range(s$t), ylim = c(-r, r), main = "One ship", xlab = "time t", ylab = "place on the ship")
  matlines(s$t, s$x, lty = 1, lwd = 0.6, col = fade(BLUE, 0.25))
  lines(s$t, s$tilt, lwd = 2.5, col = ORANGE)
  abline(h = c(-1, 1), lty = 2, col = GREY)
  key("topleft", c("sailors", "tilt", "capsizes"), c(BLUE, ORANGE, GREY), lwd = c(1, 2.5, 1), lty = c(1, 1, 2), horiz = TRUE)

  at <- c(0.9, 1, 1.2, 1.5, 2, 3)
  sim <- vapply(at, function(v) mean(sailors_capsize(n_sim, 10, v, stagger, 200)), 1)
  fine <- seq(0.7, 3, 0.02)
  plot_compare(at, sim, vapply(fine, function(v) sailors_mean_time(10, v, stagger), 1), x_theory = fine, log = "y", xlim = c(0.7, 3),
               main = "Ten sailors", xlab = "how top-heavy is the ship?", ylab = "mean time until it capsizes (log)",
               where = "topright")
  abline(v = 1, lty = 2, col = GREY)

  crew <- c(1, 3, 10, 30, 100, 300)
  fine <- exp(seq(0, log(300), length.out = 50))
  plot(NULL, xlim = c(1, 300), ylim = c(0.5, 2000), log = "xy", main = "Does a larger crew help?", xlab = "sailors (log scale)",
       ylab = "mean time until it capsizes (log)", yaxt = "n")
  axis(2, at = c(1, 10, 100, 1000), las = 1)
  cols <- c(AQUA, BLUE, ORANGE)
  lab <- c("0.9", "1", "1.5")
  for (j in 1:3) {
    v <- c(0.9, 1, 1.5)[j]
    tm <- vapply(fine, function(k) sailors_mean_time(k, v, stagger), 1)
    lines(fine, tm, col = cols[j], lwd = 2)
    use <- crew[vapply(crew, function(k) sailors_mean_time(k, v, stagger), 1) < 60]
    points(use, vapply(use, function(k) mean(sailors_capsize(n_sim, k, v, stagger, 500, 0.01)), 1), pch = 15, col = cols[j])
  }
  key("topleft", c("top-heavy 0.9: exponential", "1: proportional", "1.5: logarithmic"), cols, lwd = 2)
}
