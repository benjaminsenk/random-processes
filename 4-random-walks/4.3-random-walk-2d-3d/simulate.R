# Chapter 4.3 - Random walk in 2D and 3D: the functions. Parameters are in run.R.

# One walk in d dimensions: in each step pick an axis and a direction.
walkd_path <- function(n, d) {
  steps <- matrix(0, n, d)
  steps[cbind(seq_len(n), sample(d, n, replace = TRUE))] <- sample(c(-1, 1), n, replace = TRUE)
  rbind(0, apply(steps, 2, cumsum))
}

# First return to the origin for many walks (Inf if not within n steps).
walkd_first_return <- function(n_walks, n, d) {
  pos <- matrix(0, n_walks, d)
  first <- rep(Inf, n_walks)
  for (s in seq_len(n)) {
    cell <- cbind(seq_len(n_walks), sample(d, n_walks, replace = TRUE))
    pos[cell] <- pos[cell] + sample(c(-1, 1), n_walks, replace = TRUE)
    first[is.infinite(first) & rowSums(pos != 0) == 0] <- s
  }
  first
}

# P(at the origin at step 2k) for k = 1..k_max, in dimension 1, 2 or 3.
walkd_at_origin <- function(k_max, d) {
  k <- seq_len(k_max)
  one <- exp(lchoose(2 * k, k) - 2 * k * log(2))
  if (d < 3) return(one^d)
  one * vapply(k, function(m) {
    ij <- expand.grid(i = 0:m, j = 0:m)
    ij <- ij[ij$i + ij$j <= m, ]
    sum(exp(2 * (lfactorial(m) - lfactorial(ij$i) - lfactorial(ij$j) -
                   lfactorial(m - ij$i - ij$j) - m * log(3))))
  }, numeric(1))
}

# P(returned by step 2k): solve u_k = f_1 u_{k-1} + ... + f_k u_0 for the
# first-return probabilities f, and add them up.
walkd_return <- function(k_max, d) {
  u <- c(1, walkd_at_origin(k_max, d))
  f <- numeric(k_max)
  for (k in seq_len(k_max)) {
    f[k] <- u[k + 1] - sum(f[seq_len(k - 1)] * u[k + 1 - seq_len(k - 1)])
  }
  cumsum(f)
}

# Figure: a 2D walk | a 3D walk | probability of having returned.
walkd_draw <- function(n = 10000, n_return = 60, n_sim = 4000) {
  shade <- blues(n)
  w <- walkd_path(n, 2)
  empty_map(range(w[, 1]), range(w[, 2]), paste("2D:", n, "steps, light to dark"))
  segments(w[-(n + 1), 1], w[-(n + 1), 2], w[-1, 1], w[-1, 2], col = shade)
  points(0, 0, pch = 16, col = ORANGE, cex = 1.3)

  w <- walkd_path(n, 3)
  to_screen <- empty_box(range(w[, 1]), range(w[, 2]), range(w[, 3]), paste("3D:", n, "steps"))
  s <- to_screen(w[, 1], w[, 2], w[, 3])
  segments(s$x[-(n + 1)], s$y[-(n + 1)], s$x[-1], s$y[-1], col = shade)
  o <- to_screen(0, 0, 0)
  points(o$x, o$y, pch = 16, col = ORANGE, cex = 1.3)

  k <- seq_len(n_return %/% 2)
  cols <- c(BLUE, ORANGE, AQUA)
  plot(NULL, xlim = c(0, n_return), ylim = c(0, 1.35), yaxt = "n", main = "Returned to the start by step n",
       xlab = "step n", ylab = "probability")
  axis(2, seq(0, 1, 0.2))
  for (d in 1:3) {
    first <- walkd_first_return(n_sim, n_return, d)
    lines(2 * k, walkd_return(max(k), d), col = INK)
    points(2 * k, sapply(2 * k, function(m) mean(first <= m)), pch = c(15, 16, 17)[d], col = cols[d])
  }
  abline(h = 0.3405, lty = 2, col = INK)
  key("topleft", c("1D", "2D", "3D", "theory", "3D, ever"), c(cols, INK, INK),
      pch = c(15:17, NA, NA), lty = c(NA, NA, NA, 1, 2), ncol = 2)
}
