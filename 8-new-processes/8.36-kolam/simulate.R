# Chapter 8.36 - Kolam: the functions. Parameters are in run.R.

# Dots in a grid. A bridge joins two neighbouring dots. The line of the kolam runs
# around everything that is joined. Returns all possible bridges (one row each).
kolam_bridges <- function(w, h) {
  id <- function(i, j) (j - 1) * w + i
  a <- expand.grid(i = seq_len(w), j = seq_len(h))
  r <- a[a$i < w, ]
  u <- a[a$j < h, ]
  rbind(cbind(id(r$i, r$j), id(r$i + 1, r$j)), cbind(id(u$i, u$j), id(u$i, u$j + 1)))
}
# Add bridges in random order. If a bridge would cut a line into two, a careful person
# leaves it out, with probability care. Returns the bridges that were built, and the
# number of lines after each one.
kolam_grow <- function(w, h, care = 0, max_bridges = Inf) {
  B <- kolam_bridges(w, h)
  B <- B[sample.int(nrow(B)), , drop = FALSE]
  group <- seq_len(w * h)
  lines <- w * h
  built <- logical(nrow(B))
  count <- lines
  for (i in seq_len(nrow(B))) {
    if (sum(built) >= max_bridges) break
    g <- group[B[i, ]]
    if (g[1] == g[2]) {
      if (runif(1) < care) next
      lines <- lines + 1                          # one line is cut into two
    } else {
      group[group == g[2]] <- g[1]
      lines <- lines - 1                          # two lines become one
    }
    built[i] <- TRUE
    count <- c(count, lines)
  }
  list(bridges = B[built, , drop = FALSE], lines = count)
}
# Follow the lines with a finger, and count them. (The slow way, as a test.)
kolam_trace <- function(w, h, bridges) {
  x <- (seq_len(w * h) - 1) %% w
  y <- (seq_len(w * h) - 1) %/% w
  half <- rbind(bridges, bridges[, 2:1, drop = FALSE])
  dir <- 1 + (x[half[, 2]] - x[half[, 1]] == -1) * 2 + (y[half[, 2]] - y[half[, 1]] == 1) + (y[half[, 2]] - y[half[, 1]] == -1) * 3
  go <- matrix(0, w * h, 4)                       # half bridge from each dot: east, north, west, south
  go[cbind(half[, 1], dir)] <- seq_len(nrow(half))
  todo <- rep(TRUE, nrow(half))
  loops <- sum(rowSums(go) == 0)                  # a dot alone has a circle around it
  while (any(todo)) {
    e <- which(todo)[1]
    while (todo[e]) {
      todo[e] <- FALSE
      v <- half[e, 2]
      d <- dir[e]
      for (k in 0:3) {                            # turn as far to the left as possible
        nx <- (d + 1 - k - 1) %% 4 + 1
        if (go[v, nx] > 0) break
      }
      e <- go[v, nx]
    }
    loops <- loops + 1
  }
  loops
}
# log10 of the number of kolams with a single line (spanning trees of the grid).
kolam_single <- function(w, h) {
  i <- outer(seq_len(w) - 1, seq_len(h) - 1, function(a, b) 4 - 2 * cos(pi * a / w) - 2 * cos(pi * b / h))
  sum(log10(i[-1])) - log10(w * h)
}

# Figure: any bridges | careful | number of lines
kolam_draw <- function(w = 9, h = 9, n_sim = 200) {
  show <- function(k, main) {
    x <- (seq_len(w * h) - 1) %% w
    y <- (seq_len(w * h) - 1) %/% w
    plot(NULL, xlim = c(-0.6, w - 0.4), ylim = c(-0.6, h - 0.1), asp = 1, axes = FALSE, xlab = "", ylab = "", main = main)
    unit <- par("pin")[1] / diff(par("usr")[1:2]) * 96
    for (j in 1:2) {
      thick <- c(0.72, 0.56)[j] * unit
      col <- c(BLUE, "white")[j]
      symbols(x, y, circles = rep(c(0.36, 0.28)[j], w * h), inches = FALSE, add = TRUE, bg = col, fg = col)
      segments(x[k$bridges[, 1]], y[k$bridges[, 1]], x[k$bridges[, 2]], y[k$bridges[, 2]], lwd = thick, col = col)
    }
    points(x, y, pch = 16, cex = 0.7, col = ORANGE)
  }
  a <- kolam_grow(w, h, 0, w * h - 1)
  show(a, paste(w * h - 1, "random bridges:", tail(a$lines, 1), "lines"))
  show(kolam_grow(w, h, 1), "Careful: always one line")

  all <- replicate(n_sim, kolam_grow(w, h)$lines)
  m <- nrow(all) - 1
  plot(NULL, xlim = c(0, m), ylim = c(0, 1.15 * w * h), main = "Number of lines", xlab = "bridges", ylab = "lines")
  matlines(0:m, all[, 1:min(5, n_sim)], lty = 1, col = fade(BLUE, 0.35))
  lines(0:m, rowMeans(all), col = BLUE, lwd = 2.5)
  lines(0:(w * h - 1), w * h - 0:(w * h - 1), col = ORANGE, lwd = 2.5)
  key("topright", c("any bridge", "careful"), c(BLUE, ORANGE), lwd = 2.5)
}
