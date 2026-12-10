# Chapter 8.7 - Bloodhound: the functions. Parameters are in run.R.

# The fox: a simple random walk in the plane from (0, 0), until it leaves the disc
# of the given radius. It sleeps at the last place. id = number of the place where
# the fox is at each time; exits[[i]] = the times at which it left place i.
fox_walk <- function(radius) {
  x <- y <- integer(0)
  px <- py <- 0
  repeat {
    u <- matrix(c(1, -1, 0, 0, 0, 0, 1, -1), 4)[sample.int(4, 500, TRUE), ]
    nx <- px + cumsum(u[, 1])
    ny <- py + cumsum(u[, 2])
    out <- which(nx^2 + ny^2 > radius^2)
    last <- if (length(out)) out[1] else 500
    x <- c(x, nx[1:last])
    y <- c(y, ny[1:last])
    if (length(out)) break
    px <- nx[500]
    py <- ny[500]
  }
  x <- c(0, x)
  y <- c(0, y)
  key <- paste(x, y)
  id <- match(key, unique(key))
  n <- length(x) - 1
  list(x = x, y = y, n = n, id = id, exits = split(seq_len(n), id[-(n + 1)]))
}

# The hound: at each place it leaves the way the fox once left: the last time
# (with probability nose), or any of the times. Returns the places it visits.
hunt <- function(fox, nose = 0, max_steps = 1e6) {
  here <- 1
  goal <- fox$id[fox$n + 1]
  path <- integer(1000)
  k <- 1
  path[1] <- here
  while (here != goal && k < max_steps) {
    e <- fox$exits[[here]]
    m <- length(e)
    t <- if (m == 1) e else if (runif(1) < nose) e[m] else e[ceiling(runif(1) * m)]
    here <- fox$id[t + 1]
    k <- k + 1
    path[k] <- here
  }
  path[seq_len(k)]
}

# Exact mean number of steps of the hunt, for a given trail of the fox.
hunt_mean <- function(fox, nose) {
  goal <- fox$id[fox$n + 1]
  from <- fox$id[seq_len(fox$n)]
  to <- fox$id[-1]
  m <- max(fox$id)
  P <- matrix(0, m, m)
  counts <- table(factor(from, seq_len(m)), factor(to, seq_len(m)))
  P <- (1 - nose) * unclass(counts) / pmax(rowSums(counts), 1)
  last <- vapply(fox$exits, max, numeric(1))
  i <- cbind(as.integer(names(fox$exits)), fox$id[last + 1])
  P[i] <- P[i] + nose
  keep <- setdiff(seq_len(m), goal)
  solve(diag(length(keep)) - P[keep, keep], rep(1, length(keep)))[1]
}

# Figure: a hunt | visits to every place | a better nose
hound_draw <- function(radius = 10, nose = 0.5, n_sim = 1000) {
  fox <- fox_walk(radius)
  place <- match(seq_len(max(fox$id)), fox$id)          # where each place is
  h <- hunt(fox, nose)
  best <- hunt(fox, 1)
  empty_map(c(-radius, radius) * 1.1, c(-radius, radius) * 1.25, "Trail of the fox, and the hunt")
  lines(fox$x, fox$y, col = "#cfcfcf", lwd = 5)
  lines(fox$x[place[h]] + 0.12, fox$y[place[h]] + 0.12, col = fade(BLUE, 0.7), lwd = 1.5)
  lines(fox$x[place[best]], fox$y[place[best]], col = ORANGE, lwd = 2.5)
  points(c(0, fox$x[fox$n + 1]), c(0, fox$y[fox$n + 1]), pch = c(1, 16), cex = 1.5, col = INK)
  key("topleft", c("fox", sprintf("hound, nose %.2g", nose), "perfect nose"), c("#cfcfcf", BLUE, ORANGE), lwd = c(5, 1.5, 2.5))

  m <- max(fox$id)
  visits <- rowMeans(replicate(n_sim, tabulate(hunt(fox, 0), m)))
  true <- tabulate(fox$id, m)
  plot(true, visits, pch = 16, col = fade(BLUE, 0.5), main = "Visits to every place (no nose)",
       xlab = "by the fox", ylab = "by the hound, on average", ylim = c(0, 1.25 * max(visits)))
  abline(0, 1, col = ORANGE, lwd = 2)
  key("topleft", c("one place", "equal"), c(fade(BLUE, 0.5), ORANGE), pch = c(16, NA), lwd = c(NA, 2))

  q <- seq(0, 1, by = 0.1)
  sim <- vapply(q, function(v) mean(replicate(max(50, n_sim / 5), length(hunt(fox, v)) - 1)), 1)
  fine <- seq(0, 1, by = 0.02)
  plot_compare(q, sim, vapply(fine, function(v) hunt_mean(fox, v), 1), x_theory = fine,
               main = "A better nose", xlab = "nose", ylab = "steps to find the fox",
               ylim = c(0, 1.35 * max(sim, fox$n)), where = "topright")
  abline(h = fox$n, lty = 2, col = GREY)
  text(1, fox$n, "steps of the fox", adj = c(1, -0.5), col = "#666666")
}
