# Draws the pictures of the atlas, using the simulations of the chapters.
# From the repository root:  Rscript paper/atlas/figures.R

source("R/common.R")
for (f in list.files(c("8-new-processes", "9-bizarre-processes"), "^simulate\\.R$",
                     recursive = TRUE, full.names = TRUE)) source(f)

# Every picture has its own seed, so one can be changed without the others.
picture <- function(name, seed, height, draw, width = 6.3) {
  cairo_pdf(file.path("paper/atlas/figures", paste0(name, ".pdf")), width, height, pointsize = 9.5,
            family = "TeX Gyre Pagella")
  on.exit(dev.off())
  set.seed(seed)
  par(mar = c(3.2, 3.4, 0.6, 0.6), bty = "n", las = 1, tcl = -0.25, mgp = c(2.1, 0.5, 0), fg = "#b0b0b0",
      col.axis = "#555555", col.lab = INK, col.main = INK, font.main = 1, cex.main = 1, xpd = FALSE)
  draw()
}
bare <- function(xlim, ylim, ...) plot(NULL, xlim = xlim, ylim = ylim, axes = FALSE, xlab = "", ylab = "", ...)

picture("habit", 4, 4.6, function() {
  h <- c(0, 0.5, 0.8, 0.95)
  par(mar = c(3.2, 4.6, 0.4, 0.6))
  plot(NULL, xlim = c(0, 60), ylim = c(0.4, 4.6), yaxt = "n", xlab = "time", ylab = "")
  for (i in 1:4) {
    y <- 5 - i
    t <- habit_path(1, h[i], 60)
    segments(0, y - 0.3, 60, y - 0.3, col = "#d8d8d8")
    segments(t, y - 0.3, t, y + 0.3, col = BLUE, lwd = 1.4)
    mtext(bquote(h == .(h[i])), 2, 0.6, at = y, las = 1, col = INK)
  }
})

picture("echo", 11, 5.2, function() {
  e <- echo_points(2, 0.85, 2, 24)
  n <- max(e$family)
  par(mar = c(3.2, 0.6, 0.4, 0.6))
  plot(NULL, log = "x", xlim = range(e$t), ylim = c(-4, n + 1), yaxt = "n", xlab = "time (logarithmic scale)", ylab = "")
  o <- e$generation == 0
  last <- c(which(o)[-1] - 1, length(e$t))
  segments(e$t[o], e$family[o], e$t[last], e$family[o], col = fade(BLUE, 0.35), lwd = 1.2)
  points(e$t[!o], e$family[!o], pch = 21, bg = "white", col = BLUE, cex = 0.85)
  points(e$t[o], e$family[o], pch = 16, col = BLUE, cex = 1.1)
  segments(e$t, -4, e$t, -2, col = INK, lwd = 0.8)
  legend("topleft", c("original", "echo", "all points together"), pch = c(16, 21, NA), lty = c(NA, NA, 1), col = c(BLUE, BLUE, INK),
         pt.bg = "white", bty = "n", text.col = INK)
})

picture("procrastinator", 3, 4.7, function() {
  p <- procr_path(1, 1, 40)
  from <- c(0, p$done)
  left <- c(p$start, p$after)
  to <- c(p$done, 40)
  plot(NULL, xlim = c(0, 40), ylim = c(0, max(left)), xlab = "time", ylab = "time left until the deadline")
  segments(from, left, to, left - (to - from), col = BLUE, lwd = 1.6)
  segments(p$done, p$before, p$done, p$after, col = fade(BLUE, 0.5), lty = 3)
  points(p$done, p$before, pch = 16, col = ORANGE, cex = 0.9)
})

picture("yule", 8, 5, function() {
  b <- sort(rexp(60))
  plot(NULL, xlim = c(0, 2), ylim = c(1, 3000), log = "y", xlab = "time", ylab = "population (logarithmic scale)")
  for (i in seq_along(b)) {
    t <- cumsum(rexp(5000, b[i] * seq_len(5000)))
    t <- t[t <= 2]
    lines(c(0, t, 2), c(1, 1 + seq_along(t), 1 + length(t)), type = "s", col = blues(60)[i], lwd = 1.4)
  }
  legend("topleft", c("low birth rate", "high birth rate"), col = blues(60)[c(6, 60)], lwd = 2, bty = "n", text.col = INK)
})

picture("evolving", 1, 5.4, function() {
  # Look for a family that is nearly extinct at some time, but is then rescued.
  grow <- function() {
    m <- 0.9
    out <- list()
    for (g in 1:60) {
      kids <- rpois(length(m), m)
      out[[g]] <- list(m = m, kids = kids)
      m <- rep(m, kids) * exp(0.12 * rnorm(sum(kids)))
      if (length(m) == 0) return(NULL)
      if (length(m) > 70) return(c(out, list(list(m = m, kids = NULL))))
    }
    NULL
  }
  repeat {
    tree <- grow()
    if (!is.null(tree) && length(tree) >= 22 && length(tree) <= 34) break
  }
  shade <- function(m) {
    k <- colorRampPalette(c("#c2410c", ORANGE, "#d9d9d9", BLUE, "#0d2f5c"))(101)
    k[round(pmin(pmax((log(m) / log(1.6) + 1) / 2, 0), 1) * 100) + 1]
  }
  par(mar = c(0.4, 3.4, 0.4, 0.6))
  d <- length(tree)
  plot(NULL, xlim = c(0, 1), ylim = c(d, 1), xaxt = "n", xlab = "", ylab = "generation")
  place <- function(n) 0.5 + (seq_len(n) - (n + 1) / 2) * min(0.06, 1 / n)
  for (g in seq_len(d)) {
    x <- place(length(tree[[g]]$m))
    if (g < d) segments(rep(x, tree[[g]]$kids), g, place(length(tree[[g + 1]]$m)), g + 1, col = "#c8c8c8")
  }
  for (g in seq_len(d)) points(place(length(tree[[g]]$m)), rep(g, length(tree[[g]]$m)), pch = 16, cex = 0.75, col = shade(tree[[g]]$m))
  legend("topright", c("0.7", "1", "1.4"), title = "fitness", pch = 16, col = shade(c(0.7, 1, 1.4)), bty = "n", text.col = INK)
})

