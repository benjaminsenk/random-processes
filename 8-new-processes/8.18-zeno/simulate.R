# Chapter 8.18 - Zeno's drunk tortoise: the functions. Parameters are in run.R.

# Achilles runs to the place where the tortoise was when he looked. Then he looks
# again. Meanwhile the tortoise makes a Brownian motion in the plane.
# Distance to run in each stage, one column for each of n_paths chases.
zeno_distances <- function(stages, speed, stagger, start, n_paths = 1) {
  D <- matrix(0, stages + 1, n_paths)
  D[1, ] <- start
  for (i in seq_len(stages)) {
    s <- stagger * sqrt(D[i, ] / speed)          # he needs the time D / speed
    D[i + 1, ] <- s * sqrt(rnorm(n_paths)^2 + rnorm(n_paths)^2)
  }
  D
}

# One chase with the whole path of the tortoise (`fine` points in each stage).
# looks = the places where the tortoise was when Achilles looked.
zeno_chase <- function(stages, speed, stagger, start, fine = 60) {
  achilles <- c(0, 0)
  here <- c(start, 0)
  path <- matrix(here, 1)
  looks <- rbind(achilles, here)
  for (i in seq_len(stages)) {
    time <- sqrt(sum((here - achilles)^2)) / speed
    step <- stagger * sqrt(time / fine)
    move <- cbind(here[1] + cumsum(step * rnorm(fine)), here[2] + cumsum(step * rnorm(fine)))
    achilles <- here
    here <- move[fine, ]
    path <- rbind(path, move)
    looks <- rbind(looks, here)
  }
  list(path = path, looks = unname(looks))
}

# Mean distance in the long run.
zeno_mean <- function(speed, stagger) 2 * stagger^2 / speed * prod(gamma(1 + 2^-(1:60)))

# Figure: a chase | the start is forgotten | a faster Achilles
zeno_draw <- function(speed = 1, stagger = 1, start = 6, stages = 25, n_sim = 5000) {
  z <- zeno_chase(stages, speed, stagger, start)
  k <- nrow(z$looks)
  empty_map(range(z$path[, 1], z$looks[, 1]), range(z$path[, 2], z$looks[, 2]) + c(0, 0.2) * diff(range(z$path[, 2])),
            paste("The first", stages, "stages"))
  lines(z$path, col = fade(BLUE, 0.6))
  lines(z$looks[-k, ], col = ORANGE, lwd = 2)
  points(rbind(z$looks[k - 1, ], z$looks[k, ]), pch = 16, cex = 1.4, col = c(ORANGE, BLUE))
  key("topleft", c("tortoise", "Achilles"), c(BLUE, ORANGE), lwd = 2)

  from <- c(1000, 1, 0.001) * zeno_mean(speed, stagger)
  cols <- c(ORANGE, BLUE, AQUA)
  plot(NULL, xlim = c(0, 15), ylim = c(1e-4, 1e5), log = "y", yaxt = "n", main = "The start is forgotten",
       xlab = "stage", ylab = "distance to run (log scale)")
  axis(2, at = 10^c(-3, 0, 3), labels = c("0.001", "1", "1000"), las = 1)
  for (j in 1:3) matlines(0:15, zeno_distances(15, speed, stagger, from[j], 6), lty = 1, col = fade(cols[j], 0.6))
  lines(0:15, from[2] * 10^-(0:15), lty = 2, col = GREY, lwd = 2)
  key("topright", c("far away at first", "typical", "very close", "sober tortoise"), c(cols, GREY), lwd = 2, lty = c(1, 1, 1, 2))

  v <- c(0.5, 1, 2, 4, 8)
  sim <- vapply(v, function(s) mean(zeno_distances(40, s, stagger, 1, n_sim)[41, ]), 1)
  fine <- exp(seq(log(0.5), log(8), length.out = 50))
  plot_compare(v, sim, zeno_mean(fine, stagger), x_theory = fine, log = "xy", main = "A faster Achilles",
               xlab = "speed (log scale)", ylab = "mean distance (log scale)", where = "topright")
}
