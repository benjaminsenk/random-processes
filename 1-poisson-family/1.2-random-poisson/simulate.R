# Chapter 1.2 - Poisson process with random rate: the functions.
# Parameters are in run.R.
#
#   V ~ Gamma(shape, rate)  is drawn once per path,
#   M_t = N(V * a(t)),      N = Poisson process with rate 1.

# The time change a(t), and its inverse.
mixed_clocks <- list(
  linear      = list(a = function(t) t,        inv = function(u) u),
  exponential = list(a = function(t) expm1(t), inv = function(u) log1p(u))
)

# One path. Given V, the number of points is Poisson(V * a(t_max)), and the
# points are independent and uniform when measured on the clock a.
mixed_path <- function(t_max, shape = 1, rate = 1, clock = "exponential",
                       V = rgamma(1, shape, rate)) {
  ck <- mixed_clocks[[clock]]
  n  <- rpois(1, V * ck$a(t_max))
  ck$inv(sort(runif(n)) * ck$a(t_max))
}

# P(M_t <= n): negative binomial.
mixed_cdf <- function(n, t, shape, rate, clock) {
  pnbinom(n, size = shape, prob = rate / (rate + mixed_clocks[[clock]]$a(t)))
}

# Figure: paths | distribution of M_t | learning V from the path.
mixed_draw <- function(t_max, shape = 1, rate = 1, clock = "exponential",
                       n_paths = 20, n_sim = 5000) {
  a <- mixed_clocks[[clock]]$a
  paths <- replicate(n_sim, mixed_path(t_max, shape, rate, clock), simplify = FALSE)
  mean_fun <- function(t) shape / rate * a(t)

  plot_paths(head(paths, n_paths), t_max, mean_fun, ylab = expression(M[t]))

  plot_distribution(counts_at(paths, t_max),
                    function(n) mixed_cdf(n, t_max, shape, rate, clock),
                    main = paste("Points up to time", t_max),
                    xlab = expression(M[t]), theory = "negative binomial",
                    other = function(n) ppois(n, mean_fun(t_max)),
                    other_label = "Poisson, same mean")

  # Three paths whose V we know: does E(V | path so far) find it?
  V    <- qgamma(c(0.25, 0.6, 0.9), shape, rate)
  cols <- c(BLUE, ORANGE, AQUA)
  tt   <- seq(0, t_max, length.out = 400)
  est  <- sapply(V, function(v) {
    p <- mixed_path(t_max, clock = clock, V = v)
    (shape + count_at(p, tt)) / (rate + a(tt))
  })
  matplot(tt, est, type = "l", lty = 1, lwd = 1.8, col = cols,
          ylim = c(0, 1.25 * max(est, V)), main = "Learning the hidden V",
          xlab = "time t", ylab = "V")
  abline(h = V, col = cols, lty = 2)
  key("topright", c("estimate E(V | path)", "true V"), INK, lty = c(1, 2))
}
