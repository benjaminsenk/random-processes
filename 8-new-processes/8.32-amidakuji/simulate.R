# Chapter 8.32 - Amidakuji: the functions. Parameters are in run.R.

# n vertical lines, and rungs between neighbours, each at a random place. Rung r joins
# the lines gap[r] and gap[r] + 1 (from top to bottom). Everybody goes down, and
# crosses every rung that comes. Returns the places after 0, 1, ... rungs.
amida <- function(n, rungs) {
  gap <- sample.int(n - 1, rungs, replace = TRUE)
  X <- matrix(0, rungs + 1, n)
  x <- seq_len(n)
  X[1, ] <- x
  for (r in seq_len(rungs)) {
    a <- x == gap[r]
    b <- x == gap[r] + 1
    x[a] <- gap[r] + 1
    x[b] <- gap[r]
    X[r + 1, ] <- x
  }
  list(gap = gap, place = X)
}
# Exact probability that the one who starts at line `from` ends at line 1, ..., n.
amida_prob <- function(n, rungs, from = 1) {
  m <- seq_len(n - 1)
  speed <- 1 - 2 / (n - 1) * (1 - cos(pi * m / n))
  vapply(seq_len(n), function(j) {
    1 / n + 2 / n * sum(speed^rungs * cos(pi * m * (from - 0.5) / n) * cos(pi * m * (j - 0.5) / n))
  }, numeric(1))
}

# Figure: a lottery | where does the first one end? | how many rungs are enough?
amida_draw <- function(n = 8, rungs = 24, n_sim = 5000) {
  a <- amida(n, rungs)
  y <- c(0, seq_len(rungs), rungs + 1)
  plot(NULL, xlim = c(0.6, n + 0.4), ylim = c(rungs + 1.5, -0.14 * rungs), axes = FALSE, xlab = "", ylab = "", main = paste(n, "people,", rungs, "rungs"))
  segments(1:n, 0, 1:n, rungs + 1, col = GREY, lwd = 1.5)
  segments(a$gap, seq_len(rungs), a$gap + 1, seq_len(rungs), col = GREY, lwd = 1.5)
  for (i in c(1, n)) {
    p <- a$place[, i]
    lines(rep(p, each = 2), c(0, rep(seq_len(rungs), each = 2), rungs + 1), col = if (i == 1) ORANGE else BLUE, lwd = 3)
  }
  key("top", c("the first", "the last"), c(ORANGE, BLUE), lwd = 3, horiz = TRUE)

  end <- replicate(n_sim, { a <- amida(n, rungs); a$place[rungs + 1, 1] })
  h <- tabulate(end, n) / n_sim
  p <- amida_prob(n, rungs)
  plot(NULL, xlim = c(0.4, n + 0.6), ylim = c(0, 1.35 * max(h, p)), main = "Where does the first one end?", xlab = "line at the bottom", ylab = "probability")
  rect(1:n - 0.4, 0, 1:n + 0.4, h, col = fade(BLUE, 0.6), border = NA)
  points(1:n, p, pch = 16, col = ORANGE, cex = 1.3)
  abline(h = 1 / n, lty = 2, col = GREY)
  key("topright", c("simulated", "theory", "fair"), c(BLUE, ORANGE, GREY), pch = c(15, 16, NA), lty = c(NA, NA, 2))

  r <- unique(round(exp(seq(log(n / 2), log(6 * n^3), length.out = 80))))
  P <- vapply(r, function(k) amida_prob(n, k)[c(1, n)], numeric(2))
  plot(NULL, xlim = range(r), ylim = c(0, 0.9), log = "x", main = "How many rungs are enough?", xlab = "rungs (log scale)", ylab = "probability (exact)")
  matlines(r, t(P), lty = 1, lwd = 2.5, col = c(BLUE, ORANGE))
  abline(h = 1 / n, lty = 2, col = GREY)
  abline(v = rungs, lty = 3, col = GREY)
  key("topright", c("the first one ends straight below", "ends on the other side"), c(BLUE, ORANGE), lwd = 2.5)
}
