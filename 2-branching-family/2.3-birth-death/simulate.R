# Chapter 2.3 - Birth-death process: the functions. Parameters are in run.R.

# One path: with k alive, wait Exp(k * (birth + death)), then a birth or a death.
bd_path <- function(birth, death, x0, t_max) {
  t <- 0
  k <- x0
  times <- 0
  sizes <- x0
  while (k > 0) {
    t <- t + rexp(1, k * (birth + death))
    if (t > t_max) break
    k <- if (runif(1) * (birth + death) < birth) k + 1 else k - 1
    times <- c(times, t)
    sizes <- c(sizes, k)
  }
  list(t = times, x = sizes)
}

# One individual at time 0. Its family is extinct at time t with probability a;
# otherwise its size is geometric on 1, 2, ... with ratio b.
bd_ab <- function(t, birth, death) {
  if (abs(birth - death) < 1e-9) {
    a <- birth * t / (1 + birth * t)
    return(list(a = a, b = a))
  }
  e <- exp((birth - death) * t)
  list(a = death * (e - 1) / (birth * e - death), b = birth * (e - 1) / (birth * e - death))
}

# P(X_t = n) for n = 0..n_max: x0 independent families added up.
bd_pmf <- function(n_max, t, birth, death, x0) {
  ab <- bd_ab(t, birth, death)
  one <- c(ab$a, (1 - ab$a) * (1 - ab$b) * ab$b^(seq_len(n_max) - 1))
  out <- c(1, numeric(n_max))
  for (i in seq_len(x0)) out <- convolve(out, rev(one), type = "open")[seq_len(n_max + 1)]
  out
}

# Figure: paths | extinction over time | distribution of X_t.
bd_draw <- function(birth = 1, death = 0.8, x0 = 3, t_max = 6, n_paths = 30, n_sim = 3000) {
  paths <- replicate(n_sim, bd_path(birth, death, x0, t_max), simplify = FALSE)
  plot_steps(head(paths, n_paths), t_max, function(t) x0 * exp((birth - death) * t),
             ylab = expression(X[t]))

  tt <- seq(0, t_max, length.out = 13)
  fine <- seq(0, t_max, length.out = 200)
  plot_compare(tt, sapply(tt, function(t) mean(steps_at(paths, t) == 0)),
               bd_ab(fine, birth, death)$a^x0, x_theory = fine, ylim = c(0, 1.3),
               main = "Extinct by time t", xlab = "time t", ylab = "probability")

  x <- steps_at(paths, t_max)
  plot_distribution(x, pmf_cdf(bd_pmf(max(x) + 100, t_max, birth, death, x0)),
                    main = paste("Population at time", t_max), xlab = expression(X[t]))
}
