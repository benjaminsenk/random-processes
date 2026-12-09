# Chapter 3.1 - Pascal process: the functions. Parameters are in run.R.
#
# A Pascal process is fixed by its clock h (continuous, strictly increasing,
# h(0) = 0):  Pi_T given the past up to t is negative binomial with success
# probability xi_t(T) = exp(h(t) - h(T)).

pascal_clocks <- list(
  standard  = list(h = function(t) t,        inv = function(u) u),
  log       = list(h = function(t) log1p(t), inv = function(u) expm1(u)),
  quadratic = list(h = function(t) t^2,      inv = function(u) sqrt(u))
)

# --- Three constructions of the same process. Each returns jump times. --------

# (A) Yule: jump at rate (Pi + 1) on the clock h, i.e. "Yule process minus 1".
pascal_path_yule <- function(clock, t_max) {
  times <- numeric(0)
  now <- 0
  while (now <= clock$h(t_max)) {
    chunk <- now + cumsum(rexp(100, rate = length(times) + 1:100))
    times <- c(times, chunk)
    now <- tail(chunk, 1)
  }
  clock$inv(times[times <= clock$h(t_max)])
}

# (B) Random Poisson: draw V ~ Exp(1) once, then run a rate-1 Poisson process
#     up to "time" V * (exp(h(t)) - 1).
pascal_path_poisson <- function(clock, t_max) {
  end <- expm1(clock$h(t_max))
  n <- rpois(1, rexp(1) * end)
  clock$inv(log1p(sort(runif(n)) * end))
}

# (C) Geometric sample: draw a geometric number of points, then scatter them
#     independently. (The optimal-selection example in the paper.)
pascal_path_sample <- function(clock, t_max) {
  p <- exp(-clock$h(t_max))
  n <- rgeom(1, p)
  # Distribution function of one point: F(t) = (e^h(t) - 1) / (e^h(t_max) - 1)
  clock$inv(sort(log1p(runif(n) * (1 / p - 1))))
}

pascal_methods <- list(Yule = pascal_path_yule,
                       "random Poisson" = pascal_path_poisson,
                       "geometric sample" = pascal_path_sample)

# --- Records ------------------------------------------------------------------

# Give every jump an independent random mark. Jump k is a "j-record" if its mark
# is the j-th largest so far. Returns that j for every jump.
pascal_record_ranks <- function(n) {
  x <- runif(n)
  vapply(seq_len(n), function(k) sum(x[seq_len(k)] >= x[k]), numeric(1))
}

# Number of 1-, 2-, 3-records in (t1, t2], for paths with at least 2 jumps by t1.
pascal_record_counts <- function(paths, t1, t2) {
  paths <- paths[counts_at(paths, t1) >= 2]
  counts <- lapply(paths, function(p) {
    r <- pascal_record_ranks(length(p))
    tabulate(r[p > t1 & p <= t2], nbins = 3)
  })
  matrix(as.numeric(unlist(counts)), ncol = 3, byrow = TRUE)
}

# Figure: paths | three constructions compared | record counts.
pascal_draw <- function(clock, t_max, t_record = t_max / 2, n_paths = 20,
                        n_sim = 5000) {
  if (is.character(clock)) clock <- pascal_clocks[[clock]]
  sims <- lapply(pascal_methods, function(path)
    replicate(n_sim, path(clock, t_max), simplify = FALSE))
  cols <- c(BLUE, ORANGE, AQUA)

  plot_paths(head(sims[[1]], n_paths), t_max, function(t) expm1(clock$h(t)),
             ylab = expression(Pi[t]))

  # Pi_t is geometric, so log P(Pi_t >= n) is a straight line in n.
  q <- 1 - exp(-clock$h(t_max))
  n_top <- max(3, ceiling(log(20 / n_sim) / log(q)))
  n <- unique(round(seq(0, n_top, length.out = 16)))
  plot(NULL, xlim = c(0, n_top), ylim = c(q^n_top / 2, 1), log = "y",
       xlab = "n", ylab = "", main = expression("Three recipes, one law:  P(" * Pi[t] >= n * ")"))
  lines(c(0, n_top), q^c(0, n_top), col = INK, lwd = 1.5)
  for (i in 1:3) {
    x <- counts_at(sims[[i]], t_max)
    tail_prob <- vapply(n, function(k) mean(x >= k), numeric(1))
    ok <- tail_prob > 0
    points(n[ok], tail_prob[ok], pch = c(1, 4, 2)[i], col = cols[i], lwd = 1.8, cex = 1.2)
  }
  key("topright", c(names(sims), "theory"), c(cols, INK), pch = c(1, 4, 2, NA),
      lwd = c(NA, NA, NA, 1.5))

  rec <- pascal_record_counts(sims[[1]], t_record, t_max)
  mu <- clock$h(t_max) - clock$h(t_record)
  k <- 0:max(qpois(0.995, mu), 2)
  theo <- dpois(k, mu)
  if (nrow(rec) < 50) {
    plot.new()
    title(sprintf("Too few paths with 2 points by time %g", t_record))
    return(invisible())
  }
  freq <- sapply(1:3, function(j) vapply(k, function(v) mean(rec[, j] == v), numeric(1)))
  plot(NULL, xlim = range(k) + c(-0.5, 0.5), ylim = c(0, 1.35 * max(freq, theo)),
       xlab = "number of j-records", ylab = "probability",
       main = sprintf("Records between t = %g and %g", t_record, t_max))
  for (j in 1:3) {
    left <- k - 0.39 + (j - 1) * 0.27
    rect(left, 0, left + 0.24, freq[, j], col = cols[j], border = NA)
  }
  segments(k - 0.43, theo, k + 0.43, theo, col = INK, lwd = 2)
  key("topright", c("1-records", "2-records", "3-records", "Poisson"), c(cols, INK),
      pch = c(15, 15, 15, NA), lwd = c(NA, NA, NA, 2), pt.cex = 1.3)
}
