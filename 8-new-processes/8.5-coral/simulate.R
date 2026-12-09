# Chapter 8.5 - Coral process: the functions. Parameters are in run.R.

# Points arrive at uniform places in the unit square (opposite sides glued). Each
# one jumps the share `pull` of the way towards the nearest earlier point, and
# stays there. Returns the points, where each came from (dx, dy = the way back to
# its nearest point) and the distance it found on arrival.
coral_points <- function(n, pull) {
  x <- y <- dx <- dy <- arrival <- numeric(n)
  x[1] <- runif(1)
  y[1] <- runif(1)
  wrap <- function(d) d - round(d)
  for (i in seq_len(n)[-1]) {
    u <- runif(1)
    v <- runif(1)
    k <- seq_len(i - 1)
    ex <- wrap(x[k] - u)
    ey <- wrap(y[k] - v)
    d <- ex^2 + ey^2
    j <- which.min(d)
    arrival[i] <- sqrt(d[j])
    x[i] <- (u + pull * ex[j]) %% 1
    y[i] <- (v + pull * ey[j]) %% 1
    dx[i] <- (1 - pull) * ex[j]
    dy[i] <- (1 - pull) * ey[j]
  }
  list(x = x, y = y, dx = dx, dy = dy, arrival = arrival)
}

# Figure: points | links | distance found by newcomers.
coral_draw <- function(pull = 0.95, n = 4000, n_sim = 10) {
  p <- coral_points(n, pull)
  empty_map(c(0, 1), c(0, 1), paste(n, "points, pull =", pull))
  rect(0, 0, 1, 1, border = "#c8c8c8")
  points(p$x, p$y, pch = 16, cex = 0.4, col = blues(n))

  empty_map(c(0, 1), c(0, 1), "The same, joined to what they landed near")
  rect(0, 0, 1, 1, border = "#c8c8c8")
  segments(p$x, p$y, p$x + p$dx, p$y + p$dy, col = blues(n), lwd = 1.5)

  A <- rowMeans(vapply(seq_len(n_sim), function(i) coral_points(n, pull)$arrival, numeric(n)))
  b <- unique(round(10^seq(log10(2), log10(n), length.out = 18)))
  group <- findInterval(seq_len(n), b, rightmost.closed = TRUE)
  ok <- group > 0
  k <- exp(tapply(log(seq_len(n))[ok], group[ok], mean))
  plot(k, tapply(A[ok], group[ok], mean), log = "xy", pch = 15, col = fade(BLUE, 0.7), ylim = c(min(1 / (2 * sqrt(n))), 1),
       main = "Distance found by newcomer n, log scales", xlab = "n", ylab = "")
  nn <- c(2, n)
  lines(nn, 0.5 / sqrt(nn), col = GREY, lwd = 2)
  if (pull >= 0.5 && pull < 1) lines(nn, 0.42 / sqrt((1 - pull) * nn), col = ORANGE, lwd = 2, lty = 2)
  key("topright", c("simulated", "no pull", if (pull >= 0.5 && pull < 1) "rule of thumb"),
      c(fade(BLUE, 0.7), GREY, if (pull >= 0.5 && pull < 1) ORANGE), pch = c(15, NA, NA)[seq_len(2 + (pull >= 0.5 && pull < 1))],
      lwd = c(NA, 2, 2)[seq_len(2 + (pull >= 0.5 && pull < 1))], lty = c(NA, 1, 2)[seq_len(2 + (pull >= 0.5 && pull < 1))])
}