picture("adrenaline", 6, 4.9, function() {
  par(mfrow = c(2, 3), mar = c(0.8, 0.8, 0.8, 0.8))
  for (i in 1:6) {
    x <- c(0, cumsum(adren_steps(1, 600, 1.2)$step[, 1]))
    bare(c(0, 600), range(x))
    abline(h = 0, col = "#d8d8d8")
    lines(0:600, x, col = BLUE, lwd = 1.2)
  }
})

picture("time-traveller", 12, 4.6, function() {
  h <- travel_history(800, 0.04)
  d <- h$days
  ok <- !is.na(d[, 1])
  r <- h$real
  plot(NULL, xlim = c(0, max(d[ok, 1]) + 1), ylim = range(d[ok, 2:3]), xlab = "date", ylab = "position")
  segments(d[ok, 1], d[ok, 2], d[ok, 1] + 1, d[ok, 3], col = fade(GREY, 0.45), lwd = 1.2)
  segments(d[r, 1], d[r, 2], d[r, 1] + 1, d[r, 3], col = BLUE, lwd = 2.6)
  legend("topleft", c("what really happened", "undone by time travel"), col = c(BLUE, GREY), lwd = c(2.6, 1.2), bty = "n", text.col = INK)
})

picture("snake", 5, 5.4, function() {
  head <- snake_head(200000, 1 / 3)
  size <- snake_lengths(head)
  peak <- which(size[-length(size)] >= 24 & size[-1] < size[-length(size)] + 1)   # about to bite itself
  peak <- peak[sample.int(length(peak), 12)]
  par(mfrow = c(3, 4), mar = rep(0.8, 4))
  for (i in peak) {
    b <- head[(i - size[i] + 1):i, ]
    m <- nrow(b)
    mid <- c(mean(range(b[, 1])), mean(range(b[, 2])))
    half <- max(diff(range(b[, 1])), diff(range(b[, 2]))) / 2 + 0.8
    bare(mid[1] + c(-half, half), mid[2] + c(-half, half), asp = 1)
    segments(b[-m, 1], b[-m, 2], b[-1, 1], b[-1, 2], col = blues(m - 1), lwd = 4)
    points(b[m, 1], b[m, 2], pch = 16, cex = 1.5, col = ORANGE)
  }
})

picture("ant", 21, 5.2, function() {
  par(mfrow = c(2, 2), mar = c(0.4, 0.4, 1.8, 0.4))
  for (e in c(0, 0.0005, 0.005, 0.5)) {
    a <- ant_run(12500, e)
    ant_picture(a, if (e == 0) "sober" else bquote(epsilon == .(format(e, scientific = FALSE))))
  }
})

galaxy_panel <- function(seed, ..., shake) {
  set.seed(seed)
  par(mar = rep(0.3, 4))
  galaxy_picture(galaxy_stars(...), "", shake = shake)
}
picture("galaxy", 30, 5.35, function() {
  layout(matrix(c(1, 1, 1, 2, 3, 4), 3), widths = c(3, 1))
  galaxy_panel(43, 25, 0.997, 1.02, 0.055, 0.2, shake = 0.02)
  galaxy_panel(46, 20, 0.998, 1.015, 0.03, 0.25, shake = 0.04)
  galaxy_panel(41, 14, 0.998, 1.012, -0.035, 0.2, shake = 0.03)
  galaxy_panel(30, 60, 0.97, 1.06, 0, 0.12, shake = 0.01)
}, width = 7.1)

picture("coral", 3, 5, function() {
  n <- 12000
  p <- coral_points(n, 0.95)
  par(mar = rep(0.2, 4), xaxs = "i", yaxs = "i")
  bare(c(0, 1), c(0, 1), asp = 1)
  segments(p$x, p$y, p$x + p$dx, p$y + p$dy, col = blues(n), lwd = 1.4)
  rect(0, 0, 1, 1, border = "#c8c8c8")
}, width = 5)

picture("daydream", 9, 5.1, function() {
  par(mfrow = c(2, 2), mar = c(0.3, 0.3, 1.7, 0.3))
  H <- dream_canvas(120, 0, 0.06)
  done <- 0
  for (n in c(0, 10, 100, 2000)) {
    while (done < n) {
      H <- dream_sweep(H, 0.06)
      done <- done + 1
    }
    dream_picture(H, if (n == 0) "at the start" else paste("after", n, "sweeps"))
  }
}, width = 4.9)
