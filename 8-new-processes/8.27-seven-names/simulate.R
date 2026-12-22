# Chapter 8.27 - River of seven names: the functions. Parameters are in run.R.

# A spring at every second place of the first row (the map is a cylinder: left and
# right side are glued). In each row, a river turns left or right, at random. On the
# surface it sinks into the ground with probability sink; below it comes up again with
# probability rise, and gets a new name. Two rivers at the same place join, if both
# are on the surface. Returns for each row the place of the water of each spring,
# whether it is below the ground, and the number of the river.
rivers <- function(width, rows, sink, rise) {
  n <- width %/% 2
  x <- 2 * seq_len(n) - 2
  below <- logical(n)
  id <- seq_len(n)
  names <- rep(1, n)
  X <- matrix(0, rows + 1, n)
  B <- matrix(FALSE, rows + 1, n)
  I <- matrix(0, rows + 1, n)
  X[1, ] <- x
  I[1, ] <- id
  for (r in seq_len(rows)) {
    alive <- unique(id)
    move <- sample(c(-1, 1), n, replace = TRUE)
    u <- runif(n)
    x[alive] <- (x[alive] + move[alive]) %% width
    up <- below[alive] & u[alive] < rise
    down <- !below[alive] & u[alive] < sink
    names[alive[up]] <- names[alive[up]] + 1
    below[alive[up]] <- FALSE
    below[alive[down]] <- TRUE
    top <- alive[!below[alive]]
    first <- top[match(x[top], x[top])]            # who is already at my place?
    for (k in which(first != top)) id[id == top[k]] <- first[k]
    X[r + 1, ] <- x[id]
    B[r + 1, ] <- below[id]
    I[r + 1, ] <- id
  }
  list(x = X, below = B, id = I, names = names)
}
rivers_left <- function(w) apply(w$id, 1, function(i) length(unique(i)))

# Mean number of names that the water of one spring has had after `rows` rows.
# (Here: number of times that it came up, plus 1.)
rivers_names <- function(rows, sink, rise) {
  l <- 1 - sink - rise
  1 + rise * sink / (sink + rise) * (rows - (1 - l^rows) / (1 - l))
}

# Figure: a map | how many names? | how many rivers are left?
rivers_draw <- function(width = 80, rows = 200, sink = 0.05, rise = 0.1, n_sim = 20) {
  w <- rivers(width, rows, sink, rise)
  n <- ncol(w$x)
  size <- sapply(seq_len(n), function(i) rowSums(w$id == w$id[, i]))
  plot(NULL, xlim = c(0, width), ylim = c(rows, -0.12 * rows), axes = FALSE, xlab = "", ylab = "", main = "From the springs (top) to the sea")
  for (r in seq_len(rows)) {
    i <- which(!duplicated(w$id[r, ]))
    a <- w$x[r, i]
    b <- w$x[r + 1, i]
    b <- ifelse(b - a > 1, b - width, ifelse(b - a < -1, b + width, b))
    under <- w$below[r + 1, i] & w$below[r, i]
    segments(a, r - 1, b, r, lwd = ifelse(under, 1, 0.8 + 1.1 * sqrt(size[r, i])), col = ifelse(under, fade(ORANGE, 0.55), BLUE))
  }
  key("topleft", c("river", "under the ground"), c(BLUE, ORANGE), lwd = c(2.5, 1), horiz = TRUE)

  at <- 0:10 * round(rows / 10)
  one <- function() {                              # names of the water of one spring
    b <- FALSE
    k <- 1
    out <- numeric(rows + 1)
    out[1] <- 1
    for (r in seq_len(rows)) {
      if (b) { if (runif(1) < rise) { b <- FALSE; k <- k + 1 } } else if (runif(1) < sink) b <- TRUE
      out[r + 1] <- k
    }
    out
  }
  K <- replicate(n_sim * 50, one())
  plot_compare(at, rowMeans(K)[at + 1], rivers_names(0:rows, sink, rise), x_theory = 0:rows, main = "Names of the water of one spring",
               xlab = "way from the spring", ylab = "mean number of names",
               ylim = c(1, 1.25 * max(7, rivers_names(rows, sink, rise))))
  abline(h = 7, lty = 2, col = GREY)

  long <- 2000
  big <- 1000
  at <- unique(round(exp(seq(0, log(long), length.out = 14))))
  left <- function(s, r) rowMeans(replicate(max(2, n_sim / 5), rivers_left(rivers(big, long, s, r))[at + 1])) / big
  plot(NULL, xlim = c(1, long), ylim = c(0.008, 2), log = "xy", main = "How many rivers are left?", xlab = "way from the springs (log scale)",
       ylab = "rivers per place (log scale)")
  lines(at, 1 / sqrt(pi * at), col = INK, lwd = 2, lty = 2)
  points(at, left(0, 1), pch = 15, col = BLUE)
  points(at, left(sink, rise), pch = 15, col = ORANGE)
  key("topright", c("no karst", "with karst", "theory, for a long way"), c(BLUE, ORANGE, INK), pch = c(15, 15, NA), lwd = c(NA, NA, 2), lty = c(NA, NA, 2))
}
