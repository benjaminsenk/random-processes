# Chapter 2.5 - Luria-Delbruck process: the functions. Parameters: run.R.

# One culture. Time is measured backwards from the end of the experiment. While
# the bacteria double and double again, most mutations happen near the end: a
# mutation has age t with density exp(-t). Returns the ages of all mutations.
ld_ages <- function(m) rexp(rpois(1, m))

# Today's number of descendants of mutations with these ages: Yule processes.
ld_sizes <- function(ages) ceiling(rexp(length(ages)) / -log1p(-exp(-ages)))

ld_mutants <- function(m) sum(ld_sizes(ld_ages(m)))

# P(k mutants), k = 0..n_max (recursion of Ma, Sandri and Sarkar).
ld_pmf <- function(n_max, m) {
  p <- c(exp(-m), numeric(n_max))
  for (n in seq_len(n_max)) p[n + 1] <- m / n * sum(p[1:n] / (n - 0:(n - 1) + 1))
  p
}

# Number of mutants over time in one culture: births of all clones together.
ld_births <- function(ages, max_size = 5000) {
  sort(unlist(lapply(ages, function(a) {
    b <- -a + c(0, cumsum(rexp(max_size, seq_len(max_size))))
    b[b <= 0]
  })))
}

# Figure: cultures | distribution | history of some cultures.
ld_draw <- function(m = 2, n_cultures = 50, n_sim = 5000) {
  x <- replicate(n_cultures, ld_mutants(m))
  plot(x, type = "h", lwd = 3, col = BLUE, main = "Mutants in each culture", xlab = "culture",
       ylab = "mutants", ylim = c(0, 1.1 * max(x)))
  abline(h = median(x), lty = 2, col = INK)
  key("topright", "median", INK, lty = 2)

  x <- replicate(n_sim, ld_mutants(m))
  top <- quantile(x, 0.9)
  x_low <- pmin(x, top + 1)               # everything above the top goes into one bar
  plot_distribution(x_low, function(n) ifelse(n > top, 1, pmf_cdf(ld_pmf(top + 1, m))(n)),
                    main = "Mutants (last bar: all larger values)", xlab = "mutants",
                    other = function(n) ppois(n, max(median(x), 0.1)), other_label = "if not inherited")

  hist <- lapply(1:20, function(i) ld_births(ld_ages(m)))
  hist <- hist[lengths(hist) > 0]
  plot(NULL, xlim = c(-8, 0), ylim = c(1, max(lengths(hist), 10)), log = "y", main = "How the mutants came about",
       xlab = "time before the end", ylab = "mutants (log scale)")
  for (h in hist) {
    lines(c(h, 0), c(seq_along(h), length(h)), type = "s", col = fade(BLUE, 0.6), lwd = 1.3)
    points(h[1], 1, pch = 16, col = BLUE)
  }
}
