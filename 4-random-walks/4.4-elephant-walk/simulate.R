# Chapter 4.4 - Elephant random walk: the functions. Parameters are in run.R.

# One column per walk, rows = steps 0..n. To repeat or reverse a random earlier
# step, it is enough to know the share of earlier steps that went up.
elephant_paths <- function(n_walks, n, memory) {
  S <- matrix(0, n + 1, n_walks)
  S[2, ] <- sample(c(-1, 1), n_walks, replace = TRUE)
  for (k in seq_len(n - 1)) {
    up <- (S[k + 1, ] + k) / (2 * k)
    p_up <- memory * up + (1 - memory) * (1 - up)
    S[k + 2, ] <- S[k + 1, ] + ifelse(runif(n_walks) < p_up, 1, -1)
  }
  S
}

# Variance of S_1, ..., S_n.
elephant_variance <- function(n, memory) {
  v <- numeric(n)
  v[1] <- 1
  for (k in seq_len(n - 1)) v[k + 1] <- 1 + (1 + 2 * (2 * memory - 1) / k) * v[k]
  v
}

# Figure: paths | typical distance | distribution at the end.
elephant_draw <- function(memory = 0.85, n = 1000, n_paths = 20, n_sim = 5000) {
  S <- elephant_paths(n_sim, n, memory)
  v <- elephant_variance(n, memory)
  plot_curves(0:n, S[, seq_len(n_paths), drop = FALSE], 0 * (0:n), c(0, sqrt(v)), ylab = expression(S[n]),
              xlab = "step n")

  k <- unique(round(10^seq(0, log10(n), length.out = 20)))
  plot(k, apply(S[k + 1, ], 1, sd), log = "xy", pch = 15, col = fade(BLUE, 0.7), ylim = c(1, 2 * sqrt(max(v, n))),
       main = "Typical distance, log scales", xlab = "step n", ylab = expression(sd(S[n])))
  lines(seq_len(n), sqrt(v), col = ORANGE, lwd = 2.5)
  lines(seq_len(n), sqrt(seq_len(n)), col = GREY, lwd = 2)
  key("topleft", c("simulated", "theory", "no memory"), c(fade(BLUE, 0.7), ORANGE, GREY), pch = c(15, NA, NA),
      lwd = c(NA, 2.5, 2))

  plot_density(S[n + 1, ], function(x) dnorm(x, 0, sqrt(v[n])), main = paste("Position after", n, "steps"),
               xlab = expression(S[n]), theory = "normal, same variance", trim = c(0.001, 0.999), ylab = "")
}
