# Chapter 3.3 - Telegraph process: the functions. Parameters are in run.R.

# One path: list(t, x) of the turning points. Constant speed; the direction
# flips at the points of a Poisson process.
tele_path <- function(speed, flips, t_max) {
  t <- c(0, sort(runif(rpois(1, flips * t_max), 0, t_max)), t_max)
  direction <- sample(c(-1, 1), 1) * (-1)^(seq_len(length(t) - 1))
  list(t = t, x = c(0, cumsum(speed * direction * diff(t))))
}

# Density of X_t strictly between -speed * t and speed * t.
tele_density <- function(x, t, speed, flips) {
  s <- sqrt(pmax((speed * t)^2 - x^2, 1e-12))
  z <- flips * s / speed
  ifelse(abs(x) >= speed * t, 0,
         exp(z - flips * t) / (2 * speed) *
           (flips * besselI(z, 0, TRUE) + flips * speed * t / s * besselI(z, 1, TRUE)))
}

tele_variance <- function(t, speed, flips) {
  speed^2 / flips * (t - (1 - exp(-2 * flips * t)) / (2 * flips))
}

# Figure: paths | position at the end | variance.
tele_draw <- function(speed = 1, flips = 1, t_max = 5, n_paths = 20, n_sim = 10000) {
  paths <- replicate(n_sim, tele_path(speed, flips, t_max), simplify = FALSE)
  plot(NULL, xlim = c(0, t_max), ylim = c(-1, 1.3) * speed * t_max, main = "Sample paths", xlab = "time t",
       ylab = expression(X[t]))
  segments(0, 0, t_max, c(-1, 1) * speed * t_max, col = ORANGE, lty = 2, lwd = 1.5)
  for (p in head(paths, n_paths)) lines(p$t, p$x, col = fade(BLUE, 0.6), lwd = 1.3)
  key("topleft", c("simulated path", "speed limit"), c(BLUE, ORANGE), lty = 1:2)

  end <- vapply(paths, function(p) tail(p$x, 1), numeric(1))
  plot_density(end, function(x) tele_density(x, t_max, speed, flips), main = paste("Position at time", t_max),
               xlab = expression(X[t]), trim = c(0, 1))

  at <- seq(0, t_max, length.out = 11)
  X <- vapply(paths, function(p) approx(p$t, p$x, at)$y, numeric(11))
  fine <- seq(0, t_max, length.out = 200)
  plot_compare(at, apply(X, 1, var), tele_variance(fine, speed, flips), x_theory = fine,
               main = "Variance", xlab = "time t", ylab = expression(Var(X[t])))
}
