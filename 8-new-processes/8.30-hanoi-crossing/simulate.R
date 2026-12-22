# Chapter 8.30 - Crossing a street in Hanoi: the functions. Parameters are in run.R.

# Motorbikes pass you in each of the lanes at the points of a Poisson process with
# the given rate. You need the time `step` for one lane.
street <- function(lanes, rate, t_max) {
  lapply(seq_len(lanes), function(j) sort(runif(rpois(1, rate * t_max), 0, t_max)))
}
# First time from which no bike comes for the time `step`, after time `from`.
first_gap <- function(bikes, step, from = 0) {
  b <- c(from, bikes[bikes > from], Inf)
  b[which(diff(b) >= step)[1]]
}
# The tourist waits until the whole way is free: lane j is needed only from
# (j - 1) * step to j * step after the start. So shift lane j back by (j - 1) * step.
start_tourist <- function(s, step) {
  first_gap(sort(unlist(lapply(seq_along(s), function(j) { b <- s[[j]] - (j - 1) * step; b[b > 0] }))), step)
}
# The patient one crosses lane by lane, and waits on the lines between. Returns the
# times at which each lane is entered.
start_lanes <- function(s, step) {
  t <- 0
  out <- numeric(length(s))
  for (j in seq_along(s)) {
    out[j] <- first_gap(s[[j]], step, t)
    t <- out[j] + step
  }
  out
}

# Mean waiting time for a gap of length `step` in a Poisson process.
gap_wait <- function(rate, step) (exp(rate * step) - 1) / rate - step
# Mean time to cross: the tourist, and lane by lane.
time_tourist <- function(lanes, rate, step) gap_wait(lanes * rate, step) + lanes * step
time_lanes <- function(lanes, rate, step) lanes * (exp(rate * step) - 1) / rate

# Figure: one crossing | more lanes | more traffic
hanoi_draw <- function(lanes = 6, rate = 0.6, step = 1, n_sim = 1000) {
  t_max <- min(40 * time_tourist(lanes, rate, step), 3000 * step)   # nobody waits longer in the picture
  s <- street(lanes, rate, t_max)
  a <- start_tourist(s, step)
  if (a > t_max - lanes * step) a <- Inf
  b <- start_lanes(s, step)
  end <- min(max(a, b[lanes]) + (lanes + 1) * step, 60 * step)
  plot(NULL, xlim = c(0, end), ylim = c(0, 1.25 * lanes), main = "Three ways to cross", xlab = "time (seconds)", ylab = "lane")
  abline(h = 0:lanes, col = "#dddddd")
  for (j in seq_len(lanes)) { x <- s[[j]][s[[j]] < end]; if (length(x)) segments(x, j - 0.9, x, j - 0.1, col = GREY, lwd = 2) }
  if (is.finite(a)) lines(c(0, a, a + lanes * step), c(0, 0, lanes), col = ORANGE, lwd = 3) else abline(h = 0, col = ORANGE, lwd = 3)
  lines(as.vector(rbind(b, b + step)), as.vector(rbind(seq_len(lanes) - 1, seq_len(lanes))), col = BLUE, lwd = 3)
  lines(c(0, lanes * step), c(0, lanes), col = AQUA, lwd = 3)
  key("topleft", c("waits for a free street", "lane by lane", "just walks"), c(ORANGE, BLUE, AQUA), lwd = 3)

  sim <- function(m, r, f) mean(replicate(n_sim, { x <- street(m, r, 60 * f(m, r, step) + 50); if (identical(f, time_tourist)) start_tourist(x, step) + m * step else start_lanes(x, step)[m] + step }))
  m <- c(1, 2, 4, 6, 8)
  fine <- seq(1, 12, 0.1)
  plot(NULL, xlim = c(1, 12), ylim = c(1, 1e4), log = "y", yaxt = "n", main = "More lanes", xlab = "lanes", ylab = "mean time to cross (seconds)")
  axis(2, at = 10^(0:4), labels = c("1", "10", "100", "1000", "10000"), las = 1)
  lines(fine, time_tourist(fine, rate, step), col = ORANGE, lwd = 2)
  lines(fine, time_lanes(fine, rate, step), col = BLUE, lwd = 2)
  lines(fine, fine * step, col = AQUA, lwd = 2)
  m <- m[time_tourist(m, rate, step) < 200]
  points(m, vapply(m, sim, 1, r = rate, f = time_tourist), pch = 15, col = ORANGE)
  points(m, vapply(m, sim, 1, r = rate, f = time_lanes), pch = 15, col = BLUE)
  key("topleft", c("waits for a free street", "lane by lane", "just walks"), c(ORANGE, BLUE, AQUA), lwd = 2)

  fine <- seq(0.02, 2, 0.02)
  plot(NULL, xlim = c(0, 2), ylim = c(1, 1e5), log = "y", yaxt = "n", main = "More traffic", xlab = "bikes per second in each lane", ylab = "mean time to cross (seconds)")
  axis(2, at = 10^(0:4), labels = c("1", "10", "100", "1000", "10000"), las = 1)
  lines(fine, time_tourist(lanes, fine, step), col = ORANGE, lwd = 2)
  lines(fine, time_lanes(lanes, fine, step), col = BLUE, lwd = 2)
  abline(h = lanes * step, col = AQUA, lwd = 2)
  abline(h = c(60, 3600), lty = 3, col = GREY)
  text(0, c(60, 3600), c("a minute", "an hour"), adj = c(0, -0.4), col = "#666666", cex = 0.9)
}
