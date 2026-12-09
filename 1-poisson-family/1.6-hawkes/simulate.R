# Chapter 1.6 - Hawkes process: the functions. Parameters are in run.R.

# One path by thinning. `extra` is the current excitement above the base rate mu.
# It only decays between points, so the present rate bounds the rate from now on.
hawkes_path <- function(mu, alpha, beta, t_max) {
  times <- numeric(0)
  t <- 0
  extra <- 0
  repeat {
    bound <- mu + extra
    wait <- rexp(1, bound)
    t <- t + wait
    if (t > t_max) return(times)
    extra <- extra * exp(-beta * wait)
    if (runif(1) * bound < mu + extra) {
      times <- c(times, t)
      extra <- extra + alpha * beta
    }
  }
}

# The rate at each time in t, given the points.
hawkes_rate <- function(t, times, mu, alpha, beta) {
  vapply(t, function(s) mu + alpha * beta * sum(exp(-beta * (s - times[times < s]))), numeric(1))
}

# Expected number of points up to t (alpha < 1).
hawkes_mean <- function(t, mu, alpha, beta) {
  g <- beta * (1 - alpha)
  mu / (1 - alpha) * (t - alpha * (1 - exp(-g * t)) / g)
}

# Figure: the rate of one path | paths | distribution of N_t.
hawkes_draw <- function(mu = 0.5, alpha = 0.7, beta = 2, t_max = 30, n_paths = 20,
                        n_sim = 2000) {
  paths <- replicate(n_sim, hawkes_path(mu, alpha, beta, t_max), simplify = FALSE)
  one <- paths[[1]]
  tt <- sort(c(seq(0, t_max, length.out = 800), one, one + 1e-6))
  r <- hawkes_rate(tt, one, mu, alpha, beta)
  plot(tt, r, type = "l", col = BLUE, lwd = 1.5, ylim = c(0, 1.2 * max(r)),
       main = "Every point raises the rate", xlab = "time t", ylab = "rate")
  rug(one, col = BLUE)
  abline(h = mu, lty = 2, col = INK)
  key("topleft", c("rate of one path", "base rate"), c(BLUE, INK), lty = c(1, 2))

  m <- function(t) hawkes_mean(t, mu, alpha, beta)
  plot_paths(head(paths, n_paths), t_max, m, ylab = expression(N[t]))
  plot_distribution(counts_at(paths, t_max), NULL, main = paste("Points up to time", t_max),
                    xlab = expression(N[t]), other = function(n) ppois(n, m(t_max)),
                    other_label = "Poisson, same mean")
}
