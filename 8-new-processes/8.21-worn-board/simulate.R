# Chapter 8.21 - Worn-out Galton board: the functions. Parameters are in run.R.

# Balls fall through a triangle of pegs. At a peg that has sent L balls to the left
# and R to the right, the next one goes left with probability (a + L) / (2a + L + R).
# a = the hardness of the pegs. Returns the bin of each ball (number of times it went
# right), and for each peg (row, place) the balls that went left and right.
worn_board <- function(balls, rows, a) {
  L <- R <- matrix(0, rows, rows)
  bin <- integer(balls)
  u <- matrix(runif(balls * rows), rows)
  for (b in seq_len(balls)) {
    j <- 1
    for (r in seq_len(rows)) {
      l <- L[r, j]
      k <- R[r, j]
      if (u[r, b] < (a + l) / (2 * a + l + k)) {
        L[r, j] <- l + 1
      } else {
        R[r, j] <- k + 1
        j <- j + 1
      }
    }
    bin[b] <- j - 1
  }
  list(bin = bin, left = L, right = R)
}

# Probability that two balls end in the same bin.
worn_same_bin <- function(rows, a) {
  vapply(a, function(a) {
    split <- a / (2 * a + 1)                  # they part, if they meet at a peg
    p <- c(1, numeric(rows))                  # law of the distance of the two balls
    for (r in seq_len(rows)) {
      q <- p / 2 + c(p[-1], 0) / 4 + c(0, p[-(rows + 1)]) / 4
      q[1] <- p[1] * (1 - split) + p[2] / 4
      if (rows > 0) q[2] <- p[1] * split + p[2] / 2 + (if (rows > 1) p[3] / 4 else 0)
      p <- q
    }
    p[1]
  }, numeric(1))
}

# Figure: the board | its bins | two balls
worn_draw <- function(rows = 12, a = 0.5, balls = 3000, n_sim = 2000) {
  w <- worn_board(balls, rows, a)
  plot(NULL, xlim = c(-rows, rows) / 2, ylim = c(-rows, 1.5), axes = FALSE, xlab = "", ylab = "", main = paste("The paths of", balls, "balls"))
  for (r in seq_len(rows)) {
    j <- seq_len(r)
    x <- j - 1 - (r - 1) / 2
    thick <- function(k) 0.3 + 14 * sqrt(k / balls)
    segments(x, 1 - r, x - 0.5, -r, lwd = thick(w$left[r, j]), col = fade(BLUE, 0.65))
    segments(x, 1 - r, x + 0.5, -r, lwd = thick(w$right[r, j]), col = fade(BLUE, 0.65))
    points(x, rep(1 - r, r), pch = 16, cex = 0.5, col = INK)
  }
  h <- tabulate(w$bin + 1, rows + 1) / balls
  b <- dbinom(0:rows, rows, 0.5)
  plot(NULL, xlim = c(-0.6, rows + 0.6), ylim = c(0, 1.3 * max(h, b)), main = "Where they end", xlab = "bin", ylab = "share of the balls")
  rect(0:rows - 0.4, 0, 0:rows + 0.4, h, col = fade(BLUE, 0.6), border = NA)
  lines(0:rows, b, type = "o", pch = 16, col = ORANGE, lwd = 2)
  key("topleft", c("this board", "each single ball: binomial"), c(BLUE, ORANGE), pch = c(15, 16))

  at <- c(0.03, 0.1, 0.3, 1, 3, 10)
  sim <- vapply(at, function(v) mean(replicate(n_sim, diff(worn_board(2, rows, v)$bin) == 0)), 1)
  fine <- exp(seq(log(0.03), log(10), length.out = 60))
  plot_compare(at, sim, worn_same_bin(rows, fine), x_theory = fine, log = "x", main = "Do two balls end in the same bin?",
               xlab = "hardness of the pegs (log scale)", ylab = "probability", ylim = c(0, 1), where = "topright")
  abline(h = sum(b^2), lty = 2, col = GREY)
  text(0.03, sum(b^2), "pegs that never wear out", adj = c(0, -0.6), col = "#666666")
}
