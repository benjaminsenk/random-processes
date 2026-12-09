# Chapter 9.7 - Drunk ant: the functions. Parameters are in run.R.

# The ant stands on an endless white floor (here: a huge one, with opposite sides
# glued). In each step: on white turn right, on black turn left; repaint the cell;
# go one cell forward. With probability `mistakes` it turns the wrong way.
ant_run <- function(n, mistakes, size = 1001) {
  floor <- matrix(FALSE, size, size)
  wrong <- runif(n) < mistakes
  x <- y <- (size + 1) / 2
  way <- 0
  xs <- ys <- integer(n + 1)
  xs[1] <- x
  ys[1] <- y
  dx <- c(0, 1, 0, -1)
  dy <- c(1, 0, -1, 0)
  for (s in seq_len(n)) {
    black <- floor[x, y]
    way <- (way + if (black != wrong[s]) 3 else 1) %% 4
    floor[x, y] <- !black
    x <- (x + dx[way + 1] - 1) %% size + 1
    y <- (y + dy[way + 1] - 1) %% size + 1
    xs[s + 1] <- x
    ys[s + 1] <- y
  }
  list(floor = floor, x = xs - (size + 1) / 2, y = ys - (size + 1) / 2)
}

ant_picture <- function(a, main) {
  black <- which(a$floor, arr.ind = TRUE) - (nrow(a$floor) + 1) / 2
  empty_map(range(a$x), range(a$y), main)
  w <- 0.5
  rect(black[, 1] - w, black[, 2] - w, black[, 1] + w, black[, 2] + w, col = BLUE, border = NA)
  n <- length(a$x)
  points(0, 0, pch = 3, col = INK)
  points(a$x[n], a$y[n], pch = 16, col = ORANGE, cex = 1.3)
}

# Figure: sober | drunk | distance from the start.
ant_draw <- function(mistakes = 0.001, n = 15000, n_paths = 8) {
  sober <- ant_run(n, 0)
  ant_picture(sober, paste("Sober ant,", n, "steps"))
  drunk <- lapply(seq_len(n_paths), function(i) ant_run(n, mistakes))
  ant_picture(drunk[[1]], "Drunk ant")

  s <- seq(1, n + 1, length.out = 500)
  dist <- function(a) sqrt(a$x^2 + a$y^2)[s]
  D <- vapply(drunk, dist, numeric(500))
  plot(NULL, xlim = c(0, n), ylim = c(0, 1.2 * max(D, dist(sober))), main = "Distance from the start", xlab = "step n",
       ylab = "distance")
  matlines(s, D, lty = 1, col = fade(BLUE, 0.5))
  lines(s, dist(sober), col = ORANGE, lwd = 2.5)
  key("topleft", c("drunk ants", "sober ant"), c(BLUE, ORANGE), lwd = c(1.2, 2.5))
}
