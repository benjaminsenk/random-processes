# Chapter 4.6 - Undo walk: the functions. Parameters are in run.R.

# Many walks at once. Each keeps the list of its positions that can still be
# returned to; `height` is how many steps can be undone. Returns the positions
# and the heights at steps 0..n, one column per walk.
undo_paths <- function(n_walks, n, undo) {
  past <- matrix(0, n_walks, n + 1)
  height <- numeric(n_walks)
  X <- H <- matrix(0, n + 1, n_walks)
  w <- seq_len(n_walks)
  for (s in seq_len(n)) {
    back <- runif(n_walks) < undo
    here <- past[cbind(w, height + 1)]
    height <- pmax(0, height + ifelse(back, -1, 1))
    past[cbind(w, height + 1)[!back, , drop = FALSE]] <-
      here[!back] + sample(c(-1, 1), sum(!back), replace = TRUE)
    X[s + 1, ] <- past[cbind(w, height + 1)]
    H[s + 1, ] <- height
  }
  list(X = X, H = H)
}

# Distribution of the height at step n, and the mean height at steps 0..n.
undo_heights <- function(n, undo) {
  p <- c(1, numeric(n + 1))
  mean_height <- numeric(n + 1)
  for (s in seq_len(n)) {
    stay <- p[1] * undo
    p <- (1 - undo) * c(0, head(p, -1)) + undo * c(p[-1], 0)
    p[1] <- p[1] + stay
    mean_height[s + 1] <- sum(p * (seq_along(p) - 1))
  }
  list(p = p, mean = mean_height)
}

# P(X_n <= x): given its height h, the walk looks like a simple random walk of h steps.
undo_cdf <- function(x, n, undo) {
  p <- undo_heights(n, undo)$p
  h <- which(p > 1e-12) - 1
  vapply(x, function(v) sum(p[h + 1] * pbinom(floor((v + h) / 2), h, 0.5)), numeric(1))
}

# Figure: paths | typical distance | distribution at the end.
undo_draw <- function(undo = 0.5, n = 1000, n_paths = 20, n_sim = 3000) {
  W <- undo_paths(n_sim, n, undo)
  m <- undo_heights(n, undo)$mean
  plot_curves(0:n, W$X[, seq_len(n_paths), drop = FALSE], 0 * m, sqrt(m), ylab = expression(X[n]), xlab = "step n")

  k <- unique(round(10^seq(0, log10(n), length.out = 20)))
  plot(k, apply(W$X[k + 1, ], 1, sd), log = "xy", pch = 15, col = fade(BLUE, 0.7), ylim = c(0.3, 2 * sqrt(n)),
       main = "Typical distance, log scales", xlab = "step n", ylab = expression(sd(X[n])))
  lines(seq_len(n), sqrt(m[-1]), col = ORANGE, lwd = 2.5)
  lines(seq_len(n), sqrt(seq_len(n)), col = GREY, lwd = 2)
  key("topleft", c("simulated", "theory", "without undo"), c(fade(BLUE, 0.7), ORANGE, GREY), pch = c(15, NA, NA),
      lwd = c(NA, 2.5, 2))

  plot_distribution(W$X[n + 1, ], function(x) undo_cdf(x, n, undo), main = paste("Position after", n, "steps"),
                    xlab = expression(X[n]))
}
