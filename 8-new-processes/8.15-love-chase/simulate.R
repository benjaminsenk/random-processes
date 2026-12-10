# Chapter 8.15 - Love chase: the functions. Parameters are in run.R.

# Everybody loves one other person, chosen at random.
love_choose <- function(n) {
  f <- sample.int(n - 1, n, replace = TRUE)
  f + (f >= seq_len(n))
}
# Who is in a loop of love? And the number of loops.
love_loops <- function(f) {
  n <- length(f)
  on <- rep(TRUE, n)
  repeat {                              # take away everybody whom nobody (left) loves
    loved <- tabulate(f[on], n) > 0
    new <- on & loved
    if (identical(new, on)) break
    on <- new
  }
  left <- which(on)
  loops <- 0
  while (length(left)) {
    i <- left[1]
    loop <- i
    while ((i <- f[i]) != loop[1]) loop <- c(loop, i)
    left <- setdiff(left, loop)
    loops <- loops + 1
  }
  list(on = on, loops = loops)
}
# Everybody runs towards the beloved; speed = distance. Returns the places over time.
love_run <- function(f, x, y, t_max = 15, dt = 0.02) {
  steps <- round(t_max / dt)
  X <- Y <- matrix(0, steps + 1, length(f))
  X[1, ] <- x
  Y[1, ] <- y
  for (i in seq_len(steps)) {
    X[i + 1, ] <- X[i, ] + dt * (X[i, f] - X[i, ])
    Y[i + 1, ] <- Y[i, ] + dt * (Y[i, f] - Y[i, ])
  }
  list(x = X, y = Y)
}
# Where everybody ends: the centre of the loop of their group.
love_end <- function(f, x) {
  vapply(seq_along(f), function(i) {
    for (k in seq_along(f)) i <- f[i]   # now i is in the loop
    loop <- i
    j <- i
    while ((j <- f[j]) != i) loop <- c(loop, j)
    mean(x[loop])
  }, numeric(1))
}

# Mean number of loops, and of people in loops.
love_mean_loops <- function(n) sum(cumprod((n - 0:(n - 1)) / (n - 1))[-1] / (2:n))
love_mean_people <- function(n) sum(cumprod((n - 0:(n - 1)) / (n - 1))[-1])

# Figure: a chase | how many meeting points? | how many people matter?
love_draw <- function(n = 60, t_max = 15, n_sim = 1000) {
  f <- love_choose(n)
  x <- runif(n)
  y <- runif(n)
  r <- love_run(f, x, y, t_max)
  l <- love_loops(f)
  empty_map(c(0, 1), c(0, 1.12), "Everybody runs after the beloved")
  matlines(r$x[, !l$on, drop = FALSE], r$y[, !l$on, drop = FALSE], lty = 1, col = fade(BLUE, 0.45))
  matlines(r$x[, l$on, drop = FALSE], r$y[, l$on, drop = FALSE], lty = 1, lwd = 1.8, col = ORANGE)
  points(x, y, pch = 16, cex = 0.7, col = ifelse(l$on, ORANGE, BLUE))
  points(love_end(f, x), love_end(f, y), pch = 4, cex = 1.6, lwd = 2, col = INK)
  key("topleft", c("in a loop", "not in a loop", "meeting point"), c(ORANGE, BLUE, INK), pch = c(16, 16, 4), horiz = FALSE)

  at <- c(3, 10, 30, 100, 300, 1000)
  s <- lapply(at, function(m) replicate(max(50, n_sim / 5), { l <- love_loops(love_choose(m)); c(l$loops, sum(l$on)) }))
  fine <- unique(round(exp(seq(log(3), log(1000), length.out = 40))))
  plot_compare(at, vapply(s, function(v) mean(v[1, ]), 1), vapply(fine, love_mean_loops, 1), x_theory = fine, log = "x",
               main = "Number of meeting points", xlab = "people (log scale)", ylab = "mean")
  plot_compare(at, vapply(s, function(v) mean(v[2, ]), 1), vapply(fine, love_mean_people, 1), x_theory = fine, log = "xy",
               main = "People in loops: only they matter", xlab = "people (log scale)", ylab = "mean (log scale)",
               ylim = c(2, 1000))
  lines(fine, fine, lty = 2, col = GREY)
  text(30, 45, "everybody", pos = 2, col = "#666666")
}
