# Chapter 1.3 - Inhomogeneous Poisson process: the functions. Parameters: run.R.

# The rate at time t, and its integral (the expected number of points up to t).
# If you replace the rate, replace the integral and the upper bound as well.
inhom_rate <- function(t, base, swing, period) base * (1 + swing * sin(2 * pi * t / period))
inhom_mean <- function(t, base, swing, period) {
  base * (t + swing * period / (2 * pi) * (1 - cos(2 * pi * t / period)))
}
inhom_bound <- function(base, swing) base * (1 + swing)

# Thinning: points at the highest rate, each with a random height below that
# rate. Keep the points that fall under the curve.
inhom_candidates <- function(base, swing, period, t_max) {
  top <- inhom_bound(base, swing)
  n <- rpois(1, top * t_max)
  t <- sort(runif(n, 0, t_max))
  height <- runif(n, 0, top)
  list(t = t, height = height, keep = height < inhom_rate(t, base, swing, period))
}

inhom_path <- function(base, swing, period, t_max) {
  cand <- inhom_candidates(base, swing, period, t_max)
  cand$t[cand$keep]
}

# Figure: thinning | paths | distribution of N_t.
inhom_draw <- function(base = 3, swing = 0.9, period = 5, t_max = 15, n_paths = 20,
                       n_sim = 5000) {
  cand <- inhom_candidates(base, swing, period, t_max)
  tt <- seq(0, t_max, length.out = 400)
  plot(tt, inhom_rate(tt, base, swing, period), type = "l", col = ORANGE, lwd = 2.5,
       ylim = c(0, 1.3 * inhom_bound(base, swing)), main = "Keep the points under the rate",
       xlab = "time t", ylab = "rate")
  points(cand$t, cand$height, pch = 16, col = ifelse(cand$keep, BLUE, fade(GREY, 0.6)))
  rug(cand$t[cand$keep], col = BLUE)
  key("top", c("rate", "kept", "thrown away"), c(ORANGE, BLUE, GREY), pch = c(NA, 16, 16),
      lwd = c(2.5, NA, NA), horiz = TRUE, x.intersp = 0.5)

  paths <- replicate(n_sim, inhom_path(base, swing, period, t_max), simplify = FALSE)
  plot_paths(head(paths, n_paths), t_max, function(t) inhom_mean(t, base, swing, period),
             ylab = expression(N[t]))

  plot_distribution(counts_at(paths, t_max),
                    function(n) ppois(n, inhom_mean(t_max, base, swing, period)),
                    main = paste("Points up to time", t_max), xlab = expression(N[t]),
                    theory = "Poisson")
}
