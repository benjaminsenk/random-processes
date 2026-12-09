# Chapter 5.7 - Random Fibonacci sequence: the functions. Parameters: run.R.

# log|f_n| for n = 1..n, one column per sequence. The numbers get far too large,
# so the last two are rescaled in every step and the scale is kept as a logarithm.
fib_logs <- function(n_seq, n, plus) {
  a <- rep(1, n_seq)               # f_{n-1} and f_n, divided by exp(scale)
  b <- rep(1, n_seq)
  scale <- numeric(n_seq)
  out <- matrix(0, n, n_seq)
  for (i in 3:n) {
    new <- ifelse(runif(n_seq) < plus, b + a, b - a)
    a <- b
    b <- new
    size <- abs(a) + abs(b)
    a <- a / size
    b <- b / size
    scale <- scale + log(size)
    out[i, ] <- ifelse(abs(b) < 1e-9, NA, scale + log(abs(b)))   # f_n = 0 has no logarithm
  }
  out
}

fib_viswanath <- 1.13198824        # known for plus = 1/2

# Figure: sequences | their growth rates | growth rate for every probability.
fib_draw <- function(plus = 0.5, n = 300, n_paths = 10, n_sim = 100) {
  L <- fib_logs(n_paths, n, plus)
  known <- if (abs(plus - 0.5) < 1e-9) fib_viswanath else if (plus == 1) (1 + sqrt(5)) / 2 else NA
  plot(NULL, xlim = c(1, n), ylim = range(L, 0, na.rm = TRUE) * c(1, 1.2), main = "log | f(n) |", xlab = "n", ylab = "")
  matlines(1:n, L, lty = 1, col = fade(BLUE, 0.6))
  if (!is.na(known)) abline(0, log(known), col = ORANGE, lwd = 2.5)
  key("topleft", c("simulated", if (!is.na(known)) "theory"), c(BLUE, if (!is.na(known)) ORANGE), lwd = 2)

  rate <- exp(L / seq_len(n))
  from <- min(20, n)
  plot(NULL, xlim = c(from, n), ylim = c(0.7, 1.9), main = expression("Growth rate  " * abs(f(n))^{1/n}), xlab = "n",
       ylab = "")
  matlines(from:n, rate[from:n, ], lty = 1, col = fade(BLUE, 0.6))
  abline(h = (1 + sqrt(5)) / 2, lty = 2, col = GREY)
  if (!is.na(known)) abline(h = known, col = ORANGE, lwd = 2.5)
  key("topright", c("simulated", if (!is.na(known)) "theory", "golden ratio"), c(BLUE, if (!is.na(known)) ORANGE, GREY),
      lty = c(1, if (!is.na(known)) 1, 2), lwd = 2)

  ps <- seq(0, 1, by = 0.05)
  long <- 599
  g <- vapply(ps, function(q) {
    l <- fib_logs(n_sim, long, q)[c(100, long), , drop = FALSE]
    exp(median(l[2, ] - l[1, ], na.rm = TRUE) / (long - 100))
  }, numeric(1))
  plot(ps, g, type = "o", pch = 15, col = BLUE, ylim = c(0.95, 1.8), main = "Growth rate for every probability",
       xlab = "probability of plus", ylab = "growth rate")
  points(c(0, 0.5, 1), c(1, fib_viswanath, (1 + sqrt(5)) / 2), pch = 1, cex = 2, lwd = 2, col = ORANGE)
  key("topleft", c("simulated", "known"), c(BLUE, ORANGE), pch = c(15, 1), pt.lwd = c(1, 2))
}
