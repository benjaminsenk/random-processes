# Chapter 1.5 - Renewal process: the functions. Parameters are in run.R.

# Renewal times, up to and including the first one after t_max. The waiting times
# are Gamma distributed with the given shape and mean.
renewal_times <- function(shape, mean, t_max) {
  times <- numeric(0)
  now <- 0
  while (now <= t_max) {
    chunk <- now + cumsum(rgamma(ceiling(t_max / mean) + 10, shape, shape / mean))
    times <- c(times, chunk)
    now <- tail(chunk, 1)
  }
  times[seq_len(findInterval(t_max, times) + 1)]
}

# P(N_t <= n) = P(renewal n + 1 comes after t)
renewal_cdf <- function(n, t, shape, mean) {
  ifelse(n < 0, 0, pgamma(t, pmax(n + 1, 1) * shape, shape / mean, lower.tail = FALSE))
}

# Expected number of renewals: the sum of P(N_t >= n) = P(renewal n comes by t).
renewal_mean <- function(t, shape, mean) {
  n <- seq_len(ceiling(10 * max(t) / mean) + 20)
  vapply(t, function(s) sum(pgamma(s, n * shape, shape / mean)), numeric(1))
}

# Figure: paths | distribution of N_t | the inspection paradox.
renewal_draw <- function(shape = 5, mean = 1, t_max = 20, n_paths = 20, n_sim = 5000) {
  all <- replicate(n_sim, renewal_times(shape, mean, t_max), simplify = FALSE)
  paths <- lapply(all, function(p) p[-length(p)])
  plot_paths(head(paths, n_paths), t_max, function(t) renewal_mean(t, shape, mean),
             ylab = expression(N[t]))

  plot_distribution(counts_at(paths, t_max), function(n) renewal_cdf(n, t_max, shape, mean),
                    main = paste("Renewals up to time", t_max), xlab = expression(N[t]),
                    other = function(n) ppois(n, t_max / mean), other_label = "Poisson process")

  # The interval that contains the moment t_max: from the last renewal to the next.
  gap <- vapply(all, function(p) diff(tail(c(0, p), 2)), numeric(1))
  plot_density(gap, function(x) dgamma(x, shape + 1, shape / mean),
               main = "The interval you happen to land in", xlab = "its length",
               theory = "length-biased")
  curve(dgamma(x, shape, shape / mean), add = TRUE, col = GREY, lwd = 2)
  key("right", "ordinary intervals", GREY, lwd = 2)
}
