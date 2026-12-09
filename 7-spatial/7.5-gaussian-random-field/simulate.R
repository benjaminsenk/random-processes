# Chapter 7.5 - Gaussian random field: the functions. Parameters are in run.R.

# Covariance between two points a distance r apart.
field_covariance <- function(r, reach, sd) sd^2 * exp(-r^2 / (2 * reach^2))

# The field on an n x n grid of the unit square, with opposite sides glued: take
# independent noise and smooth it, using the fast Fourier transform (fft).
field_simulate <- function(n, reach, sd) {
  d <- pmin(0:(n - 1), n - 0:(n - 1)) / n
  C <- field_covariance(sqrt(outer(d^2, d^2, "+")), reach, sd)
  spectrum <- pmax(Re(fft(C)), 0)
  noise <- matrix(rnorm(n * n), n)
  Re(fft(sqrt(spectrum) * fft(noise), inverse = TRUE)) / n^2
}

# Figure: map | landscape | covariance.
field_draw <- function(reach = 0.08, sd = 1, n_sim = 200) {
  n <- 80
  Z <- field_simulate(n, reach, sd)
  at <- (seq_len(n) - 0.5) / n
  empty_map(c(0, 1), c(0, 1), "Map (dark = high)")
  image(at, at, Z, col = blues(64), add = TRUE)

  old <- par(mar = c(1, 1, 3, 1))
  facet <- (Z[-1, -1] + Z[-1, -n] + Z[-n, -1] + Z[-n, -n]) / 4
  persp(at, at, Z, theta = 35, phi = 40, expand = 0.4, box = FALSE, border = NA, shade = 0.3,
        col = blues(64)[cut(facet, 64, labels = FALSE)], main = "The same field as a landscape")
  par(old)

  lag <- 0:20
  sim <- rowMeans(replicate(n_sim, {
    G <- field_simulate(n, reach, sd)
    vapply(lag, function(k) mean(G * G[(seq_len(n) + k - 1) %% n + 1, ]), numeric(1))
  }))
  fine <- seq(0, max(lag) / n, length.out = 200)
  plot_compare(lag / n, sim, field_covariance(fine, reach, sd), x_theory = fine, main = "Covariance",
               xlab = "distance", ylab = "covariance", where = "topright")
}
