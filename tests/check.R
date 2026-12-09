# Checks every simulation against the theory in its chapter.
#   Rscript tests/check.R
# Seeds are fixed, so the result is the same each time.

source("R/common.R")
for (f in list.files(pattern = "^simulate\\.R$", recursive = TRUE)) source(f)

failed <- 0
check <- function(name, ok, detail = "") {
  cat(if (ok) "  ok    " else "  FAIL  ", name, detail, "\n")
  if (!ok) failed <<- failed + 1
}
# Is the integer sample x distributed as cdf says? Spreading each value over its
# jump of the cdf turns x into a uniform sample exactly when cdf is right.
check_law <- function(name, x, cdf) {
  lo <- cdf(x - 1)
  u <- lo + runif(length(x)) * (cdf(x) - lo)
  p <- ks.test(u, "punif")$p.value
  check(name, p > 0.001, sprintf("(p = %.3f)", p))
}
paths_of <- function(f, n = 4000) lapply(seq_len(n), function(i) f())
set.seed(2026)

cat("1.1 Poisson\n")
p <- paths_of(function() poisson_path(1.5, 4))
check_law("N_4 is Poisson", counts_at(p, 4), function(n) ppois(n, 6))
check_law("increment on (1, 4] is Poisson", counts_at(p, 4) - counts_at(p, 1),
          function(n) ppois(n, 4.5))
r <- cor.test(counts_at(p, 1), counts_at(p, 4) - counts_at(p, 1))$p.value
check("increments are uncorrelated", r > 0.001, sprintf("(p = %.3f)", r))

cat("1.2 Random Poisson\n")
for (ck in names(mixed_clocks)) {
  p <- paths_of(function() mixed_path(2, 2, 1.5, ck))
  s <- counts_at(p, 1)
  a <- mixed_clocks[[ck]]$a
  check_law(paste0("M_1 is negative binomial, ", ck), s,
            function(n) mixed_cdf(n, 1, 2, 1.5, ck))
  check_law(paste0("M_2 given M_1, ", ck), counts_at(p, 2) - s,
            function(n) pnbinom(n, 2 + s, (1.5 + a(1)) / (1.5 + a(2))))
}

cat("2.1 Galton-Watson\n")
for (o in names(gw_offspring)) {
  Z <- gw_paths(20000, 8, 1.2, o, z0 = 2)
  z <- (mean(Z[, 9]) - 2 * 1.2^8) / (sd(Z[, 9]) / sqrt(20000))
  check(paste("mean of Z_8,", o), abs(z) < 3.5, sprintf("(z = %.2f)", z))
  e <- mean(Z[, 9] == 0)
  th <- gw_extinct_by(8, 1.2, o, z0 = 2)[9]
  z <- (e - th) / sqrt(th * (1 - th) / 20000)
  check(paste("P(extinct by 8),", o), abs(z) < 3.5, sprintf("(z = %.2f)", z))
}
check("extinction probability, geometric m = 2 is 1/2",
      abs(gw_extinction(2, "geometric") - 0.5) < 1e-6)
check("extinction probability, binary m = 1.5 is 1/3",
      abs(gw_extinction(1.5, "binary") - 1 / 3) < 1e-6)
check("subcritical dies out", gw_extinction(0.8) == 1)

cat("2.2 Yule\n")
p <- paths_of(function() yule_path(0.7, 4, 3))
s <- counts_at(p, 2, 3)
check_law("Y_2 is negative binomial", s, function(n) yule_cdf(n, 2, 0.7, 3))
check_law("Y_4 given Y_2", counts_at(p, 4, 3),
          function(n) pnbinom(n - s, s, exp(-0.7 * 2)))

cat("3.1 Pascal: equation (1.1) for every construction and clock\n")
for (ck in names(pascal_clocks)) for (mth in names(pascal_methods)) {
  clock <- pascal_clocks[[ck]]
  end <- clock$inv(3)
  mid <- clock$inv(1.2)
  p <- paths_of(function() pascal_methods[[mth]](clock, end))
  s <- counts_at(p, mid)
  check_law(sprintf("Pi_t, %s clock, %s", ck, mth), s,
            function(n) pnbinom(n, 1, exp(-1.2)))
  check_law(sprintf("Pi_T given past, %s clock, %s", ck, mth), counts_at(p, end) - s,
            function(n) pnbinom(n, s + 1, exp(1.2 - 3)))
}
p <- paths_of(function() pascal_path_yule(pascal_clocks$standard, 3), 8000)
rec <- pascal_record_counts(p, 1.5, 3)
for (j in 1:3) check_law(sprintf("%d-records are Poisson", j), rec[, j],
                         function(n) ppois(n, 1.5))
pv <- min(cor.test(rec[, 1], rec[, 2])$p.value, cor.test(rec[, 1], rec[, 3])$p.value,
          cor.test(rec[, 2], rec[, 3])$p.value)
check("record processes are uncorrelated", pv > 0.001, sprintf("(min p = %.3f)", pv))

cat(if (failed == 0) "\nAll checks passed.\n" else paste0("\n", failed, " check(s) FAILED.\n"))
if (failed > 0) quit(status = 1)
