# Chapter 8.19 - Noon gun: the functions. Parameters are in run.R.

# n people with clocks. Every day, everybody sets the clock by the clock of one other
# person, chosen at random, and makes a normal error with standard deviation `error`.
# If knows = TRUE, person 1 always has the right time.
# Returns the errors of all clocks (in minutes), one row for each day.
town_clocks <- function(n, error, days, knows = FALSE) {
  X <- matrix(0, days + 1, n)
  me <- seq_len(n)
  for (d in seq_len(days)) {
    other <- sample.int(n - 1, n, replace = TRUE)
    other <- other + (other >= me)
    X[d + 1, ] <- X[d, other] + error * rnorm(n)
    if (knows) X[d + 1, 1] <- 0
  }
  X
}

# Standard deviations after d days: the error of one clock, and the difference of two.
town_error <- function(d, n, error, knows = FALSE) {
  if (knows) error * sqrt((n - 1) * (1 - (1 - 1 / (n - 1))^d)) else error * sqrt(d)
}
town_difference <- function(d, n, error) {
  meet <- (n - 2) / (n - 1)^2
  error * sqrt(2 * (1 - (1 - meet)^d) / meet)
}

# Figure: nobody knows | one person knows | how wrong, how different?
town_draw <- function(n = 20, error = 1, days = 1000, n_sim = 300) {
  a <- town_clocks(n, error, days)
  b <- town_clocks(n, error, days, TRUE)
  r <- max(abs(a), abs(b), 2 * error * sqrt(days)) * 1.1
  for (j in 1:2) {
    plot(NULL, xlim = c(0, days), ylim = c(-r, r), main = c("Nobody knows the time", "One person knows it")[j],
         xlab = "day", ylab = "error of the clocks (minutes)")
    matlines(0:days, list(a, b)[[j]], lty = 1, lwd = 0.7, col = fade(BLUE, 0.3))
    abline(h = 0, col = ORANGE, lwd = 2)
    key("topleft", c("clocks of the town", "the right time"), c(BLUE, ORANGE), lwd = c(1, 2))
  }
  at <- unique(round(exp(seq(log(1), log(days), length.out = 12))))
  s <- replicate(n_sim, {
    X <- town_clocks(n, error, days)[at + 1, 2:3]
    c(X[, 1], X[, 1] - X[, 2], town_clocks(n, error, days, TRUE)[at + 1, 2])
  })
  sim <- matrix(sqrt(rowMeans(s^2)), length(at))
  fine <- exp(seq(0, log(days), length.out = 100))
  plot(NULL, xlim = c(1, days), ylim = c(0.7 * error, 6 * error * sqrt(days)), log = "xy", main = "How wrong, how different?",
       xlab = "day (log scale)", ylab = "minutes (log scale)")
  cols <- c(ORANGE, BLUE, AQUA)
  matpoints(at, sim, pch = 15, col = cols)
  matlines(fine, cbind(town_error(fine, n, error), town_difference(fine, n, error), town_error(fine, n, error, TRUE)),
           lty = 1, lwd = 2, col = cols)
  key("topleft", c("error, nobody knows", "difference of two clocks", "error, one person knows"), cols, lwd = 2)
}
