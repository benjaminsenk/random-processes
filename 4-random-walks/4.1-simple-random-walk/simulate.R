# Chapter 4.1 - Simple random walk: the functions. Parameters are in run.R.

# Matrix of walks: one column per walk, rows = steps 0..n.
walk_paths <- function(n_walks, n, p) {
  steps <- matrix(ifelse(runif(n * n_walks) < p, 1, -1), n, n_walks)
  rbind(0, apply(steps, 2, cumsum))
}

# P(back at 0 by step n), for n = 2, 4, ..., 2 * k_max.
walk_return <- function(k_max, p) {
  k <- seq_len(k_max)
  cumsum(exp(lchoose(2 * k, k) + k * log(p * (1 - p))) / (2 * k - 1))
}

# Figure: paths | position after n steps | probability of having returned to 0.
walk_draw <- function(n = 100, p = 0.5, n_paths = 20, n_sim = 5000) {
  X <- walk_paths(n_sim, n, p)
  s <- 0:n
  plot_curves(s, X[, seq_len(n_paths), drop = FALSE], mean = (2 * p - 1) * s,
              sd = sqrt(4 * p * (1 - p) * s), ylab = expression(S[n]), xlab = "step n")

  plot_distribution(X[n + 1, ], function(x) pbinom(floor((x + n) / 2), n, p), step = 2,
                    main = paste("Position after", n, "steps"), xlab = expression(S[n]),
                    theory = "binomial")

  first <- apply(X[-1, , drop = FALSE] == 0, 2, function(z) if (any(z)) which.max(z) else Inf)
  k <- seq_len(n %/% 2)
  plot_compare(2 * k, sapply(2 * k, function(m) mean(first <= m)), walk_return(max(k), p),
               ylim = c(0, 1.3), main = "Returned to 0 by step n", xlab = "step n",
               ylab = "probability")
}
