# Chapter 2.1 - Galton-Watson process: the functions. Parameters are in run.R.

# Offspring distributions, all parametrised by their mean m.
#   each(n, m):  children of n individuals, one number per individual
#   total(z, m): total children of z individuals (one fast draw; z can be a vector)
#   pgf(s, m):   generating function E(s^children)
gw_offspring <- list(
  poisson = list(
    each  = function(n, m) rpois(n, m),
    total = function(z, m) rpois(length(z), m * z),
    pgf   = function(s, m) exp(m * (s - 1))),
  geometric = list(                       # on 0, 1, 2, ...
    each  = function(n, m) rgeom(n, 1 / (1 + m)),
    total = function(z, m) {
      z[z > 0] <- rnbinom(sum(z > 0), size = z[z > 0], prob = 1 / (1 + m))
      z
    },
    pgf   = function(s, m) 1 / (1 + m * (1 - s))),
  binary = list(                          # 0 or 2 children, needs m <= 2
    each  = function(n, m) 2 * rbinom(n, 1, m / 2),
    total = function(z, m) 2 * rbinom(length(z), z, m / 2),
    pgf   = function(s, m) 1 - m / 2 + m / 2 * s^2)
)

# n_sim paths at once: matrix with one row per path, columns = generation 0..n_gen.
gw_paths <- function(n_sim, n_gen, m, offspring = "poisson", z0 = 1) {
  Z <- matrix(z0, n_sim, n_gen + 1)
  for (g in seq_len(n_gen)) Z[, g + 1] <- gw_offspring[[offspring]]$total(Z[, g], m)
  Z
}

# P(extinct by generation n), n = 0..n_gen: iterate the generating function.
gw_extinct_by <- function(n_gen, m, offspring = "poisson", z0 = 1) {
  q <- numeric(n_gen + 1)
  for (g in seq_len(n_gen)) q[g + 1] <- gw_offspring[[offspring]]$pgf(q[g], m)
  q^z0
}

# P(ever extinct): the smallest solution of q = pgf(q), raised to z0.
gw_extinction <- function(m, offspring = "poisson", z0 = 1) {
  if (m <= 1) return(1)
  q <- 0
  repeat {
    nxt <- gw_offspring[[offspring]]$pgf(q, m)
    if (abs(nxt - q) < 1e-12) return(nxt^z0)
    q <- nxt
  }
}

# One family tree from a single ancestor: a list with, for each generation, the
# number of children of every individual.
gw_tree <- function(depth, m, offspring = "poisson", max_width = 150) {
  tree <- list()
  z <- 1
  while (z > 0 && z <= max_width && length(tree) < depth) {
    kids <- gw_offspring[[offspring]]$each(z, m)
    tree[[length(tree) + 1]] <- kids
    z <- sum(kids)
  }
  tree
}

gw_draw_tree <- function(tree) {
  x_of <- function(n) (seq_len(n) - 0.5) / n
  d <- length(tree)
  plot(NULL, xlim = c(0, 1), ylim = c(d, 0), xaxt = "n", xlab = "",
       ylab = "generation", main = "One family tree")
  x <- 0.5
  for (g in seq_len(d)) {
    kids <- tree[[g]]
    nx <- x_of(sum(kids))
    if (sum(kids) > 0) {
      segments(rep(x, kids), g - 1, nx, g, col = fade(BLUE, 0.6))
    }
    points(x, rep(g - 1, length(x)), pch = 16, cex = 0.9,
           col = ifelse(kids == 0, GREY, BLUE))
    x <- nx
  }
  points(x, rep(d, length(x)), pch = 16, cex = 0.9, col = BLUE)
  legend("bottom", c("has children / still alive", "died childless"), pch = 16,
         col = c(BLUE, GREY), bty = "n", text.col = INK, horiz = TRUE,
         inset = -0.2, xpd = NA)
}

# Figure: paths | extinction probability | one family tree.
gw_draw <- function(m, offspring = "poisson", z0 = 1, n_gen = 15, n_paths = 30,
                    n_sim = 5000, tree_depth = 6) {
  Z <- gw_paths(n_sim, n_gen, m, offspring, z0)
  gens <- 0:n_gen

  show <- Z[seq_len(min(n_paths, n_sim)), , drop = FALSE]
  dead <- show[, n_gen + 1] == 0
  plot(NULL, xlim = c(0, n_gen), ylim = c(0, max(show, z0 * m^n_gen)),
       xlab = "generation n", ylab = expression(Z[n]), main = "Sample paths")
  matlines(gens, t(show), lty = 1, lwd = 1.3,
           col = ifelse(dead, fade(GREY, 0.8), fade(BLUE, 0.6)))
  lines(gens, z0 * m^gens, col = ORANGE, lwd = 2.5)
  key("topleft", c("alive at the end", "extinct", "expected value"),
      c(BLUE, GREY, ORANGE), lwd = c(1.3, 1.3, 2.5))

  q <- gw_extinction(m, offspring, z0)
  plot(gens, colMeans(Z == 0), pch = 15, col = fade(BLUE, 0.7), cex = 1.3,
       ylim = c(0, 1.3), xlab = "generation n", ylab = "probability", yaxt = "n",
       main = "Extinct by generation n")
  axis(2, seq(0, 1, 0.2))
  abline(h = q, lty = 2, col = ORANGE)
  points(gens, gw_extinct_by(n_gen, m, offspring, z0), pch = 16, col = ORANGE)
  key("topleft", c("simulated", "theory", sprintf("ever extinct: q = %.3f", q)),
      c(fade(BLUE, 0.7), ORANGE, ORANGE), pch = c(15, 16, NA), lty = c(NA, NA, 2))

  # Prefer a tree that is worth looking at: the longest of 50 attempts.
  trees <- replicate(50, gw_tree(tree_depth, m, offspring), simplify = FALSE)
  gw_draw_tree(trees[[which.max(lengths(trees))]])
}
