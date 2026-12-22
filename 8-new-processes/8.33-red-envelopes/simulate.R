# Chapter 8.33 - Red envelopes: the functions. Parameters are in run.R.

# An envelope for n people, who open it one after the other. Each gets a uniformly
# random amount between 0 and twice the average of what is left per person. The last
# one gets the rest. Returns one row for each envelope, one column for each person.
envelopes <- function(n_sim, n, money = 1) {
  left <- rep(money, n_sim)
  X <- matrix(0, n_sim, n)
  for (k in seq_len(n)) {
    people <- n - k + 1
    X[, k] <- if (people == 1) left else runif(n_sim) * 2 * left / people
    left <- left - X[, k]
  }
  X
}
# Standard deviation of the amount of each person.
envelope_sd <- function(n, money = 1) {
  people <- n:1
  left2 <- money^2 * cumprod(c(1, 1 - 2 / people[-n] + 4 / (3 * people[-n]^2)))
  square <- 4 / (3 * people^2) * left2
  square[n] <- left2[n]
  sqrt(square - (money / n)^2)
}

# Figure: some envelopes | mean and spread | who is the luckiest?
envelope_draw <- function(n = 10, money = 100, n_sim = 50000) {
  show <- envelopes(12, n, money)
  plot(NULL, xlim = c(0, 13), ylim = c(0, 1.02 * money), main = "Twelve envelopes", xlab = "envelope", ylab = "money")
  cols <- colorRampPalette(c("#cfe0f7", BLUE, "#0d2f5c"))(n)
  for (i in 1:12) {
    top <- cumsum(show[i, ])
    rect(i - 0.4, c(0, top[-n]), i + 0.4, top, col = cols, border = "white", lwd = 0.7)
    b <- which.max(show[i, ])
    rect(i - 0.4, c(0, top)[b], i + 0.4, top[b], border = ORANGE, lwd = 2.5)
  }
  X <- envelopes(n_sim, n, money)
  plot(NULL, xlim = c(1, n), ylim = c(0, 2 * money / n), main = "Order of opening", xlab = "person", ylab = "money")
  points(1:n, colMeans(X), pch = 15, col = BLUE)
  abline(h = money / n, col = BLUE, lwd = 2)
  points(1:n, apply(X, 2, sd), pch = 16, col = ORANGE)
  lines(1:n, envelope_sd(n, money), col = ORANGE, lwd = 2)
  key("topleft", c("mean", "standard deviation"), c(BLUE, ORANGE), pch = c(15, 16), lwd = 2)

  best <- tabulate(max.col(X), n) / n_sim
  worst <- tabulate(max.col(-X), n) / n_sim
  plot(NULL, xlim = c(1, n), ylim = c(0, 1.45 * max(best, worst)), main = "Who gets the most, who the least?", xlab = "person", ylab = "probability (simulated)")
  lines(1:n, best, type = "o", pch = 15, col = ORANGE, lwd = 2)
  lines(1:n, worst, type = "o", pch = 16, col = GREY, lwd = 2)
  abline(h = 1 / n, lty = 2, col = GREY)
  key("topleft", c("the most", "the least"), c(ORANGE, GREY), pch = c(15, 16), lwd = 2)
}
