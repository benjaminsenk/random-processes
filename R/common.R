# Shared helpers used by every chapter. Base R only.
#
# A counting-process path is stored as the sorted vector of its jump times, so
# the value at time t is simply "how many jumps happened up to t".

# Colour convention in all figures: blue = simulated, orange = theory.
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

# Staircase plot of several paths, with the expected value on top.
plot_paths <- function(paths, t_max, mean_fun, start = 0, log = "",
                       main = "Sample paths", ylab = "count") {
  ends <- counts_at(paths, t_max, start)
  plot(NULL, xlim = c(0, t_max), log = log, xlab = "time t", ylab = ylab,
       ylim = c(start, max(ends, mean_fun(t_max), start + 1)), main = main)
  for (p in paths) {
    p <- p[p <= t_max]
    n <- length(p)
    lines(c(0, p, t_max), start + c(0, seq_len(n), n), type = "s",
          col = fade(BLUE, 0.45), lwd = 1.3)
  }
  tt <- seq(0, t_max, length.out = 200)
  lines(tt, mean_fun(tt), col = ORANGE, lwd = 2.5)
  key("topleft", c("simulated path", "expected value"), c(BLUE, ORANGE),
      lwd = c(1.3, 2.5))
}

# Bars: simulated frequencies of the integer sample x. Dots: theory, from the
# distribution function cdf. Wide distributions are grouped into bins.
# `other` optionally adds a second cdf (grey dots) to compare against.
plot_distribution <- function(x, cdf, main, xlab, theory = "theory",
                              other = NULL, other_label = NULL) {
  lo <- min(x)
  hi <- max(quantile(x, 0.99), lo + 1)
  width  <- max(1, ceiling((hi - lo + 1) / 30))
  breaks <- seq(lo - 1, by = width, length.out = ceiling((hi - lo + 1) / width) + 1)
  mid    <- (head(breaks, -1) + tail(breaks, -1) + 1) / 2
  freq   <- diff(ecdf(x)(breaks))
  theo   <- diff(cdf(breaks))
  oth    <- if (is.null(other)) NULL else diff(other(breaks))
  plot(NULL, xlim = range(breaks) + 0.5, ylim = c(0, 1.3 * max(freq, theo, oth)),
       main = main, xlab = xlab,
       ylab = if (width == 1) "probability" else paste("probability per", width, "values"))
  rect(mid - 0.42 * width, 0, mid + 0.42 * width, freq, col = fade(BLUE, 0.6), border = NA)
  if (!is.null(oth)) lines(mid, oth, type = "o", pch = 16, cex = 0.8, col = GREY)
  points(mid, theo, pch = 16, col = ORANGE, cex = 1.1)
  key("topright", c("simulated", theory, other_label),
      c(fade(BLUE, 0.6), ORANGE, if (!is.null(oth)) GREY),
      pch = c(15, 16, if (!is.null(oth)) 16), pt.cex = 1.3)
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
