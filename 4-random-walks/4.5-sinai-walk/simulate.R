# Chapter 4.5 - Sinai's walk: the functions. Parameters are in run.R.

# Random environment: at every site, a random probability of stepping right.
# strength = 0 gives 1/2 everywhere.
sinai_environment <- function(n_sites, strength) plogis(strength * rnorm(n_sites))

# The landscape that the walker feels: it rises where the push is to the left.
# Site number `origin` is at height 0.
sinai_potential <- function(p, origin) {
  V <- cumsum(log((1 - p) / p))
  V - V[origin]
}

# Many walks, each in its own environment (one row of P per walk; the middle
# column is site 0). Returns the positions at steps 0..n, one column per walk.
sinai_paths <- function(P, n) {
  n_walks <- nrow(P)
  middle <- (ncol(P) + 1) / 2
  X <- matrix(0, n + 1, n_walks)
  x <- numeric(n_walks)
  u <- matrix(runif(n * n_walks), n_walks)
  for (s in seq_len(n)) {
    x <- x + ifelse(u[, s] < P[cbind(seq_len(n_walks), middle + x)], 1, -1)
    X[s + 1, ] <- x
  }
  X
}

# P(reach the right end before the left end) from site `start`, in a given
# environment p on sites 1..length(p). The two ends are sites 1 and length(p).
sinai_reach_right <- function(p, start) {
  L <- length(p)
  r <- (1 - p) / p
  w <- cumprod(c(1, r[2:(L - 1)]))
  sum(w[seq_len(start - 1)]) / sum(w)
}

# Figure: the landscape | walks in the same landscape | typical distance.
sinai_draw <- function(strength = 1, n = 5000, n_paths = 6, n_sim = 200) {
  width <- 2 * n + 1
  p <- sinai_environment(width, strength)
  X <- sinai_paths(matrix(p, n_paths, width, byrow = TRUE), n)
  r <- range(X) + c(-15, 15)
  site <- r[1]:r[2]
  V <- sinai_potential(p, n + 1)[site + n + 1]
  time_at <- tabulate(X - r[1] + 1, length(site)) / length(X)
  plot(site, V, type = "l", col = INK, lwd = 1.5, main = "Landscape, and where the walks spend time",
       xlab = "position", ylab = "height", ylim = c(min(V), max(V) + 0.15 * diff(range(V))))
  rect(site - 0.5, min(V), site + 0.5, min(V) + time_at / max(time_at) * 0.4 * diff(range(V)),
       col = fade(BLUE, 0.6), border = NA)
  key("top", c("height", "share of time"), c(INK, BLUE), lwd = c(1.5, NA), pch = c(NA, 15), horiz = TRUE)

  S <- rbind(0, apply(matrix(sample(c(-1, 1), n * n_paths, replace = TRUE), n), 2, cumsum))
  rr <- range(X, S)
  plot(NULL, xlim = c(0, n), ylim = rr + c(0, 0.2 * diff(rr)), main = "Walks in this landscape", xlab = "step n",
       ylab = "position")
  matlines(0:n, S, lty = 1, col = fade(GREY, 0.6))
  matlines(0:n, X, lty = 1, col = fade(BLUE, 0.8))
  key("topleft", c("in the landscape", "simple random walk"), c(BLUE, GREY), lwd = 2)

  P <- matrix(sinai_environment(n_sim * width, strength), n_sim)
  X <- abs(sinai_paths(P, n))
  k <- unique(round(10^seq(0, log10(n), length.out = 20)))
  plot(k, rowMeans(X[k + 1, ]), log = "xy", pch = 15, col = fade(BLUE, 0.7), ylim = c(0.5, 2 * sqrt(n)),
       main = "Average distance, log scales", xlab = "step n", ylab = "distance")
  lines(k, pmax(sqrt(2 * k / pi), 1), col = GREY, lwd = 2)
  key("topleft", c("in random landscapes", "simple random walk"), c(fade(BLUE, 0.7), GREY), pch = c(15, NA),
      lwd = c(NA, 2))
}
