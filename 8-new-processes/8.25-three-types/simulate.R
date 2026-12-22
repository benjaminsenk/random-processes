# Chapter 8.25 - Fire, water, grass: the functions. Parameters are in run.R.

# start = numbers of fire, water and grass creatures. Two random creatures meet.
# Fire beats grass, grass beats water, water beats fire: the loser takes the type of
# the winner. Returns the numbers after each meeting, until one type is left (or
# until max_meetings).
types_battle <- function(start, max_meetings = 1e6) {
  n <- sum(start)
  s <- as.numeric(start)
  keep <- matrix(0, min(max_meetings, 20 * n^2) + 1, 3)
  keep[1, ] <- s
  prey <- c(3, 1, 2)                              # fire > grass, water > fire, grass > water
  k <- 1
  while (max(s) < n && k <= max_meetings && k < nrow(keep)) {
    one <- sample.int(3, 1, prob = s)
    left <- s
    left[one] <- left[one] - 1
    two <- sample.int(3, 1, prob = left)
    if (prey[one] == two) { s[one] <- s[one] + 1; s[two] <- s[two] - 1 }
    if (prey[two] == one) { s[two] <- s[two] + 1; s[one] <- s[one] - 1 }
    k <- k + 1
    keep[k, ] <- s
  }
  keep[seq_len(k), , drop = FALSE]
}

# Mean of (fire x water x grass) after t meetings.
types_product <- function(t, start) {
  n <- sum(start)
  prod(start) * (1 - 6 / (n * (n - 1)))^t
}

# Exact probabilities that fire, water, grass win.
types_win <- function(start) {
  n <- sum(start)
  id <- matrix(0, n, n)                           # number of the state (fire, water)
  st <- which(outer(1:n, 1:n, "+") < n, arr.ind = TRUE)
  if (min(start) == 0) return(as.numeric(c(start[2] == 0, start[3] == 0, start[1] == 0)))
  id[st] <- seq_len(nrow(st))
  m <- nrow(st)
  A <- diag(m)
  r <- matrix(0, m, 3)
  for (i in seq_len(m)) {
    s <- c(st[i, ], n - sum(st[i, ]))
    w <- c(s[1] * s[3], s[2] * s[1], s[3] * s[2])   # fire, water, grass wins a meeting
    w <- w / sum(w)
    for (j in 1:3) {
      t <- s
      t[j] <- t[j] + 1
      t[c(3, 1, 2)[j]] <- t[c(3, 1, 2)[j]] - 1
      if (min(t) > 0) A[i, id[t[1], t[2]]] <- A[i, id[t[1], t[2]]] - w[j]
      else r[i, c(3, 1, 2)[which(t == 0)] ] <- r[i, c(3, 1, 2)[which(t == 0)]] + w[j]
    }
  }
  # if fire dies out, grass is left with water, and wins; and so on
  solve(A, r)[id[start[1], start[2]], ]
}

# Figure: a battle | the mean product | being few
types_draw <- function(fire = 20, water = 20, grass = 20, n_sim = 500) {
  start <- c(fire, water, grass)
  n <- sum(start)
  s <- types_battle(start)
  cols <- c(ORANGE, BLUE, AQUA)
  lab <- c("fire", "water", "grass")
  t <- 0:(nrow(s) - 1)
  plot(NULL, xlim = c(0, max(t)), ylim = c(0, 1.25 * n), main = "One battle", xlab = "meetings", ylab = "creatures")
  matlines(t, s, lty = 1, lwd = 1.6, col = cols)
  key("topleft", lab, cols, lwd = 2, horiz = TRUE)

  at <- unique(round(seq(0, n^2 / 4, length.out = 11)))
  P <- replicate(n_sim, { b <- types_battle(start, max(at)); apply(b[pmin(at + 1, nrow(b)), ], 1, prod) })
  fine <- seq(0, max(at), length.out = 100)
  plot_compare(at, rowMeans(P) / prod(start), types_product(fine, start) / prod(start), x_theory = fine, main = "Fire x water x grass",
               xlab = "meetings", ylab = "mean (start = 1)", ylim = c(0, 1.2), where = "topright")

  x <- 1:20
  W <- t(vapply(x, function(f) types_win(c(f, 10, 10)), numeric(3)))
  plot(NULL, xlim = c(1, 20), ylim = c(0, 0.62), main = "Few against 10 and 10", xlab = "number of fire creatures at the start", ylab = "probability to win (exact)")
  matlines(x, W, type = "o", pch = 16, lty = 1, lwd = 1.5, col = cols)
  abline(h = 1 / 3, lty = 2, col = GREY)
  key("topright", lab, cols, lwd = 2, horiz = TRUE)
}
