# Draws the figures of the paper. From the repository root:
#   Rscript paper/echo/figures.R
source("R/common.R")
source("8-new-processes/8.3-echo/simulate.R")
source("9-bizarre-processes/9.5-galaxy/simulate.R")

picture <- function(name, seed, height, draw, width = 6.3) {
  cairo_pdf(file.path("paper/echo/figures", paste0(name, ".pdf")), width, height, pointsize = 9.5, family = "TeX Gyre Pagella")
  on.exit(dev.off())
  set.seed(seed)
  par(mar = c(3.2, 3.4, 1.8, 0.6), bty = "n", las = 1, tcl = -0.25, mgp = c(2.1, 0.5, 0), fg = "#b0b0b0",
      col.axis = "#555555", col.lab = INK, col.main = INK, font.main = 1, cex.main = 1)
  draw()
}

# The families, and what an observer sees.
picture("families", 11, 3, function() {
  e <- echo_points(1.5, 0.85, 2, 24)
  n <- max(e$family)
  par(mar = c(3.2, 0.6, 0.4, 0.6))
  plot(NULL, log = "x", xlim = range(e$t), ylim = c(-4, n + 1), yaxt = "n", xlab = "time (logarithmic scale)", ylab = "")
  o <- e$generation == 0
  last <- c(which(o)[-1] - 1, length(e$t))
  segments(e$t[o], e$family[o], e$t[last], e$family[o], col = fade(BLUE, 0.35), lwd = 1.2)
  points(e$t[!o], e$family[!o], pch = 21, bg = "white", col = BLUE, cex = 0.85)
  points(e$t[o], e$family[o], pch = 16, col = BLUE, cex = 1.1)
  segments(e$t, -4, e$t, -2, col = INK, lwd = 0.8)
  legend("topleft", c("original", "echo", "all points together"), pch = c(16, 21, NA), lty = c(NA, NA, 1),
         col = c(BLUE, BLUE, INK), pt.bg = "white", bty = "n", text.col = INK)
})

# Counts in three windows.
picture("windows", 2, 2.5, function() {
  par(mfrow = c(1, 3), mar = c(4.2, 3.9, 1.8, 0.4), mgp = c(2.7, 0.5, 0), cex = 0.83)
  lambda <- 2
  p <- 0.9
  r <- 2
  x <- replicate(20000, {
    t <- echo_path(lambda, p, r, 32)
    c(sum(t > 4 & t <= 8), sum(t > 4 & t <= 16), sum(t > 4 & t <= 32))
  })
  for (i in 1:3) {
    b <- c(8, 16, 32)[i]
    plot_distribution(x[i, ], pmf_cdf(echo_window_pmf(300, 4, b, lambda, p, r)), main = paste0("window (4, ", b, "]"),
                      xlab = "number of points", theory = "exact law",
                      other = if (i > 1) function(n) ppois(n, echo_rate(lambda, p, r) * (b - 4)),
                      other_label = if (i > 1) "Poisson, same mean")
  }
})

# A galaxy, and one ring of it, unrolled.
picture("galaxy", 43, 2.75, function() {
  layout(matrix(1:2, 1), widths = c(2.8, 3.5))
  r <- 1.08
  s <- galaxy_stars(70, 0.99, r, 0.22, 0.15)
  par(mar = rep(0.2, 4))
  galaxy_picture(s, "")
  a <- seq(0, 2 * pi, length.out = 300)
  b <- 0.3
  for (d in c(b, b * r)) lines(d * cos(a), d * sin(a), col = ORANGE, lwd = 1)
  par(mar = c(3.2, 4.6, 0.8, 0.4))
  k <- s$d > b & s$d <= b * r
  plot((s$a[k] %% (2 * pi)) / pi * 180, s$d[k], pch = 16, cex = 0.8, col = BLUE, xlim = c(0, 360), ylim = c(b, b * r), xaxt = "n",
       xlab = "angle (degrees)", ylab = "")
  axis(1, seq(0, 360, 90))
  mtext("distance", 2, 3.4, las = 0, col = INK)
  box(col = ORANGE, bty = "o")
})
