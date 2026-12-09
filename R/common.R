# Shared helpers used by every chapter. Base R only.
#
# A counting-process path is stored as the sorted vector of its jump times, so
# the value at time t is simply "how many jumps happened up to t".

# Colour convention: blue = simulated, orange = theory (unless a legend says otherwise).
BLUE   <- "#257de0"
ORANGE <- "#f47230"
AQUA   <- "#00b894"
GREY   <- "#9c9c9c"
INK    <- "#191919"

fade <- function(col, alpha) adjustcolor(col, alpha.f = alpha)

# Value of the process at each time in t.
count_at <- function(jumps, t, start = 0) start + findInterval(t, jumps)

# Same, for a list of paths at one time: one number per path.
counts_at <- function(paths, t, start = 0) {
  vapply(paths, count_at, numeric(1), t = t, start = start)
}

three_panels <- function() {
  par(mfrow = c(1, 3), mar = c(4, 4, 3, 1), bty = "n", las = 1, tcl = -0.25,
      mgp = c(2.7, 0.6, 0), col.axis = "#666666", fg = "#c8c8c8",
      col.lab = INK, col.main = INK, font.main = 1, cex.main = 1.15)
}

key <- function(pos, labels, cols, ...) {
  legend(pos, labels, col = cols, bty = "n", text.col = INK, cex = 0.95, ...)
}

# Staircase plot of several paths, with the expected value on top (if it is known).
plot_paths <- function(paths, t_max, mean_fun, start = 0, log = "",
                       main = "Sample paths", ylab = "count", expected = TRUE) {
  ends <- counts_at(paths, t_max, start)
  plot(NULL, xlim = c(0, t_max), log = log, xlab = "time t", ylab = ylab,
       ylim = c(start, max(ends, if (expected) mean_fun(t_max), start + 1)), main = main)
  for (p in paths) {
    p <- p[p <= t_max]
    n <- length(p)
    lines(c(0, p, t_max), start + c(0, seq_len(n), n), type = "s",
          col = fade(BLUE, 0.45), lwd = 1.3)
  }
  tt <- seq(0, t_max, length.out = 200)
  if (!expected) return(key("topleft", "simulated path", BLUE, lwd = 1.3))
  lines(tt, mean_fun(tt), col = ORANGE, lwd = 2.5)
  key("topleft", c("simulated path", "expected value"), c(BLUE, ORANGE),
      lwd = c(1.3, 2.5))
}

# Bars: simulated frequencies of the integer sample x. Dots: theory, from the
# distribution function cdf (or NULL, if there is none). Wide distributions are
# grouped into bins. `other` adds a second cdf (grey) to compare against.
# `step` is the distance between possible values (2 if x is always even, say).
plot_distribution <- function(x, cdf, main, xlab, theory = "theory",
                              other = NULL, other_label = NULL, step = 1) {
  lo <- min(x)
  hi <- max(quantile(x, 0.99), lo + step)
  n_values <- floor((hi - lo) / step) + 1
  width  <- step * max(1, ceiling(n_values / 30))
  breaks <- seq(lo - step, by = width, length.out = ceiling(n_values * step / width) + 1)
  mid    <- (head(breaks, -1) + tail(breaks, -1) + step) / 2
  freq   <- diff(ecdf(x)(breaks))
  theo   <- if (is.null(cdf)) NULL else diff(cdf(breaks))
  oth    <- if (is.null(other)) NULL else diff(other(breaks))
  plot(NULL, xlim = range(breaks) + step / 2, ylim = c(0, 1.3 * max(freq, theo, oth)),
       main = main, xlab = xlab,
       ylab = if (width == step) "probability" else paste("probability per", width / step, "values"))
  rect(mid - 0.42 * width, 0, mid + 0.42 * width, freq, col = fade(BLUE, 0.6), border = NA)
  if (!is.null(oth)) lines(mid, oth, type = "o", pch = 16, cex = 0.8, col = GREY)
  if (!is.null(theo)) points(mid, theo, pch = 16, col = ORANGE, cex = 1.1)
  key("topright", c("simulated", if (!is.null(theo)) theory, other_label),
      c(fade(BLUE, 0.6), if (!is.null(theo)) ORANGE, if (!is.null(oth)) GREY),
      pch = c(15, if (!is.null(theo)) 16, if (!is.null(oth)) 16), pt.cex = 1.3)
}

# Histogram of a continuous sample x, with the theoretical density pdf on top.
# The most extreme values (outside the `trim` quantiles) are not shown.
plot_density <- function(x, pdf = NULL, main, xlab, theory = "theory",
                         trim = c(0.002, 0.995), ylab = "density") {
  r <- quantile(x, trim, names = FALSE)
  b <- seq(r[1], r[2], length.out = 36)
  w <- b[2] - b[1]
  dens <- tabulate(findInterval(x[x >= r[1] & x <= r[2]], b, all.inside = TRUE), 35) /
    (length(x) * w)
  xx <- seq(r[1] + w / 50, r[2], length.out = 300)
  yy <- if (is.null(pdf)) NULL else pdf(xx)
  plot(NULL, xlim = r, ylim = c(0, 1.3 * max(dens)), main = main, xlab = xlab, ylab = ylab)
  rect(head(b, -1) + 0.06 * w, 0, tail(b, -1) - 0.06 * w, dens,
       col = fade(BLUE, 0.6), border = NA)
  if (!is.null(yy)) lines(xx, yy, col = ORANGE, lwd = 2.5)
  key("topright", c("simulated", if (!is.null(pdf)) theory),
      c(fade(BLUE, 0.6), if (!is.null(pdf)) ORANGE),
      pch = c(15, if (!is.null(pdf)) NA), lwd = c(NA, if (!is.null(pdf)) 2.5), pt.cex = 1.3)
}

