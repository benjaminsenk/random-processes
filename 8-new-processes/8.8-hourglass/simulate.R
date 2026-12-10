# Chapter 8.8 - Hourglass: the functions. Parameters are in run.R.

# The hourglass is turned at the points of a Poisson process. Returns the times of
# the turns (starting with 0) and the share of the sand on top just after each.
# `full` = the time that all the sand needs to run through.
hourglass_run <- function(rate, full, t_max, start = 1) {
  n <- rpois(1, rate * t_max)
  t <- c(0, sort(runif(n, 0, t_max)))
  x <- numeric(n + 1)
  x[1] <- start
  for (i in seq_len(n)) x[i + 1] <- 1 - max(0, x[i] - (t[i + 1] - t[i]) / full)
  list(t = t, x = x)
}
# Share of the sand on top at the times `at`.
hourglass_at <- function(run, at, full) {
  i <- findInterval(at, run$t)
  pmax(0, run$x[i] - (at - run$t[i]) / full)
}

# In the long run: the top is empty with this probability; otherwise it is uniform.
hourglass_empty <- function(rate, full) 1 / (1 + rate * full)

# Figure: one path | how much sand is on top? | how often is the top empty?
hourglass_draw <- function(rate = 1, full = 2, t_max = 30, n_sim = 5000) {
  run <- hourglass_run(rate, full, t_max)
  tt <- sort(c(seq(0, t_max, length.out = 2000), run$t - 1e-9))
  tt <- tt[tt >= 0]
  plot(tt, hourglass_at(run, tt, full), type = "l", col = BLUE, lwd = 1.6, ylim = c(0, 1.15),
       main = "Sand on top", xlab = "time t", ylab = "share of the sand")
  points(run$t[-1], rep(1.08, length(run$t) - 1), pch = 25, cex = 0.7, col = INK, bg = INK)
  key("top", "turned", INK, pch = 25, horiz = TRUE)

  x <- replicate(n_sim, hourglass_at(hourglass_run(rate, full, 30 * max(full, 1 / rate)), 30 * max(full, 1 / rate), full))
  m <- hourglass_empty(rate, full)
  b <- seq(0, 1, 0.05)
  h <- tabulate(findInterval(x[x > 0], b, all.inside = TRUE), 20) / n_sim / 0.05
  top <- 1.4 * max(h, m)
  plot(NULL, xlim = c(-0.1, 1), ylim = c(0, top), main = "Long run", xlab = "share of the sand on top",
       ylab = "density  (bar at 0: probability)")
  rect(head(b, -1) + 0.004, 0, tail(b, -1) - 0.004, h, col = fade(BLUE, 0.6), border = NA)
  rect(-0.07, 0, -0.02, mean(x == 0), col = BLUE, border = NA)
  segments(0, 1 - m, 1, 1 - m, col = ORANGE, lwd = 2.5)
  points(-0.045, m, pch = 16, col = ORANGE, cex = 1.3)
  key("topright", c("simulated", "theory"), c(fade(BLUE, 0.6), ORANGE), pch = c(15, 16), pt.cex = 1.3)

  r <- c(0.1, 0.25, 0.5, 1, 1.5, 2, 3, 4, 5)
  sim <- vapply(r, function(v) {
    end <- 2000 * max(1, 1 / v)
    mean(hourglass_at(hourglass_run(v, 1, end), seq(0, end, length.out = 20000), 1) == 0)
  }, 1)
  fine <- seq(0.05, 5, 0.05)
  plot_compare(r, sim, hourglass_empty(fine, 1), x_theory = fine, main = "How often is the top empty?",
               xlab = "turns per running time", ylab = "share of the time", ylim = c(0, 1), where = "topright")
}
