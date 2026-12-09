# Chapter 8.1 - Habit process: the functions. Parameters are in run.R.

# n waiting times: each is a copy of the one before with probability habit, and
# a fresh Exp(rate) number otherwise.
habit_waits <- function(n, rate, habit) {
  fresh <- c(TRUE, runif(n - 1) >= habit)
  rexp(sum(fresh), rate)[cumsum(fresh)]
}

habit_path <- function(rate, habit, t_max) {
  n <- ceiling(2 * rate * t_max) + 20
  waits <- habit_waits(n, rate, habit)
  while (sum(waits) <= t_max) {        # not long enough yet: go on from the last one
    more <- habit_waits(n + 1, rate, habit)
    same <- cumprod(c(1, runif(n) < habit)) == 1   # still copying the last one
    more[same] <- tail(waits, 1)
    waits <- c(waits, more[-1])
  }
  times <- cumsum(waits)
  times[times <= t_max]
}

habit_dispersion <- function(habit) (1 + habit) / (1 - habit)

# Figure: paths | waiting times | number of points.
habit_draw <- function(rate = 1, habit = 0.8, t_max = 50, n_paths = 20, n_sim = 3000) {
  paths <- replicate(n_sim, habit_path(rate, habit, t_max), simplify = FALSE)
  plot_paths(head(paths, n_paths), t_max, NULL, ylab = expression(N[t]), expected = FALSE)

  plot_density(habit_waits(50000, rate, habit), function(x) dexp(x, rate), main = "Waiting times are exponential ...",
               xlab = "waiting time", theory = "Exponential", trim = c(0, 0.995))

  plot_distribution(counts_at(paths, t_max), NULL, main = "... but the process is not Poisson",
                    xlab = paste("points up to time", t_max), other = function(n) ppois(n, rate * t_max),
                    other_label = "Poisson process")
}
