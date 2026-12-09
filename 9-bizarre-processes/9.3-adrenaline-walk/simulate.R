# Chapter 9.3 - Adrenaline walk: the functions. Parameters are in run.R.

# Steps go up or down with equal probability. A step in the same direction as the
# one before is `gain` times as long, a step in the other direction `gain` times
# shorter. Returns the steps, one column per walk.
adren_steps <- function(n_walks, n, gain) {
  direction <- matrix(sample(c(-1, 1), n * n_walks, replace = TRUE), n, n_walks)
  same <- direction[-1, , drop = FALSE] * direction[-n, , drop = FALSE]   # +1 or -1
  power <- rbind(0, apply(same, 2, cumsum))
  list(step = direction * gain^power, power = power)
}

# Figure: paths | length of the steps | distribution of the length.
adren_draw <- function(gain = 1.2, n = 500, n_paths = 20, n_sim = 5000) {
  a <- adren_steps(n_sim, n, gain)
  X <- rbind(0, apply(a$step[, 1:4], 2, cumsum))
  X <- sweep(X, 2, apply(abs(X), 2, max), "/")
  cols <- c(BLUE, ORANGE, AQUA, GREY)
  matplot(0:n, X, type = "l", lty = 1, lwd = 1.5, col = cols, ylim = c(-1, 1), xlab = "step n", ylab = "",
          main = "Four walks, each scaled to its maximum")

  L <- gain^a$power[, seq_len(n_paths), drop = FALSE]
  s <- seq_len(n)
  r <- gain^(2.2 * sqrt(n) * c(-1, 1))
  plot(NULL, xlim = c(1, n), ylim = range(L, r) * c(1, gain^sqrt(n)), log = "y", main = "Length of the steps (log scale)",
       xlab = "step n", ylab = "")
  matlines(s, L, lty = 1, col = fade(BLUE, 0.5))
  matlines(s, cbind(gain^(-2 * sqrt(s - 1)), gain^(2 * sqrt(s - 1))), lty = 2, col = ORANGE, lwd = 1.5)
  key("topleft", c("simulated", "2 standard deviations away"), c(BLUE, ORANGE), lty = 1:2)

  plot_distribution(a$power[n, ], function(x) pbinom(floor((x + n - 1) / 2), n - 1, 0.5), step = 2,
                    main = paste0("Step ", n, " has length gain^K. Distribution of K"), xlab = "K", theory = "binomial")
}
