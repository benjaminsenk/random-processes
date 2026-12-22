# Chapter 8.29 - Time loop: the functions. Parameters are in run.R.

# A day has n dangers, one after the other. A danger that you do not know kills you
# with probability q. Then the same day starts again, but now you know this danger, and
# it cannot kill you. In each night you forget each thing with probability forget.
# Returns how far you came on each day, and how many dangers you knew that morning.
time_loop <- function(n, q, forget = 0, max_days = 1e4) {
  known <- logical(n)
  far <- knew <- numeric(max_days)
  for (d in seq_len(max_days)) {
    knew[d] <- sum(known)
    dead <- which(!known & runif(n) < q)
    if (!length(dead)) {
      far[d] <- n
      return(list(far = far[1:d], knew = knew[1:d], free = TRUE, days = d))
    }
    far[d] <- dead[1] - 1
    known[dead[1]] <- TRUE
    known <- known & runif(n) >= forget
  }
  list(far = far, knew = knew, free = FALSE, days = Inf)
}

# Mean number of days, if you forget nothing.
loop_days <- function(n, q) {
  vapply(n, function(n) if (n == 0) 1 else 1 + sum(rev(cumprod(1 - (1 - q)^(n:1)))), numeric(1))
}
# If you forget: the probability to get free is below this on every day.
loop_bound <- function(n, q, forget) (1 - q)^n * exp(q / (1 - q) * (1 - forget) / forget)

# Figure: every day | how many days? | how much do you know?
loop_draw <- function(n = 25, q = 0.5, forget = 0.05, n_sim = 300) {
  s <- time_loop(n, q, forget, 2000)
  m <- min(80, length(s$far))
  d <- seq_len(m)
  plot(NULL, xlim = c(0, n), ylim = c(m + 1, -0.12 * m), main = "How far do you come?", xlab = "danger", ylab = "day")
  rect(0, d - 0.4, s$far[d], d + 0.4, col = fade(BLUE, 0.6), border = NA)
  dead <- d[s$far[d] < n]
  points(s$far[dead] + 0.4, dead, pch = 4, cex = 0.6, col = ORANGE, lwd = 1.5)
  key("topleft", "the day starts again", ORANGE, pch = 4)

  at <- c(2, 5, 10, 15, 20, 30, 40)
  plot(NULL, xlim = c(0, 40), ylim = c(1, 3e4), log = "y", yaxt = "n", main = "Days until you are free", xlab = "dangers in a day", ylab = "mean number of days (log scale)")
  axis(2, at = 10^(0:4), labels = c("1", "10", "100", "1000", "10000"), las = 1)
  fine <- 0:40
  lines(fine, loop_days(fine, q), col = AQUA, lwd = 2)
  lines(fine, (1 - q)^-fine, col = GREY, lwd = 2)
  points(at, vapply(at, function(k) mean(replicate(n_sim, time_loop(k, q)$days)), 1), pch = 15, col = AQUA)
  use <- at[(1 - q)^-at < 1500]
  points(use, vapply(use, function(k) mean(replicate(n_sim, time_loop(k, q, 1, 1e5)$days)), 1), pch = 15, col = GREY)
  f <- vapply(at, function(k) { x <- replicate(40, time_loop(k, q, forget, 20000)$days); if (all(is.finite(x))) mean(x) else NA }, 1)
  lines(at, f, type = "o", pch = 15, col = ORANGE)
  key("topright", c("you forget everything", paste0("you forget ", 100 * forget, "% every night"), "you forget nothing"), c(GREY, ORANGE, AQUA), lwd = 2)

  big <- 200
  days <- 300
  plot(NULL, xlim = c(0, days), ylim = c(0, 70), main = paste("A day with", big, "dangers"), xlab = "day", ylab = "dangers that you know")
  fg <- c(0.02, 0.05, 0.1)
  cols <- c(BLUE, ORANGE, AQUA)
  for (j in 1:3) {
    lines(seq_len(days) - 1, time_loop(big, q, fg[j], days)$knew, col = cols[j], lwd = 1.5)
    abline(h = 1 / fg[j] - 1, lty = 2, col = cols[j])
  }
  key("topright", paste0("forget ", 100 * fg, "%"), cols, lwd = 2)
}
