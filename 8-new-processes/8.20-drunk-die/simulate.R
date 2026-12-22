# Chapter 8.20 - Drunk die: the functions. Parameters are in run.R.

# A die lies on squared paper and rolls over one of its four edges, chosen at random.
# top, north, east = the numbers on these sides; opposite sides add up to 7.
# Returns matrices with one row for each roll and one column for each die.
die_roll <- function(rolls, n_dice = 1) {
  x <- y <- top <- north <- east <- matrix(0, rolls + 1, n_dice)
  top[1, ] <- 1
  north[1, ] <- 2
  east[1, ] <- 3
  for (i in seq_len(rolls)) {
    d <- sample.int(4, n_dice, replace = TRUE)          # east, north, west, south
    t <- top[i, ]
    n <- north[i, ]
    e <- east[i, ]
    top[i + 1, ] <- ifelse(d == 1, 7 - e, ifelse(d == 2, 7 - n, ifelse(d == 3, e, n)))
    north[i + 1, ] <- ifelse(d == 2, t, ifelse(d == 4, 7 - t, n))
    east[i + 1, ] <- ifelse(d == 1, t, ifelse(d == 3, 7 - t, e))
    x[i + 1, ] <- x[i, ] + (d == 1) - (d == 3)
    y[i + 1, ] <- y[i, ] + (d == 2) - (d == 4)
  }
  list(x = x, y = y, top = top, north = north, east = east)
}

# Probability that the first number, or its opposite, is on top after n >= 1 rolls.
die_same <- function(n) 1 / 6 + (-1 / 2)^n / 3
# Variance of the sum of the numbers after rolls 1, ..., n (start with 1 on top).
die_sum_var <- function(n) {
  v <- 35 / 12
  vapply(n, function(m) m * v + (6.25 - v) * sum((-1 / 2)^seq_len(m)), numeric(1))
}
# Exact probabilities of the 24 positions of the die, given that it is at home after
# n rolls. The first one is the position at the start; the last 12 are impossible.
die_home <- function(n) {
  start <- c(1, 2, 3)
  roll <- function(p, d) {                      # p = top, north, east
    switch(d, c(7 - p[3], p[2], p[1]), c(7 - p[2], p[1], p[3]), c(p[3], p[2], 7 - p[1]), c(p[2], 7 - p[1], p[3]))
  }
  pos <- list(start)
  i <- 1
  while (i <= length(pos)) {                    # find all positions, by rolling
    for (d in 1:4) if (!list(roll(pos[[i]], d)) %in% pos) pos <- c(pos, list(roll(pos[[i]], d)))
    i <- i + 1
  }
  to <- sapply(1:4, function(d) match(lapply(pos, roll, d), pos))
  size <- 2 * n + 3
  A <- array(0, c(size, size, 24))
  A[n + 2, n + 2, 1] <- 1
  inner <- 2:(size - 1)
  for (k in seq_len(n)) {
    B <- array(0, dim(A))
    for (q in 1:24) {
      for (d in 1:4) {
        ix <- inner - c(1, 0, -1, 0)[d]
        iy <- inner - c(0, 1, 0, -1)[d]
        B[inner, inner, to[q, d]] <- B[inner, inner, to[q, d]] + A[ix, iy, q] / 4
      }
    }
    A <- B
  }
  p <- A[n + 2, n + 2, ]
  p <- p / sum(p)
  p[order(p == 0, seq_len(24))]
}

# Figure: the trail | the first number again | positions at home (exact)
die_draw <- function(rolls = 150, n_sim = 100000) {
  d <- die_roll(rolls)
  xr <- range(d$x) + c(-0.5, 0.5)
  yr <- range(d$y) + c(-0.5, 0.5)
  empty_map(xr, yr + c(0, 0.12) * diff(yr), "The last number on each square")
  last <- !duplicated(paste(d$x, d$y), fromLast = TRUE)
  rect(d$x[last] - 0.5, d$y[last] - 0.5, d$x[last] + 0.5, d$y[last] + 0.5, border = "white",
       col = colorRampPalette(c("#e3edfb", BLUE))(6)[d$top[last]])
  text(d$x[last], d$y[last], d$top[last], cex = min(1.3, 14 / max(diff(xr), diff(yr))), col = ifelse(d$top[last] > 3, "white", INK))
  rect(-0.5, -0.5, 0.5, 0.5, border = ORANGE, lwd = 3)
  key("topleft", "home", ORANGE, lwd = 3)

  s <- die_roll(12, n_sim)
  plot_compare(1:10, rowMeans(s$top == 1)[2:11], die_same(1:10), main = "The first number is on top again", xlab = "rolls",
               ylab = "probability", ylim = c(0, 0.35), where = "topright")
  abline(h = 1 / 6, lty = 2, col = GREY)
  text(10, 1 / 6, "1/6", pos = 3, col = "#666666")

  p <- cbind(die_home(10), die_home(40))
  plot(NULL, xlim = c(0.4, 24.6), ylim = c(0, 1.3 * max(p)), main = "Which position, when it is back home?",
       xlab = "the 24 positions of a die", ylab = "probability (exact)")
  rect(1:24 - 0.42, 0, 1:24, p[, 1], col = GREY, border = NA)
  rect(1:24, 0, 1:24 + 0.42, p[, 2], col = BLUE, border = NA)
  segments(0.5, 1 / 12, 12.5, 1 / 12, col = ORANGE, lwd = 2)
  text(18.5, 0.02, "impossible", col = "#666666")
  key("topright", c("after 10 rolls", "after 40 rolls", "1/12"), c(GREY, BLUE, ORANGE), pch = c(15, 15, NA), lwd = c(NA, NA, 2))
}
