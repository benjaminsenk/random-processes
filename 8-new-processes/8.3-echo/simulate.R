# Chapter 8.3 - Echo process: the functions. Parameters are in run.R.

# Original points: Poisson with the given rate. A point at time t has an echo at
# time ratio * t with probability p, which has an echo at ratio^2 * t with
# probability p, and so on. Returns all points up to t_max, the number of the
# original (family), and the generation (0 = original).
echo_points <- function(rate, p, ratio, t_max) {
  s <- sort(runif(rpois(1, rate * t_max), 0, t_max))
  room <- floor(log(t_max / s) / log(ratio))     # echoes that fit before t_max
  wish <- if (p >= 1) Inf else rgeom(length(s), 1 - p)
  k <- pmin(room, wish)
  family <- rep(seq_along(s), k + 1)
  generation <- sequence(k + 1) - 1
  list(t = s[family] * ratio^generation, family = family, generation = generation)
}
echo_path <- function(rate, p, ratio, t_max) sort(echo_points(rate, p, ratio, t_max)$t)

# Number of points up to t: Polya-Aeppli distribution, P(N_t = n), n = 0..n_max.
echo_pmf <- function(n_max, t, rate, p, ratio) {
  q <- p / ratio
  c(exp(-rate * t), vapply(seq_len(n_max), function(n) {
    k <- seq_len(n)
    sum(exp(dpois(k, rate * t, log = TRUE) + lchoose(n - 1, k - 1) + k * log(1 - q) +
              if (q > 0) (n - k) * log(q) else ifelse(k == n, 0, -Inf)))
  }, numeric(1)))
}

echo_rate <- function(rate, p, ratio) rate / (1 - p / ratio)

# Variance / mean of the number of points in the window (a, x * a].
echo_dispersion <- function(x, p, ratio) {
  vapply(x, function(v) {
    k <- seq_len(max(1, floor(log(v) / log(ratio)) + 1))
    1 + 2 * sum((p / ratio)^k * pmax(v - ratio^k, 0)) / (v - 1)
  }, numeric(1))
}

# Number of points in the window (a, b]: P(count = n), n = 0..n_max. The families
# with at least j points there are Poisson with mean at_least[j] (see paper/echo).
echo_window_pmf <- function(n_max, a, b, rate, p, ratio) {
  q <- p / ratio
  j <- seq_len(n_max + 1)
  end <- b * ratio^(1 - j)
  at_least <- rate * p^(j - 1) *
    (pmax(end - a, 0) + q / (1 - q) * pmax(pmin(end, ratio * a) - a, 0))
  exactly <- at_least - c(at_least[-1], 0)
  pmf <- c(exp(-at_least[1]), numeric(n_max))
  for (n in seq_len(n_max)) {
    k <- seq_len(n)
    pmf[n + 1] <- sum(k * exactly[k] * pmf[n - k + 1]) / n
  }
  pmf
}

# Figure: families of echoes | number of points | is it Poisson?
echo_draw <- function(rate = 2, p = 0.9, ratio = 2, t_max = 20, n_sim = 5000) {
  e <- echo_points(rate, p, ratio, t_max)
  plot(e$t, e$family, log = "x", pch = 16, cex = ifelse(e$generation == 0, 1, 0.7),
       col = ifelse(e$generation == 0, BLUE, fade(BLUE, 0.45)), ylim = c(0, 1.15 * max(e$family)),
       main = "Every row: a point and its echoes", xlab = "time t (log scale)", ylab = "")
  first <- e$generation == 0
  last <- c(first[-1], TRUE)
  segments(e$t[first], e$family[first], e$t[last], e$family[last], col = fade(BLUE, 0.3))
  key("topleft", c("original", "echo"), c(BLUE, fade(BLUE, 0.45)), pch = 16, horiz = TRUE)

  paths <- replicate(n_sim, echo_path(rate, p, ratio, t_max), simplify = FALSE)
  x <- counts_at(paths, t_max)
  plot_distribution(x, pmf_cdf(echo_pmf(max(x) + 5, t_max, rate, p, ratio)), main = paste("Points up to time", t_max),
                    xlab = expression(N[t]), theory = "Polya-Aeppli",
                    other = function(n) ppois(n, echo_rate(rate, p, ratio) * t_max), other_label = "Poisson, same mean")

  # Windows (a, x * a], from very short ones to the whole range up to t_max.
  top <- ratio^3
  a <- t_max / top
  at <- exp(seq(log(1.15), log(top), length.out = 20))
  in_window <- sapply(at, function(v) counts_at(paths, a * v) - counts_at(paths, a))
  fine <- exp(seq(log(1.01), log(top), length.out = 300))
  theory <- echo_dispersion(fine, p, ratio)
  plot_compare(at, apply(in_window, 2, var) / colMeans(in_window), theory, x_theory = fine, log = "x",
               ylim = c(0.8, max(1.5, 1.35 * max(theory))), main = "Window (a, xa]: is it Poisson?",
               xlab = "x (log scale)", ylab = "variance / mean")
  abline(h = 1, lty = 2, col = GREY)
  abline(v = ratio, lty = 2, col = INK)
  key("bottomright", "x = ratio", INK, lty = 2)
}
