# Chapter 8.9 - Moth: the functions. Parameters are in run.R.

# Places of the moth as complex numbers. The lamp is at 0, the moth starts at 1.
# In each step it flies a share `hop` of its distance to the lamp, in a direction
# that makes the given angle (in degrees) with the direction to the lamp, plus a
# normal error with standard deviation `noise` (in degrees).
moth_path <- function(n, angle, noise, hop) {
  theta <- (angle + noise * rnorm(n)) * pi / 180
  c(1, cumprod(1 - hop * exp(1i * theta)))
}

# Mean change of log(distance) in one step: below 0 the moth ends in the lamp.
moth_drift <- function(angle, noise, hop) {
  k <- 1:200
  vapply(angle, function(a) {
    -sum(hop^k / k * cos(k * a * pi / 180) * exp(-(k * noise * pi / 180)^2 / 2))
  }, numeric(1))
}
# Below this angle the moth is caught.
moth_critical <- function(noise, hop) {
  uniroot(function(a) moth_drift(a, noise, hop), c(45, 90), tol = 1e-9)$root
}

# Figure: three moths | distance to the lamp | which angle is safe?
moth_draw <- function(angle = 75, noise = 40, hop = 0.1, n = 600, n_paths = 10) {
  z <- moth_path(n, angle, noise, hop)
  r <- max(Mod(z))
  empty_map(c(-r, r), c(-r, r) * 1.1, sprintf("One moth, at %.3g degrees", angle))
  m <- length(z) - 1
  segments(Re(z[-length(z)]), Im(z[-length(z)]), Re(z[-1]), Im(z[-1]), col = blues(m), lwd = 1.5)
  points(0, 0, pch = 16, cex = 2, col = ORANGE)
  points(1, 0, pch = 1, cex = 1.3, col = INK)
  key("topleft", c("lamp", "start"), c(ORANGE, INK), pch = c(16, 1))

  D <- Mod(replicate(n_paths, moth_path(n, angle, noise, hop)))
  mean_log <- exp(moth_drift(angle, noise, hop) * (0:n))
  r <- range(D, mean_log)
  plot(NULL, xlim = c(0, n), ylim = r * c(1, (r[2] / r[1])^0.25), log = "y", main = "Distance to the lamp",
       xlab = "step", ylab = "distance (log scale)")
  matlines(0:n, D, lty = 1, col = fade(BLUE, 0.5))
  lines(0:n, mean_log, col = ORANGE, lwd = 2.5)
  key("topleft", c("simulated", "exp(drift x step)"), c(BLUE, ORANGE), lwd = c(1.3, 2.5))

  a <- seq(0, 180, 15)
  sim <- vapply(a, function(v) mean(log(Mod(1 - hop * exp(1i * (v + noise * rnorm(20000)) * pi / 180)))), 1)
  fine <- 0:180
  plot_compare(a, sim, moth_drift(fine, noise, hop), x_theory = fine, main = "Which angle is safe?",
               xlab = "angle to the lamp (degrees)", ylab = "drift of log(distance)")
  abline(h = 0, lty = 2, col = GREY)
  text(150, 0, "escapes above", pos = 3, offset = 0.2, col = "#666666", cex = 0.9)
  text(30, 0, "caught below", pos = 1, offset = 0.3, col = "#666666", cex = 0.9)
}
