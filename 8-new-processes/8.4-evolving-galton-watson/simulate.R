# Chapter 8.4 - Evolving Galton-Watson process: the functions. Parameters: run.R.

# One run. Every individual has its own mean number of children. A child inherits
# the mean of its parent, multiplied by a random factor exp(mutation * normal).
# Stops early when the population is extinct or above max_size ("escaped").
evo_run <- function(m, mutation, n_gen, max_size = 2000) {
  means <- m
  size <- rep(NA, n_gen + 1)
  fitness <- rep(NA, n_gen + 1)
  for (g in 0:n_gen) {
    size[g + 1] <- length(means)
    fitness[g + 1] <- mean(means)
    if (length(means) == 0) {
      size[(g + 1):(n_gen + 1)] <- 0
      break
    }
    if (length(means) > max_size || sum(means) > 10 * max_size) {
      size[(g + 1):(n_gen + 1)] <- Inf
      break
    }
    if (g < n_gen) {
      kids <- rpois(length(means), means)
      means <- rep(means, kids) * exp(mutation * rnorm(sum(kids)))
    }
  }
  list(size = size, fitness = fitness)
}

# P(alive in generation n), n = 0..n_gen. Q(x) is the probability of surviving n
# generations from an individual with log-mean x; an individual survives n + 1
# generations if at least one of its Poisson number of children survives n.
evo_survival <- function(m, mutation, n_gen) {
  z <- seq(-4, 4, length.out = 41)
  w <- dnorm(z) / sum(dnorm(z))
  reach <- mutation * sqrt(n_gen) * 5 + 0.1
  x <- seq(log(m) - reach, log(m) + reach, length.out = 601)
  Q <- rep(1, length(x))
  out <- c(1, numeric(n_gen))
  shifted <- outer(x, mutation * z, "+")
  for (g in seq_len(n_gen)) {
    child <- matrix(approx(x, Q, shifted, rule = 2)$y, length(x)) %*% w
    Q <- 1 - exp(-exp(x) * child[, 1])
    out[g + 1] <- approx(x, Q, log(m))$y
  }
  out
}

evo_mean <- function(n, m, mutation) m^n * exp(mutation^2 * (n - 1) * n * (2 * n - 1) / 12)

# Figure: population | probability of being alive | average fitness.
evo_draw <- function(m = 0.9, mutation = 0.1, n_gen = 50, n_paths = 300, n_sim = 5000) {
  runs <- replicate(max(n_sim, n_paths), evo_run(m, mutation, n_gen), simplify = FALSE)
  gens <- 0:n_gen
  some <- runs[seq_len(n_paths)]
  ends <- vapply(some, function(r) r$size[n_gen + 1], numeric(1))
  plot(NULL, xlim = c(0, n_gen), ylim = c(1, 5000), log = "y", main = paste("Population in", n_paths, "runs (log scale)"),
       xlab = "generation n", ylab = "population")
  for (i in seq_along(some)) {
    s <- some[[i]]$size
    s[s == 0] <- NA
    lines(gens, pmin(s, 4000), col = if (ends[i] == 0) fade(GREY, 0.5) else fade(BLUE, 0.8), lwd = 1.2)
  }
  key("topleft", c("rescued", "extinct"), c(BLUE, GREY), lwd = 2)

  S <- vapply(runs, `[[`, numeric(n_gen + 1), "size")
  plot(gens, rowMeans(S > 0), log = "y", pch = 15, col = fade(BLUE, 0.7), ylim = c(0.0005, 3), main = "Still alive (log scale)",
       xlab = "generation n", ylab = "")
  lines(gens, evo_survival(m, mutation, n_gen), col = ORANGE, lwd = 2.5)
  lines(gens, evo_survival(m, 0, n_gen), col = GREY, lwd = 2)
  key("topright", c("simulated", "theory", "without mutation"), c(fade(BLUE, 0.7), ORANGE, GREY), pch = c(15, NA, NA),
      lwd = c(NA, 2.5, 2))

  long <- runs[S[n_gen + 1, ] > 0]
  top <- max(1.5, unlist(lapply(long, `[[`, "fitness")), na.rm = TRUE)
  plot(NULL, xlim = c(0, n_gen), ylim = c(0.5, 1.15 * min(top, 4)), main = "Average fitness in rescued runs", xlab = "generation n",
       ylab = "mean number of children")
  for (r in head(long, 30)) lines(gens, r$fitness, col = fade(BLUE, 0.5))
  abline(h = 1, lty = 2, col = INK)
  key("topleft", c("rescued run", "break-even"), c(BLUE, INK), lty = 1:2)
}
