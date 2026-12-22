# Chapter 8.35 - Archipelago: the functions. Parameters are in run.R.

# A random landscape on a square without borders (a torus): a Gaussian field with mean
# 0 and variance 1. rough = how fine the hills are.
landscape_weights <- function(size, rough) {
  k <- c(0:(size / 2), -((size / 2 - 1):1))
  w <- exp(-outer(k^2, k^2, "+") / (2 * rough^2))
  w[1, 1] <- 0
  list(k = k, w = w / sum(w))
}
landscape <- function(size, rough) {
  w <- landscape_weights(size, rough)$w
  z <- matrix(complex(real = rnorm(size^2), imaginary = rnorm(size^2)), size)
  Re(fft(z * sqrt(w)))
}
# Mean square of the slope in one direction.
landscape_slope <- function(size, rough) {
  l <- landscape_weights(size, rough)
  sum(l$w * (2 * pi * l$k)^2)
}
# Islands minus lakes: corners - edges + squares of the land (the Euler number).
euler_number <- function(land) {
  n <- nrow(land)
  r <- land[c(2:n, 1), ]
  u <- land[, c(2:n, 1)]
  ru <- r[, c(2:n, 1)]
  sum(land) - sum(land & r) - sum(land & u) + sum(land & r & u & ru)
}
euler_mean <- function(level, slope) slope * (2 * pi)^-1.5 * level * exp(-level^2 / 2)

# Number of connected pieces of a set of cells. diagonal: do corners connect?
count_pieces <- function(set, diagonal = FALSE) {
  n <- nrow(set)
  todo <- set
  step <- rbind(c(1, 0), c(-1, 0), c(0, 1), c(0, -1), if (diagonal) rbind(c(1, 1), c(1, -1), c(-1, 1), c(-1, -1)))
  pieces <- 0
  while (any(todo)) {
    pieces <- pieces + 1
    now <- which(todo)[1]
    todo[now] <- FALSE
    while (length(now)) {
      i <- (now - 1) %% n
      j <- (now - 1) %/% n
      new <- unlist(lapply(seq_len(nrow(step)), function(s) (i + step[s, 1]) %% n + n * ((j + step[s, 2]) %% n) + 1))
      new <- unique(new[todo[new]])
      todo[new] <- FALSE
      now <- new
    }
  }
  pieces
}

# Figure: a map | islands and lakes | the difference
archipelago_draw <- function(level = 1, rough = 6, n_sim = 60, size = 128) {
  f <- landscape(size, rough)
  empty_map(c(0, 1), c(0, 1), sprintf("Sea level %.2g: %d islands", level, count_pieces(f > level)))
  at <- c(-10, level - 1.2, level - 0.5, level, level + 0.35, level + 0.9, 10)
  image(seq(0, 1, length.out = size + 1), seq(0, 1, length.out = size + 1), f, breaks = at, add = TRUE,
        col = c("#1c5f9e", "#3f8fcb", "#86c3e6", "#f0dfa6", "#7fb765", "#3e7d47"))
  u <- seq(-3, 3, 0.5)
  few <- replicate(max(3, n_sim / 8), { f <- landscape(size, rough); vapply(u, function(v) c(count_pieces(f > v), count_pieces(f <= v, TRUE)), numeric(2)) })
  m <- apply(few, 1:2, mean)
  plot(NULL, xlim = c(-3, 3), ylim = c(0, 1.3 * max(m)), main = "Islands and lakes", xlab = "sea level", ylab = "mean number (simulated)")
  lines(u, m[1, ], type = "o", pch = 15, col = ORANGE, lwd = 2)
  lines(u, m[2, ], type = "o", pch = 16, col = BLUE, lwd = 2)
  key("topright", c("pieces of land", "pieces of water"), c(ORANGE, BLUE), pch = c(15, 16), lwd = 2)

  e <- rowMeans(replicate(n_sim, { f <- landscape(size, rough); vapply(u, function(v) euler_number(f > v), 1) }))
  fine <- seq(-3, 3, 0.05)
  s <- landscape_slope(size, rough)
  plot_compare(u, e, euler_mean(fine, s), x_theory = fine, main = "Islands minus lakes", xlab = "sea level", ylab = "mean number",
               ylim = c(-1.1, 1.5) * max(euler_mean(fine, s)))
  abline(v = c(-1, 1), lty = 2, col = GREY)
}
