# Chapter 9.5 - Galaxy: the functions. Parameters are in run.R.

# Original stars: a Poisson number, uniform in a disc of radius `core`. A star at
# distance d and angle a has an echo at distance ratio * d and angle a + twist
# with probability p; the echo may have an echo, and so on, up to distance 1.
galaxy_stars <- function(originals, p, ratio, twist, core = 1) {
  n <- rpois(1, originals)
  d <- core * sqrt(runif(n))
  a <- runif(n, 0, 2 * pi)
  room <- floor(-log(d) / log(ratio))
  wish <- if (p >= 1) rep(Inf, n) else rgeom(n, 1 - p)
  k <- pmin(room, wish)
  i <- rep(seq_len(n), k + 1)
  g <- sequence(k + 1) - 1
  list(d = d[i] * ratio^g, a = a[i] + g * twist)
}

# Variance / mean of the number of stars at distances in (b, x * b], originals everywhere.
galaxy_dispersion <- function(x, p, ratio) {
  q <- p / ratio^2
  vapply(x, function(v) {
    k <- seq_len(max(1, floor(log(v) / log(ratio)) + 1))
    1 + 2 * sum(q^k * pmax(v^2 - ratio^(2 * k), 0)) / (v^2 - 1)
  }, numeric(1))
}

galaxy_picture <- function(s, main, shake = 0) {
  empty_map(c(-1, 1), c(-1, 1), main)
  rect(-1.04, -1.04, 1.04, 1.04, col = "#0b1730", border = NA)
  x <- s$d * cos(s$a) + shake * s$d * rnorm(length(s$d))
  y <- s$d * sin(s$a) + shake * s$d * rnorm(length(s$d))
  points(x, y, pch = 16, cex = 0.25 + 0.5 * runif(length(x)), col = colorRampPalette(c("#ffffff", "#7db4f5"))(100)[1 + floor(99 * pmin(s$d, 1))])
}

# Figure: a visible galaxy | an invisible one | how to find it.
galaxy_draw <- function(originals = 40, p = 0.98, ratio = 1.05, twist = 0.15, core = 0.12, n_sim = 3000) {
  galaxy_picture(galaxy_stars(originals, p, ratio, twist, core), "Originals only in the centre", shake = 0.03)
  q <- p / ratio^2
  galaxy_picture(galaxy_stars(originals, p, ratio, twist, 1), "Originals everywhere")

  b <- ratio^-12
  x <- ratio^seq(0.1, 12, length.out = 24)
  counts <- t(replicate(n_sim, {
    d <- sort(galaxy_stars(originals, p, ratio, twist, 1)$d)
    findInterval(pmin(b * x, 1), d) - findInterval(b, d)
  }))
  fine <- ratio^seq(0.02, 12, length.out = 300)
  theory <- galaxy_dispersion(fine, p, ratio)
  plot_compare(x, apply(counts, 2, var) / colMeans(counts), theory, x_theory = fine, ylim = c(0, 1.3 * max(theory)),
               main = "Counting stars in rings", xlab = "outer / inner radius of the ring", ylab = "variance / mean")
  abline(h = 1, lty = 2, col = GREY)
  abline(v = ratio, lty = 2, col = INK)
  key("bottomright", "ratio", INK, lty = 2)
}
