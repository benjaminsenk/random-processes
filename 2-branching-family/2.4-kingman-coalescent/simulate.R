# Chapter 2.4 - Kingman coalescent: the functions. Parameters are in run.R.

# Times (going back) at which the n lineages merge: with k lineages left, the next
# merger comes after an Exp(k(k-1)/2) waiting time.
kingman_times <- function(n) cumsum(rexp(n - 1, choose(n:2, 2)))

# One full tree: who merges with whom. Nodes 1..n are today's individuals, node
# n + i is the ancestor created by merger i.
kingman_tree <- function(n) {
  active <- seq_len(n)
  members <- as.list(seq_len(n))
  merge <- matrix(0, n - 1, 2)
  for (i in seq_len(n - 1)) {
    pair <- sample(length(active), 2)
    merge[i, ] <- active[pair]
    members[[n + i]] <- c(members[[merge[i, 1]]], members[[merge[i, 2]]])
    active <- c(active[-pair], n + i)
  }
  list(n = n, merge = merge, height = c(rep(0, n), kingman_times(n)),
       order = members[[2 * n - 1]])
}

kingman_draw_tree <- function(tree) {
  n <- tree$n
  h <- tree$height
  x <- numeric(2 * n - 1)
  x[tree$order] <- seq_len(n)
  plot(NULL, xlim = c(1, n), ylim = c(0, max(h)), xaxt = "n", xlab = "today's individuals",
       ylab = "time into the past", main = "One genealogy")
  for (i in seq_len(n - 1)) {
    kids <- tree$merge[i, ]
    x[n + i] <- mean(x[kids])
    segments(x[kids], h[kids], x[kids], h[n + i], col = BLUE, lwd = 1.5)
    segments(x[kids[1]], h[n + i], x[kids[2]], h[n + i], col = BLUE, lwd = 1.5)
  }
}

# Age of the common ancestor: weights of P(age > t) = sum of w_k exp(-k(k-1)t/2).
kingman_weights <- function(n) {
  k <- 2:n
  (-1)^k * (2 * k - 1) *
    exp(lfactorial(n) - lfactorial(n - k) - lgamma(n + k) + lgamma(n))
}
kingman_cdf <- function(t, n) {
  1 - colSums(kingman_weights(n) * exp(-outer(choose(2:n, 2), t)))
}
kingman_density <- function(t, n) {
  r <- choose(2:n, 2)
  colSums(kingman_weights(n) * r * exp(-outer(r, t)))
}

# Figure: one tree | number of lineages | age of the common ancestor.
kingman_draw <- function(n = 20, n_paths = 20, n_sim = 5000) {
  kingman_draw_tree(kingman_tree(n))

  paths <- replicate(n_paths, kingman_times(n), simplify = FALSE)
  plot(NULL, xlim = c(0, quantile(unlist(paths), 0.99)), ylim = c(1, n), log = "y",
       main = "Lineages left (log scale)", xlab = "time into the past", ylab = "lineages")
  for (p in paths) lines(c(0, p), n:1, type = "s", col = fade(BLUE, 0.45), lwd = 1.3)
  lines(2 * (1 / (n:1) - 1 / n), n:1, type = "o", pch = 16, cex = 0.8, col = ORANGE)
  key("topright", c("simulated", "mean time to reach k"), c(BLUE, ORANGE), lwd = 1.5,
      pch = c(NA, 16))

  age <- replicate(n_sim, sum(rexp(n - 1, choose(n:2, 2))))
  plot_density(age, function(t) kingman_density(t, n), main = "Age of the common ancestor",
               xlab = "time into the past")
}
