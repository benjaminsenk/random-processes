# Chapter 1.1 - Poisson process: the functions. Parameters are in run.R.

# One path on [0, t_max]: add up Exp(lambda) waiting times until we pass t_max.
poisson_path <- function(lambda, t_max) {
  times <- numeric(0)
  now <- 0
  while (now <= t_max) {
    chunk <- now + cumsum(rexp(ceiling(lambda * t_max) + 10, rate = lambda))
    times <- c(times, chunk)
    now <- tail(chunk, 1)
  }
  times[times <= t_max]
}

# Figure: paths | distribution of N_t | distribution of the waiting times.
poisson_draw <- function(lambda, t_max, n_paths = 20, n_sim = 5000) {
  paths <- replicate(n_sim, poisson_path(lambda, t_max), simplify = FALSE)

  plot_paths(head(paths, n_paths), t_max, function(t) lambda * t,
             ylab = expression(N[t]))

  plot_distribution(counts_at(paths, t_max), function(n) ppois(n, lambda * t_max),
                    main = paste("Points up to time", t_max),
                    xlab = expression(N[t]), theory = "Poisson")

  # A separate long run, so that gaps are not cut short at t_max.
  gaps <- diff(c(0, poisson_path(lambda, 5000 / lambda)))
  hist(gaps, breaks = 40, freq = FALSE, col = fade(BLUE, 0.6), border = "white",
       main = "Waiting time between points", xlab = "waiting time")
  curve(dexp(x, lambda), from = 0, to = max(gaps), add = TRUE, col = ORANGE, lwd = 2.5)
  key("topright", c("simulated", "Exponential"), c(fade(BLUE, 0.6), ORANGE),
      pch = c(15, NA), lwd = c(NA, 2.5), pt.cex = 1.3)
}
