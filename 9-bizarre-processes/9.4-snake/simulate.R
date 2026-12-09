# Chapter 9.4 - Snake: the functions. Parameters are in run.R.

# The path of the head: n + 1 grid points. It never turns back; it goes straight
# on with probability `straight`, otherwise left or right.
snake_head <- function(n, straight) {
  turn <- sample(c(0, 1, 3), n, replace = TRUE, prob = c(straight, (1 - straight) / 2, (1 - straight) / 2))
  way <- cumsum(turn) %% 4 + 1
  cbind(cumsum(c(0, c(1, 0, -1, 0)[way])), cumsum(c(0, c(0, 1, 0, -1)[way])))
}

# Length of the snake (in cells) at each moment. It grows by one cell per step.
# If the head arrives in a cell that it last visited k steps ago, and that cell is
# still part of the body, the snake bites off everything beyond it: k cells remain.
snake_lengths <- function(head) {
  cell <- paste(head[, 1], head[, 2])
  cell <- match(cell, unique(cell))
  last <- rep(-Inf, max(cell))
  out <- numeric(length(cell))
  size <- 0
  for (i in seq_along(cell)) {
    size <- min(size + 1, i - last[cell[i]])
    last[cell[i]] <- i
    out[i] <- size
  }
  out
}

# Number of self-avoiding walks with k = 0, 1, 2, ... steps on the square grid.
snake_saw <- c(1, 4, 12, 36, 100, 284, 780, 2172, 5916, 16268, 44100, 120292, 324932, 881500, 2374444, 6416596,
               17245332, 46466676, 124658732, 335116620, 897697164)

# P(length > k) in the long run, for straight = 1/3 (all three ways equally likely).
snake_tail <- function(k) snake_saw[k + 1] / ifelse(k == 0, 1, 4 * 3^(k - 1))

# Figure: the longest snake | its length over time | distribution of the length.
snake_draw <- function(straight = 1 / 3, n = 50000) {
  head <- snake_head(n, straight)
  size <- snake_lengths(head)
  best <- which.max(size)
  body <- head[(best - size[best] + 1):best, , drop = FALSE]
  before <- head[max(1, best - size[best] - 150):(best - size[best] + 1), , drop = FALSE]
  empty_map(range(body[, 1], before[, 1]), range(body[, 2], before[, 2]),
            paste("The longest snake:", size[best], "cells"))
  lines(before, col = "#d8d8d8", lwd = 2)
  m <- nrow(body)
  segments(body[-m, 1], body[-m, 2], body[-1, 1], body[-1, 2], col = blues(m - 1), lwd = 5)
  points(body[m, 1], body[m, 2], pch = 16, cex = 1.8, col = ORANGE)

  s <- seq_len(min(600, n))
  plot(s, size[s], type = "l", col = BLUE, ylim = c(0, 1.2 * max(size[s])), main = "It grows, and bites itself",
       xlab = "step n", ylab = "length")

  k <- 0:(max(5, quantile(size, 0.9995)))
  p <- vapply(k, function(v) mean(size > v), numeric(1))
  third <- abs(straight - 1 / 3) < 0.01
  plot(k[p > 0], p[p > 0], log = "y", pch = 15, col = fade(BLUE, 0.7), ylim = c(1 / n, 2), main = "P(length > k), log scale",
       xlab = "k", ylab = "")
  if (third) lines(0:20, snake_tail(0:20), col = ORANGE, lwd = 2.5)
  key("topright", c("simulated", if (third) "theory"), c(fade(BLUE, 0.7), if (third) ORANGE),
      pch = c(15, if (third) NA), lwd = c(NA, if (third) 2.5))
}
