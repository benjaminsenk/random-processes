# Chapter 6.6 - Fractional Brownian motion: the functions. Parameters: run.R.

fbm_covariance <- function(s, t, H) (s^(2 * H) + t^(2 * H) - abs(s - t)^(2 * H)) / 2

# Paths at times dt, 2 dt, ..., t_max (one column each): multiply independent
# normal numbers Z by a "square root" of the covariance matrix.
fbm_paths <- function(n_paths, H, t_max, n_steps = 300,
                      Z = matrix(rnorm(n_steps * n_paths), n_steps)) {
  t <- seq_len(n_steps) * t_max / n_steps
  root <- chol(outer(t, t, fbm_covariance, H = H))
  t(root) %*% Z
}

# Correlation between increments k steps apart.
fbm_correlation <- function(k, H) {
  (abs(k + 1)^(2 * H) - 2 * abs(k)^(2 * H) + abs(k - 1)^(2 * H)) / 2
}

# Figure: paths | same randomness, three values of H | correlation of increments.
fbm_draw <- function(H = 0.75, t_max = 1, n_paths = 20, n_sim = 2000) {
  n_steps <- 300
  tt <- c(0, seq_len(n_steps) * t_max / n_steps)
  X <- rbind(0, fbm_paths(max(n_sim, n_paths), H, t_max, n_steps))
  plot_curves(tt, X[, seq_len(n_paths), drop = FALSE], 0 * tt, tt^H, main = paste("Sample paths, H =", H))

  Z <- matrix(rnorm(n_steps), n_steps)
  Hs <- c(0.2, 0.5, 0.8)
  three <- sapply(Hs, function(h) rbind(0, fbm_paths(1, h, t_max, n_steps, Z)))
  cols <- c(AQUA, GREY, BLUE)
  r <- range(three)
  matplot(tt, three, type = "l", lty = 1, lwd = 1.5, col = cols, ylim = r + c(0, 0.3 * diff(r)),
          main = "Same randomness, three values of H", xlab = "time t", ylab = expression(X[t]))
  key("topleft", paste("H =", Hs), cols, lwd = 2, horiz = TRUE, seg.len = 1, x.intersp = 0.5)

  inc <- diff(X)
  k <- 0:10
  sim <- vapply(k, function(l) {
    mean(inc[seq_len(n_steps - l), ] * inc[seq_len(n_steps - l) + l, ])
  }, numeric(1)) / mean(inc^2)
  plot_compare(k, sim, fbm_correlation(k, H), main = "Correlation of increments",
               xlab = "steps apart", ylab = "correlation", where = "topright")
  abline(h = 0, lty = 2, col = GREY)
}
