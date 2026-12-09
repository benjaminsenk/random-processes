# Chapter 9.1 - Procrastinator: the functions. Parameters are in run.R.

# One path, until time t_max. `left` is the time left until the deadline. Work is
# done at rate eagerness / left, so the wait for it can be drawn exactly: at that
# moment, left has shrunk by the factor U^(1/eagerness), U uniform.
# Returns for each piece of work: when it was done, how much time was left just
# before, and just after (the deadline had been moved). Also the time left before
# the 30th piece of work, whenever that was.
procr_path <- function(eagerness, delay, t_max, left = delay) {
  n <- ceiling(2 * t_max / delay + 10 * sqrt(t_max / delay)) + 50
  shrink <- runif(n)^(1 / eagerness)
  extra <- rexp(n, 1 / delay)
  before <- after <- numeric(n)
  start <- left
  for (i in seq_len(n)) {
    before[i] <- left * shrink[i]
    left <- after[i] <- before[i] + extra[i]
  }
  done <- cumsum(c(start, head(after, -1)) - before)
  keep <- done <= t_max
  list(done = done[keep], before = before[keep], after = after[keep], start = start,
       before_30 = before[30])
}

# Time left until the deadline at time t.
procr_left <- function(path, t) {
  i <- findInterval(t, path$done)
  if (i == 0) path$start - t else path$after[i] - (t - path$done[i])
}

# Figure: one path | time left at a random moment | time left when work is done.
procr_draw <- function(eagerness = 1, delay = 1, t_max = 25, n_sim = 5000) {
  p <- procr_path(eagerness, delay, t_max)
  from <- c(0, p$done)
  left <- c(p$start, p$after)
  to <- c(p$done, t_max)
  plot(NULL, xlim = c(0, t_max), ylim = c(0, 1.2 * max(left)), main = "One procrastinator", xlab = "time t",
       ylab = "time left until the deadline")
  segments(from, left, to, left - (to - from), col = BLUE, lwd = 1.5)
  segments(p$done, p$before, p$done, p$after, col = fade(BLUE, 0.4), lty = 3)
  points(p$done, p$before, pch = 16, col = ORANGE)
  key("topleft", "does some work, and moves the deadline", ORANGE, pch = 16)

  long <- max(t_max, 25 * delay)
  paths <- replicate(n_sim, procr_path(eagerness, delay, long), simplify = FALSE)
  plot_density(vapply(paths, procr_left, numeric(1), t = long),
               function(x) dgamma(x, eagerness + 1, 1 / delay), main = "Time left at a random moment",
               xlab = "time left", theory = "Gamma(eagerness + 1)", trim = c(0, 0.995))
  plot_density(vapply(paths, `[[`, numeric(1), "before_30"),
               function(x) dgamma(x, eagerness, 1 / delay), main = "Time left when work number 30 is done",
               xlab = "time left", theory = "Gamma(eagerness)", trim = c(0, 0.995))
}
