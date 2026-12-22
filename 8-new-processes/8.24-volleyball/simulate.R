# Chapter 8.24 - Volleyball: the functions. Parameters are in run.R.

# One set. Team A wins a rally with probability a when it serves, team B with
# probability b when B serves. Who wins the rally gets the point and serves next.
# The set ends when a team has `to` points and is 2 points ahead.
# Returns the points of both teams after each rally.
volley_set <- function(a, b, to = 25, start = c(0, 0), a_serves = TRUE) {
  p <- matrix(NA_real_, 5000, 2)
  p[1, ] <- s <- start
  k <- 1
  while (max(s) < to || abs(s[1] - s[2]) < 2) {
    a_serves <- if (a_serves) runif(1) < a else runif(1) >= b
    s <- if (a_serves) s + c(1, 0) else s + c(0, 1)
    k <- k + 1
    p[k, ] <- s
  }
  p[seq_len(k), ]
}

# Probability that A wins from a tie late in the set (24:24, 25:25, ...).
# w = if A serves, v = if B serves.
volley_deuce <- function(a, b, a_serves = TRUE) {
  M <- rbind(c(1 - (1 - a) * (1 - b), -a * (1 - a)), c(-b * (1 - b), 1 - (1 - b) * (1 - a)))
  r <- solve(M, c(a^2, (1 - b) * a))
  r[if (a_serves) 1 else 2]
}
# Probability that A wins the whole set.
volley_win <- function(a, b, to = 25, a_serves = TRUE) {
  W <- V <- matrix(0, to + 1, to + 1)            # [points of A + 1, points of B + 1]
  W[to + 1, ] <- V[to + 1, ] <- 1
  W[to, to] <- volley_deuce(a, b, TRUE)
  V[to, to] <- volley_deuce(a, b, FALSE)
  for (i in to:1) for (j in to:1) if (i + j < 2 * to) {
    W[i, j] <- a * W[i + 1, j] + (1 - a) * V[i, j + 1]
    V[i, j] <- (1 - b) * W[i + 1, j] + b * V[i, j + 1]
  }
  if (a_serves) W[1, 1] else V[1, 1]
}

# Figure: some sets | who wins from 24:24? | how long does it take?
volley_draw <- function(a = 1 / 3, b = 1 / 3, n_sets = 8, n_sim = 4000) {
  sets <- lapply(seq_len(n_sets), function(i) { p <- volley_set(a, b); p[, 1] - p[, 2] })
  m <- max(lengths(sets))
  plot(NULL, xlim = c(0, m), ylim = c(-1, 1.35) * max(6, abs(unlist(sets))), main = paste(n_sets, "sets"), xlab = "rally",
       ylab = "points of A minus points of B")
  abline(h = 0, col = GREY)
  for (s in sets) {
    lines(seq_along(s) - 1, s, col = fade(BLUE, 0.5), lwd = 1.5)
    points(length(s) - 1, tail(s, 1), pch = 16, col = ORANGE)
  }
  key("topleft", "end of the set", ORANGE, pch = 16)

  p <- seq(0.1, 0.9, 0.1)
  ends <- lapply(p, function(s) replicate(n_sim, { q <- volley_set(s, s, start = c(24, 24)); c(q[nrow(q), 1] > q[nrow(q), 2], nrow(q) - 1) }))
  fine <- seq(0.02, 0.98, 0.02)
  plot_compare(p, vapply(ends, function(e) mean(e[1, ]), 1), 1 / (3 - 2 * fine), x_theory = fine, main = "Who serves at 24:24 ...",
               xlab = "server wins a rally with probability", ylab = "... wins the set with probability", ylim = c(0, 1.2))
  abline(h = 1 / 3, lty = 2, col = GREY)
  text(0.98, 1 / 3, "1/3", pos = 1, col = "#666666")
  plot_compare(p, vapply(ends, function(e) mean(e[2, ]), 1), 2 / fine, x_theory = fine, main = "How long after 24:24?",
               xlab = "server wins a rally with probability", ylab = "mean number of rallies", ylim = c(0, 25), where = "topright")
}
