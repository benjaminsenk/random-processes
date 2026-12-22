# Chapter 8.31 - Songkran: the functions. Parameters are in run.R.

# Everybody pours a bucket of water over the nearest other person, all at once.
# Returns for each person the number of the target. On a square without borders
# (left and right, top and bottom are glued), or on a circle (y = NULL).
songkran_targets <- function(x, y = NULL) {
  wrap <- function(d) pmin(abs(d), 1 - abs(d))
  d <- wrap(outer(x, x, "-"))^2
  if (!is.null(y)) d <- d + wrap(outer(y, y, "-"))^2
  diag(d) <- Inf
  max.col(-d, ties.method = "first")
}
songkran_buckets <- function(n, plane = TRUE) {
  tabulate(songkran_targets(runif(n), if (plane) runif(n)), n)
}
# A tournament: who is wet must leave, the others go to new places, and again.
# Returns the number of dry people after each round, until 1 or 0 are left.
songkran_game <- function(n) {
  out <- n
  while (n > 1) {
    n <- sum(songkran_buckets(n) == 0)
    out <- c(out, n)
  }
  out
}

# Figure: one round | how many buckets? | is there a winner?
songkran_draw <- function(n = 41, n_sim = 3000) {
  x <- runif(n)
  y <- runif(n)
  d <- as.matrix(dist(cbind(x, y)))               # in the picture: a square with borders
  diag(d) <- Inf
  to <- max.col(-d)
  dry <- tabulate(to, n) == 0
  empty_map(c(0, 1), c(0, 1.15), paste(n, "people,", sum(dry), "stay dry"))
  arrows(x, y, x + 0.8 * (x[to] - x), y + 0.8 * (y[to] - y), length = 0.06, col = fade(BLUE, 0.7), lwd = 1.5)
  points(x, y, pch = 16, cex = 1.5, col = ifelse(dry, ORANGE, BLUE))
  key("topleft", c("dry", "wet"), c(ORANGE, BLUE), pch = 16, horiz = TRUE)

  m <- 60
  k <- 0:6
  plane <- table(factor(replicate(n_sim / 10, songkran_buckets(m)), k)) / (n_sim / 10 * m)
  line <- table(factor(replicate(n_sim / 10, songkran_buckets(m, FALSE)), k)) / (n_sim / 10 * m)
  plot(NULL, xlim = c(-0.5, 6.5), ylim = c(0, 0.62), main = "Buckets for one person", xlab = "buckets", ylab = "share of the people")
  rect(k - 0.36, 0, k - 0.02, plane, col = BLUE, border = NA)
  rect(k + 0.02, 0, k + 0.36, line, col = GREY, border = NA)
  points(0:2 + 0.19, c(0.25, 0.5, 0.25), pch = 16, col = ORANGE)
  key("topright", c("in the plane", "on a circle", "theory: 1/4, 1/2, 1/4"), c(BLUE, GREY, ORANGE), pch = c(15, 15, 16))

  at <- c(2:12, 15, 16, 20, 21, 30, 31, 45, 46, 70, 71, 100, 101, 150, 151)
  p <- vapply(at, function(k) mean(replicate(n_sim / 3, tail(songkran_game(k), 1) == 1)), 1)
  plot(at, p, log = "x", type = "n", ylim = c(0, 1.2), main = "Is one person dry in the end?", xlab = "people at the start (log scale)", ylab = "probability")
  odd <- at %% 2 == 1
  lines(at[odd], p[odd], type = "o", pch = 16, col = ORANGE)
  lines(at[!odd], p[!odd], type = "o", pch = 15, col = BLUE)
  key("topright", c("odd number", "even number"), c(ORANGE, BLUE), pch = c(16, 15), lwd = 1)
}
