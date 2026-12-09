# Chapter 1.7 - Fractional Poisson process: the functions. Parameters: run.R.

# Waiting times with the Mittag-Leffler distribution, P(T > t) = E_beta(-lambda t^beta).
# For beta = 1 they are exponential.
fpp_waits <- function(n, beta, lambda = 1) {
  e <- rexp(n) * lambda^(-1 / beta)
  if (beta == 1) return(e)
  v <- runif(n)
  e * (sin(beta * pi) / tan(beta * pi * v) - cos(beta * pi))^(1 / beta)
}

fpp_path <- function(beta, lambda, t_max) {
  times <- numeric(0)
  now <- 0
  while (now <= t_max) {
    chunk <- now + cumsum(fpp_waits(50, beta, lambda))
    times <- c(times, chunk)
    now <- tail(chunk, 1)
  }
  times[times <= t_max]
}

fpp_mean <- function(t, beta, lambda) lambda * t^beta / gamma(1 + beta)

# Figure: paths | waiting times | expected value.
fpp_draw <- function(beta = 0.7, lambda = 1, t_max = 50, n_paths = 20, n_sim = 3000) {
  paths <- replicate(n_sim, fpp_path(beta, lambda, t_max), simplify = FALSE)
  plot_paths(head(paths, n_paths), t_max, function(t) fpp_mean(t, beta, lambda), ylab = expression(N[t]))

  w <- sort(fpp_waits(50000, beta, lambda))
  at <- 10^seq(-1, log10(w[49950]), length.out = 25)
  plot(at, 1 - findInterval(at, w) / 50000, log = "xy", pch = 15, col = fade(BLUE, 0.7), ylim = c(3e-4, 2),
       main = "P(waiting time > t), log scales", xlab = "t", ylab = "")
  tt <- 10^seq(-1, 8, length.out = 400)
  lines(tt, exp(-lambda * tt), col = GREY, lwd = 2)
  if (beta < 1) {
    far <- tt[lambda * tt^beta > 2]
    lines(far, far^(-beta) / (lambda * gamma(1 - beta)), col = ORANGE, lwd = 2.5)
  }
  key("bottomleft", c("simulated", if (beta < 1) "power law, for large t", "exponential"),
      c(fade(BLUE, 0.7), if (beta < 1) ORANGE, GREY), pch = c(15, if (beta < 1) NA, NA),
      lwd = c(NA, if (beta < 1) 2.5, 2))

  at <- seq(0, t_max, length.out = 11)
  fine <- seq(0, t_max, length.out = 200)
  plot_compare(at, sapply(at, function(t) mean(counts_at(paths, t))), fpp_mean(fine, beta, lambda),
               x_theory = fine, main = "Average number of points", xlab = "time t", ylab = expression(E(N[t])))
}
