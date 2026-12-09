# Chapter 5.1 - Finite Markov chain: the functions. Parameters are in run.R.

mc_matrix <- function(states, ...) {
  matrix(c(...), length(states), byrow = TRUE, dimnames = list(states, states))
}

# Ready-made examples. Row = today, column = tomorrow, each row adds up to 1.
mc_examples <- list(
  weather = mc_matrix(c("sunny", "cloudy", "rainy"),
                      0.7, 0.2, 0.1,
                      0.3, 0.4, 0.3,
                      0.2, 0.4, 0.4),
  cycle   = mc_matrix(c("A", "B", "C"),
                      0, 1, 0,
                      0, 0, 1,
                      1, 0, 0),
  trap    = mc_matrix(c("healthy", "sick", "immune"),
                      0.8, 0.2, 0,
                      0,   0.6, 0.4,
                      0,   0,   1)
)

# Matrix of states (as numbers): one column per chain, rows = steps 0..n.
mc_paths <- function(n_chains, n, P, start = 1) {
  cum <- t(apply(P, 1, cumsum))
  cum[, ncol(P)] <- 1
  X <- matrix(start, n + 1, n_chains)
  for (s in seq_len(n)) {
    X[s + 1, ] <- 1 + rowSums(runif(n_chains) > cum[X[s, ], , drop = FALSE])
  }
  X
}

# Distribution at steps 0..n: one row per step.
mc_distribution <- function(n, P, start = 1) {
  out <- matrix(0, n + 1, ncol(P))
  out[1, start] <- 1
  for (s in seq_len(n)) out[s + 1, ] <- out[s, ] %*% P
  out
}

# Stationary distribution: pi P = pi, entries adding up to 1.
mc_stationary <- function(P) {
  k <- ncol(P)
  qr.solve(rbind(t(P) - diag(k), 1), c(numeric(k), 1))
}

# Figure: one path | distribution over time | long-run shares.
mc_draw <- function(P = "weather", start = 1, n = 30, n_sim = 5000) {
  if (is.character(P)) P <- mc_examples[[P]]
  k <- ncol(P)
  cols <- rep(c(BLUE, ORANGE, AQUA, "#f2a600", "#ee7fac", "#6a4ce2"), length.out = k)
  X <- mc_paths(n_sim, n, P, start)

  old <- par(mar = c(4, 5.5, 3, 1))
  plot(0:n, X[, 1], type = "s", col = fade(GREY, 0.7), yaxt = "n", ylim = c(1, k), xlab = "step n",
       ylab = "", main = "One path")
  points(0:n, X[, 1], pch = 16, col = cols[X[, 1]])
  axis(2, seq_len(k), colnames(P))
  par(old)

  exact <- mc_distribution(n, P, start)
  plot(NULL, xlim = c(0, n), ylim = c(0, 1.3), yaxt = "n", main = "Probability of each state",
       xlab = "step n", ylab = "probability")
  axis(2, seq(0, 1, 0.2))
  for (j in seq_len(k)) {
    lines(0:n, exact[, j], col = cols[j], lwd = 1.5)
    points(0:n, rowMeans(X == j), pch = 16, col = cols[j], cex = 0.9)
  }
  key("top", colnames(P), cols, pch = 16, horiz = TRUE, x.intersp = 0.6)

  long <- mc_paths(1, 20000, P, start)
  share <- tabulate(long, k) / length(long)
  b <- barplot(share, names.arg = colnames(P), col = fade(BLUE, 0.6), border = NA,
               ylim = c(0, 1.25), yaxt = "n", main = "Share of time in each state, 20000 steps",
               ylab = "share")
  axis(2, seq(0, 1, 0.2))
  points(b, mc_stationary(P), pch = 16, col = ORANGE, cex = 1.3)
  key("topright", c("simulated", "stationary"), c(fade(BLUE, 0.6), ORANGE), pch = c(15, 16))
}
