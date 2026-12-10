# Chapter 8.14 - Burning bridges: the functions. Parameters are in run.R.

# A walk on squared paper from (0, 0). Each step crosses one of the bridges that
# are still there, chosen at random; then the bridge burns with probability p.
# It ends when no bridge is left (trapped), or after n_max steps. (It also ends at
# the edge of the paper, which is so large that this practically never happens.)
bridges_walk <- function(p = 1, n_max = 5000) {
  mid <- ceiling(6 * sqrt(n_max)) + 50
  size <- 2 * mid + 1
  burnt <- logical(2 * size^2)                  # bridges to the right, then bridges up
  here <- start <- (mid - 1) * size + mid       # number of the place
  move <- c(size, 1, -size, -1)                 # right, up, left, down
  path <- integer(n_max + 1)
  path[1] <- here
  done <- FALSE
  i <- 0
  while (i < n_max) {
    id <- c(here, size^2 + here, here - size, size^2 + here - 1)
    free <- which(!burnt[id])
    m <- length(free)
    if (m == 0) {
      done <- TRUE
      break
    }
    d <- if (m == 1) free else free[ceiling(runif(1) * m)]
    if (p == 1 || runif(1) < p) burnt[id[d]] <- TRUE
    here <- here + move[d]
    i <- i + 1
    path[i + 1] <- here
    if (here <= size || here > size^2 - size || here %% size <= 1) break
  }
  path <- path[seq_len(i + 1)] - 1
  list(x = path %/% size - (start - 1) %/% size, y = path %% size - (start - 1) %% size, trapped = done, steps = i)
}

# Figure: one walk | where does it end? | how long does it last?
bridges_draw <- function(p = 1, n_max = 3000, n_sim = 200) {
  w <- bridges_walk(p, n_max)
  for (i in 1:30) if (w$steps < 150) w <- bridges_walk(p, n_max)
  n <- length(w$x)
  empty_map(range(w$x), range(w$y) + c(0, 0.15) * diff(range(w$y)), "Every bridge is burnt behind you")
  segments(w$x[-n], w$y[-n], w$x[-1], w$y[-1], col = blues(n - 1), lwd = 1.5)
  points(c(0, w$x[n]), c(0, w$y[n]), pch = c(1, 16), cex = c(2, 1.1), col = c(INK, ORANGE))
  key("topleft", c("home", if (w$trapped) "trapped" else "still walking"), c(INK, ORANGE), pch = c(1, 16))

  q <- c(0.2, 0.4, 0.6, 0.8, 0.9, 1)
  runs <- lapply(q, function(v) lapply(seq_len(n_sim), function(i) bridges_walk(v, 500)))
  home <- vapply(runs, function(r) {
    end <- vapply(r, function(w) if (w$trapped) as.numeric(w$x[w$steps + 1] == 0 & w$y[w$steps + 1] == 0) else NA, 1)
    mean(end, na.rm = TRUE)
  }, 1)
  plot(q, home, type = "o", pch = 15, col = BLUE, ylim = c(0, 1.25), xlim = c(0, 1), main = "Trapped at home",
       xlab = "chance that a bridge burns", ylab = "share of the trapped walks")
  points(1, 1, pch = 16, col = ORANGE, cex = 1.5)
  key("topleft", c("simulated", "theory"), c(BLUE, ORANGE), pch = c(15, 16))

  at <- unique(round(exp(seq(log(4), log(n_max), length.out = 18))))
  alive <- function(v) {
    s <- vapply(seq_len(n_sim), function(i) { w <- bridges_walk(v, n_max); if (w$trapped) w$steps else Inf }, 1)
    vapply(at, function(k) mean(s > k), 1)
  }
  a <- alive(1)
  b <- alive(0.7)
  plot(at, a, log = "xy", type = "o", pch = 15, col = BLUE, ylim = c(0.02, 1.5), main = "Still walking",
       xlab = "steps (log scale)", ylab = "share of the walks (log scale)")
  lines(at, ifelse(b > 0, b, NA), type = "o", pch = 16, col = GREY)
  key("bottomleft", c("all bridges burn", "7 out of 10 burn"), c(BLUE, GREY), pch = c(15, 16), lwd = 1)
}
