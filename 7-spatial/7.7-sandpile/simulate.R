# Chapter 7.7 - Abelian sandpile: the functions. Parameters are in run.R.

# Let the pile settle: every site with 4 or more grains gives one to each of its
# 4 neighbours; grains that cross the edge are lost. Returns the settled pile,
# and how many times each site toppled. (The order does not matter, so all
# unstable sites can topple at once.)
sand_settle <- function(Z) {
  n <- nrow(Z)
  k <- ncol(Z)
  topples <- matrix(0, n, k)
  while (max(Z) >= 4) {
    T <- Z %/% 4
    topples <- topples + T
    Z <- Z - 4 * T
    Z[-1, ] <- Z[-1, ] + T[-n, ]
    Z[-n, ] <- Z[-n, ] + T[-1, ]
    Z[, -1] <- Z[, -1] + T[, -k]
    Z[, -k] <- Z[, -k] + T[, -1]
  }
  list(Z = Z, topples = topples)
}

# Many random grains at once (allowed, because the order does not matter).
sand_random <- function(L, n) matrix(tabulate(sample(L * L, n, replace = TRUE), L * L), L)

# Add grains one by one to a pile in its long-run state. Returns the pile and the
# size of the avalanche (number of topplings) caused by each grain.
sand_avalanches <- function(L, n) {
  Z <- sand_settle(matrix(3, L, L) + sand_random(L, 5 * L^2))$Z
  size <- numeric(n)
  for (i in seq_len(n)) {
    j <- ceiling(runif(1) * L * L)
    Z[j] <- Z[j] + 1
    if (Z[j] >= 4) {
      s <- sand_settle(Z)
      Z <- s$Z
      size[i] <- sum(s$topples)
    }
  }
  list(Z = Z, size = size)
}

# Exact mean size of an avalanche (Dhar).
sand_mean_size <- function(L) {
  path <- abs(row(diag(L)) - col(diag(L))) == 1
  laplace <- 4 * diag(L * L) - kronecker(diag(L), path) - kronecker(path, diag(L))
  mean(solve(laplace, rep(1, L * L)))
}

sand_picture <- function(Z, main) {
  L <- nrow(Z)
  empty_map(c(0, 1), c(0, 1.08), main)
  at <- (seq_len(L) - 0.5) / L
  cols <- c("#eaf2fd", "#a8cbf5", BLUE, "#0d2f5c")
  image(at, at, Z, col = cols, breaks = -0.5:3.5, add = TRUE)
  key("top", c("0", "1", "2", "3 grains"), cols, pch = 15, horiz = TRUE, x.intersp = 0.4, text.width = 0.17)
}

# Figure: all grains in the middle | random grains | avalanche sizes.
sand_draw <- function(grains = 10000, L = 30, n_sim = 5000) {
  size <- 2 * ceiling(sqrt(grains / 2.1 / pi) * 1.15) + 5
  Z <- matrix(0, size, size)
  Z[(size + 1) / 2, (size + 1) / 2] <- grains
  sand_picture(sand_settle(Z)$Z, paste(format(grains, scientific = FALSE), "grains on one spot"))

  a <- sand_avalanches(L, n_sim)
  sand_picture(a$Z, "Grains at random places")

  s <- a$size[a$size > 0]
  b <- unique(round(2^seq(0, log2(max(s) + 1), by = 0.7)))
  b <- c(b, max(b) * 2)
  count <- diff(findInterval(b - 0.5, sort(s)))
  mid <- sqrt(head(b, -1) * (b[-1] - 1))
  ok <- count > 0
  plot(mid[ok], (count / diff(b) / length(s))[ok], log = "xy", type = "o", pch = 15, col = BLUE,
       main = "Probability of avalanche sizes, log scales", xlab = "topplings", ylab = "")
}