# A quantity estimated from simulations (blue squares) against theory (orange).
# The theory can be given on its own, finer grid x_theory.
plot_compare <- function(x, sim, theory, main, xlab, ylab, x_theory = x, ylim = NULL,
                         labels = c("simulated", "theory"), where = "topleft", ...) {
  if (is.null(ylim)) {
    r <- range(sim, theory, finite = TRUE)
    ylim <- r + c(0, 0.3 * diff(r))
  }
  plot(x, sim, pch = 15, cex = 1.1, col = fade(BLUE, 0.7), ylim = ylim, main = main,
       xlab = xlab, ylab = ylab, ...)
  lines(x_theory, theory, col = ORANGE, lwd = 2)
  key(where, labels, c(fade(BLUE, 0.7), ORANGE), pch = c(15, NA), lwd = c(NA, 2))
}

# Continuous paths: t is the time grid, X has one column per path. Optional mean
# and standard deviation (vectors over t) are drawn in orange.
plot_curves <- function(t, X, mean = NULL, sd = NULL, main = "Sample paths",
                        ylab = expression(X[t]), xlab = "time t", log = "") {
  r <- range(X, mean, if (!is.null(sd)) c(mean - 2 * sd, mean + 2 * sd))
  room <- if (log == "y") c(1, (r[2] / r[1])^0.2) * r else r + c(0, 0.2 * diff(r))
  plot(NULL, xlim = range(t), ylim = room, log = log, main = main,
       xlab = xlab, ylab = ylab)
  matlines(t, X, lty = 1, lwd = 1.2, col = fade(BLUE, 0.5))
  if (!is.null(sd)) matlines(t, cbind(mean - 2 * sd, mean + 2 * sd), lty = 2, col = ORANGE, lwd = 1.5)
  if (!is.null(mean)) lines(t, mean, col = ORANGE, lwd = 2.5)
  key("topleft", c("simulated path", if (!is.null(mean)) "expected value",
                   if (!is.null(sd)) "2 standard deviations away"),
      c(BLUE, if (!is.null(mean)) ORANGE, if (!is.null(sd)) ORANGE),
      lwd = c(1.2, if (!is.null(mean)) 2.5, if (!is.null(sd)) 1.5),
      lty = c(1, if (!is.null(mean)) 1, if (!is.null(sd)) 2))
}

# A step path is list(t = jump times starting with 0, x = value from then on).
step_at <- function(path, t) path$x[findInterval(t, path$t)]
steps_at <- function(paths, t) vapply(paths, step_at, numeric(1), t = t)

plot_steps <- function(paths, t_max, mean_fun = NULL, main = "Sample paths", ylab) {
  tt <- seq(0, t_max, length.out = 200)
  mm <- if (is.null(mean_fun)) NULL else mean_fun(tt)
  r <- range(unlist(lapply(paths, function(p) p$x[p$t <= t_max])), mm)
  plot(NULL, xlim = c(0, t_max), ylim = r + c(0, 0.2 * max(diff(r), 1)), main = main,
       xlab = "time t", ylab = ylab)
  for (p in paths) {
    lines(c(p$t[p$t <= t_max], t_max), c(p$x[p$t <= t_max], step_at(p, t_max)), type = "s",
          col = fade(BLUE, 0.45), lwd = 1.3)
  }
  if (!is.null(mm)) lines(tt, mm, col = ORANGE, lwd = 2.5)
  key("topleft", c("simulated path", if (!is.null(mm)) "expected value"),
      c(BLUE, if (!is.null(mm)) ORANGE), lwd = c(1.3, if (!is.null(mm)) 2.5))
}

# Distribution function of a variable on 0, 1, 2, ... with the given probabilities.
pmf_cdf <- function(pmf) {
  cum <- c(0, cumsum(pmf))
  function(n) cum[pmin(pmax(floor(n) + 2, 1), length(cum))]
}

# --- Pictures in the plane and in space ---------------------------------------

# From light to dark blue, for things ordered in time or by height.
blues <- function(n) colorRampPalette(c("#cfe0f7", BLUE, "#0d2f5c"))(n)

empty_map <- function(xlim, ylim, main) {
  plot(NULL, xlim = xlim, ylim = ylim, asp = 1, axes = FALSE, xlab = "", ylab = "", main = main)
}

# An empty 3D box. Returns a function that projects (x, y, z) to the screen.
empty_box <- function(xlim, ylim, zlim, main) {
  old <- par(mar = c(1, 1, 3, 1))
  on.exit(par(old))
  view <- persp(xlim, ylim, matrix(zlim[1], 2, 2), zlim = zlim, theta = 35, phi = 22,
                border = NA, col = NA, box = TRUE, axes = FALSE, main = main, xlab = "",
                ylab = "", zlab = "", d = 3)
  function(x, y, z) trans3d(x, y, z, view)
}

# Distances between all points of the unit square, glued at opposite sides (so
# that there is no edge to worry about). Diagonal: Inf.
torus_distances <- function(x, y) {
  wrap <- function(d) pmin(abs(d), 1 - abs(d))
  D <- sqrt(wrap(outer(x, x, "-"))^2 + wrap(outer(y, y, "-"))^2)
  diag(D) <- Inf
  D
}
nearest_distances <- function(p) {
  if (length(p$x) < 2) return(numeric(0))
  apply(torus_distances(p$x, p$y), 1, min)
}

# In RStudio: draw on screen. From the terminal (Rscript): save as a PNG.
show_figure <- function(file, draw) {
  if (!interactive()) {
    png(file, width = 11.5, height = 4, units = "in", res = 150)
    on.exit(dev.off())
  }
  three_panels()
  draw()
  invisible()
}
