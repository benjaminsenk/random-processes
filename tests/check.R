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
# The same for a continuous sample, and a check of an average.
check_continuous <- function(name, x, cdf) {
  p <- suppressWarnings(ks.test(x, cdf)$p.value)
  check(name, p > 0.001, sprintf("(p = %.3f)", p))
}
check_mean <- function(name, x, mu) {
  z <- (mean(x) - mu) / (sd(x) / sqrt(length(x)))
  check(name, abs(z) < 3.5, sprintf("(z = %.2f)", z))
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

cat("1.3 Inhomogeneous Poisson\n")
p <- paths_of(function() inhom_path(2, 0.8, 3, 5))
check_law("N_2 is Poisson", counts_at(p, 2), function(n) ppois(n, inhom_mean(2, 2, 0.8, 3)))
check_law("increment on (2, 5] is Poisson", counts_at(p, 5) - counts_at(p, 2),
          function(n) ppois(n, inhom_mean(5, 2, 0.8, 3) - inhom_mean(2, 2, 0.8, 3)))

cat("1.4 Compound Poisson\n")
for (j in names(compound_jumps)) {
  x <- steps_at(paths_of(function() compound_path(1.5, 2, j, 2)), 2)
  check_mean(paste("P(no jump),", j), x == 0, exp(-3))
  check_continuous(paste("X_2 given a jump,", j), x[x != 0], function(q) {
    n <- 1:40
    colSums(dpois(n, 3) * t(sapply(n, function(k) compound_jumps[[j]]$psum(q, k, 2)))) / (1 - exp(-3))
  })
}

cat("1.5 Renewal\n")
for (sh in c(0.5, 5)) {
  p <- paths_of(function() renewal_times(sh, 1, 30))
  check_law(paste("N_10, shape", sh), counts_at(p, 10), function(n) renewal_cdf(n, 10, sh, 1))
  check_mean(paste("E(N_10), shape", sh), counts_at(p, 10), renewal_mean(10, sh, 1))
  gap <- vapply(p, function(q) diff(tail(c(0, q), 2)), numeric(1))
  check_continuous(paste("interval around t = 30 is length-biased, shape", sh), gap,
                   function(x) pgamma(x, sh + 1, sh))
}

cat("1.6 Hawkes\n")
p <- paths_of(function() hawkes_path(0.5, 0.6, 2, 10))
check_mean("E(N_10)", counts_at(p, 10), hawkes_mean(10, 0.5, 0.6, 2))
# Time change: measured by the integrated rate, the points are Poisson with rate 1.
q <- hawkes_path(0.5, 0.6, 2, 4000)
total <- function(t) 0.5 * t + 0.6 * sum(1 - exp(-2 * (t - q[q < t])))
gaps <- diff(c(0, vapply(q, total, numeric(1))))
check_continuous("integrated rate between points is Exp(1)", gaps, pexp)

cat("2.3 Birth-death\n")
for (d in c(0.5, 1)) {
  x <- steps_at(paths_of(function() bd_path(1, d, 2, 2)), 2)
  check_law(paste("X_2, death rate", d), x, pmf_cdf(bd_pmf(max(x) + 50, 2, 1, d, 2)))
}

cat("2.4 Kingman coalescent\n")
check_continuous("age of the common ancestor", replicate(4000, max(kingman_times(10))),
                 function(t) kingman_cdf(t, 10))
check_continuous("age in a full tree", replicate(1000, max(kingman_tree(10)$height)),
                 function(t) kingman_cdf(t, 10))

cat("3.2 Branching Brownian motion\n")
r <- lapply(1:3000, function(i) bbm_run(1, 3, 0.3)[[10]][, 2])
check_law("number of particles is Yule", lengths(r), function(n) yule_cdf(n, 3, 1))
check_mean("particles above 1", vapply(r, function(x) sum(x > 1), numeric(1)),
           exp(3) * pnorm(-1 / sqrt(3)))

cat("4.1 Simple random walk\n")
for (pr in c(0.5, 0.6)) {
  X <- walk_paths(10000, 40, pr)
  check_law(paste("S_40, p =", pr), (X[41, ] + 40) / 2, function(k) pbinom(k, 40, pr))
  check_mean(paste("returned by step 40, p =", pr), apply(X[-1, ] == 0, 2, any),
             walk_return(20, pr)[20])
}

cat("4.2 Gambler's ruin\n")
for (pr in c(0.5, 0.45)) {
  g <- ruin_games(rep(6, 10000), 10, pr)
  check_mean(paste("P(win), p =", pr), g$won, ruin_win_prob(6, 10, pr))
  check_mean(paste("length of game, p =", pr), g$time, ruin_mean_time(6, 10, pr))
}

cat("4.3 Random walk in 2D and 3D\n")
for (d in 1:3) check_mean(sprintf("returned by step 30, %dD", d),
                          walkd_first_return(10000, 30, d) <= 30, walkd_return(15, d)[15])
check("3D walk: return probability tends to 0.3405",   # error about 0.29 / sqrt(steps)
      abs(walkd_return(150, 3)[150] - 0.3405) < 0.018)

cat("5.1 Markov chain\n")
X <- mc_paths(20000, 6, mc_examples$weather)
check("distribution at step 6",
      chisq.test(tabulate(X[7, ], 3), p = mc_distribution(6, mc_examples$weather)[7, ])$p.value > 0.001)
check("stationary distribution",
      max(abs(mc_stationary(mc_examples$weather) - mc_distribution(200, mc_examples$weather)[201, ])) < 1e-8)

cat("5.2 Ehrenfest urn\n")
E <- replicate(5000, ehrenfest_path(41, 10, 9))
check_mean("mean at step 5", E[6, ], ehrenfest_mean(5, 10, 9))
check_law("average of steps 40 and 41 is binomial", E[cbind(40 + rbinom(5000, 1, 0.5) + 1, 1:5000)],
          function(k) pbinom(k, 10, 0.5))

cat("5.3 Polya urn\n")
K <- polya_paths(5000, 30, 2, 3, 2)
check_law("red draws are beta-binomial", K[31, ], pmf_cdf(polya_pmf(30, 2, 3, 2)))
check_mean("draw 30 is red", K[31, ] - K[30, ], 2 / 5)

cat("5.4 Chinese restaurant\n")
seats <- lapply(1:4000, function(i) crp_seating(50, 2))
check_law("number of tables", vapply(seats, max, numeric(1)), pmf_cdf(crp_tables_pmf(50, 2)))
check_mean("customers 1 and 50 sit together", vapply(seats, function(s) s[1] == s[50], TRUE), 1 / 3)

cat("5.5 M/M/1 queue\n")
p <- paths_of(function() queue_path(0.5, 1, 100))
check("never negative", all(vapply(p, function(q) min(q$x), numeric(1)) >= 0))
check_law("customers at time 100", steps_at(p, 100), function(k) pgeom(k, 0.5))
check_continuous("time in the shop", replicate(2000, tail(queue_times(80, 0.5, 1), 1)),
                 function(x) pexp(x, 0.5))

cat("5.6 SIR epidemic\n")
x <- vapply(1:4000, function(i) 30 - tail(sir_path(30, 2, 1.5, 1)$S, 1), numeric(1))
pmf <- sir_total_pmf(30, 2, 1.5, 1)
check("probabilities add up to 1", abs(sum(pmf) - 1) < 1e-9)
check_law("total infected", x, pmf_cdf(pmf))

cat("6.1 Brownian motion\n")
X <- bm_paths(4000, 2, 0.5, 1.5, 50)
check_continuous("B_2 is normal", X[51, ], function(x) pnorm(x, 1, 1.5 * sqrt(2)))
check_continuous("maximum", bm_maximum(X, 2 / 50, 1.5), function(x) bm_max_cdf(x, 2, 0.5, 1.5))

cat("6.2 Brownian bridge\n")
X <- bridge_paths(4000, 1, 2, 3, 0.8, 60)
check("starts and ends in the right place", max(abs(X[1, ] - 1), abs(X[61, ] - 2)) < 1e-9)
check_continuous("value at time 1", X[21, ], function(x) pnorm(x, 4 / 3, 0.8 * sqrt(2 / 3)))
check_continuous("maximum", bridge_maximum(X, 3 / 60, 0.8), function(m) bridge_max_cdf(m, 1, 2, 3, 0.8))

cat("6.3 Geometric Brownian motion\n")
check_continuous("log S_4 is normal", log(gbm_paths(4000, 50, 0.1, 0.3, 4, 40)[41, ]),
                 function(x) pnorm(x, log(50) + (0.1 - 0.045) * 4, 0.6))

cat("6.4 Ornstein-Uhlenbeck\n")
X <- ou_paths(4000, 3, 1, 0.7, 1.2, 4, 40)
check_continuous("X_4 is normal", X[41, ], function(x) pnorm(x, ou_mean(4, 3, 1, 0.7), ou_sd(4, 0.7, 1.2)))
check_mean("covariance of X_2 and X_4",
           (X[21, ] - ou_mean(2, 3, 1, 0.7)) * (X[41, ] - ou_mean(4, 3, 1, 0.7)),
           exp(-1.4) * ou_sd(2, 0.7, 1.2)^2)

cat("6.5 Cox-Ingersoll-Ross\n")
X <- cir_paths(4000, 2, 1, 0.8, 0.9, 2, 20)
check_continuous("X_2, in 20 steps", X[21, ], function(x) cir_cdf(x, 2, 2, 1, 0.8, 0.9))
check_mean("E(X_2)", X[21, ], 1 + exp(-1.6))
# Against the equation itself, dX = pull (level - X) dt + sigma sqrt(X) dB:
x <- cir_step(rep(2, 100000), 1e-3, 1, 0.8, 0.9)
check_mean("drift over a short time", x - 2, -0.8 * 1e-3)
check("variance over a short time", abs(var(x) / (0.81 * 2 * 1e-3) - 1) < 0.02)

cat("6.6 Fractional Brownian motion\n")
for (h in c(0.3, 0.8)) {
  X <- fbm_paths(4000, h, 2, 40)
  check_continuous(paste("X_2 is normal, H =", h), X[40, ], function(x) pnorm(x, 0, 2^h))
  check_mean(paste("covariance of X_1 and X_2, H =", h), X[20, ] * X[40, ], fbm_covariance(1, 2, h))
}

cat("6.7 Stable Levy\n")
check_continuous("alpha = 1 is Cauchy", stable_numbers(4000, 1), pcauchy)
check_continuous("alpha = 2 is normal", stable_numbers(4000, 2), function(x) pnorm(x, 0, sqrt(2)))
for (s in c(0.5, 2)) check_mean(paste("characteristic function, alpha = 1.5, s =", s),
                                cos(s * stable_numbers(20000, 1.5)), exp(-s^1.5))
check_mean("path: characteristic function of X_3", cos(0.7 * stable_paths(4000, 1.3, 3, 20)[21, ]),
           exp(-3 * 0.7^1.3))

cat("7.1 Spatial Poisson\n")
pts <- lapply(1:3000, function(i) spois_points(50, 3))
check_law("points in a small box", vapply(pts, function(p) sum(p$x < 0.5 & p$y > 0.6 & p$z < 0.3), numeric(1)),
          function(n) ppois(n, 50 * 0.5 * 0.4 * 0.3))
near <- vapply(1:1500, function(i) nearest_distances(spois_points(100, 2))[1], numeric(1))
check_continuous("nearest neighbour", near, function(r) 1 - exp(-pi * 100 * r^2))

cat("7.2 Thomas cluster\n")
pts <- lapply(1:600, function(i) thomas_points(15, 8, 0.04))
check_mean("number of points", vapply(pts, function(p) length(p$x), numeric(1)), 120)
br <- c(0, 0.04, 0.08, 0.12)
fine <- seq(0, 0.12, length.out = 1201)
w <- 2 * pi * fine * thomas_pairs_theory(fine, 15, 0.04)
th <- vapply(1:3, function(i) mean(w[fine >= br[i] & fine <= br[i + 1]]) * 0.04, numeric(1)) / (pi * diff(br^2))
check("pairs at small distances", max(abs(thomas_pairs(pts, br, 120) / th - 1)) < 0.1)

cat("7.3 Percolation\n")
cr <- replicate(5000, perc_sweep(2)$crossing)
check_continuous("2 x 2 grid: crossing probability is 2p^2 - p^4", cr, function(p) 2 * p^2 - p^4)
g <- perc_sweep(30, p_stop = 0.55)
nb <- perc_neighbours(30)
same <- vapply(seq_along(nb), function(i) {
  open_nb <- nb[[i]][g$u[nb[[i]]] <= 0.55]
  g$u[i] > 0.55 || all(g$cluster[open_nb] == g$cluster[i])
}, TRUE)
check("open neighbours share a cluster", all(same))
check("largest cluster has the right size", max(tabulate(g$cluster[g$cluster > 0])) == tail(g$largest, 1))

cat("7.4 Ising\n")
ms <- vapply(c(1.8, 2), function(tp) {
  G <- matrix(1, 32, 32)
  for (s in 1:200) G <- ising_sweep(G, tp)
  mean(replicate(500, { G <<- ising_sweep(G, tp); mean(G) }))
}, numeric(1))
check("magnetisation below the critical point", max(abs(ms - ising_magnetisation(c(1.8, 2)))) < 0.02,
      sprintf("(%.3f, %.3f)", ms[1], ms[2]))
# Very hot: neighbours barely interact, and their correlation is about tanh(1/T).
G <- ising_random(64)
co <- replicate(400, { G <<- ising_sweep(G, 20); mean(G * G[c(64, 1:63), ]) })
check("neighbour correlation at high temperature", abs(mean(co[-(1:20)]) - 0.05) < 0.005,
      sprintf("(%.4f)", mean(co[-(1:20)])))

cat("7.5 Gaussian random field\n")
f <- replicate(2000, { Z <- field_simulate(20, 0.15, 2); Z[c(1, 4)] })
check_continuous("value at a point is normal", f[1, ], function(x) pnorm(x, 0, 2))
check_mean("covariance at distance 3/20", f[1, ] * f[2, ], field_covariance(0.15, 0.15, 2))

cat("1.7 Fractional Poisson\n")
check_continuous("waiting times, beta = 1/2", fpp_waits(5000, 0.5, 1),
                 function(t) 1 - 2 * exp(t + pnorm(-sqrt(2 * t), log.p = TRUE)))
p <- paths_of(function() fpp_path(0.7, 1.5, 10))
check_mean("E(N_3)", counts_at(p, 3), fpp_mean(3, 0.7, 1.5))
check_mean("E(N_10)", counts_at(p, 10), fpp_mean(10, 0.7, 1.5))

cat("2.5 Luria-Delbruck\n")
x <- replicate(5000, ld_mutants(1.5))
check_law("number of mutants", pmin(x, 60), function(n) ifelse(n >= 60, 1, pmf_cdf(ld_pmf(60, 1.5))(n)))
x <- vapply(1:3000, function(i) length(ld_births(1)), numeric(1))
check_law("a clone of age 1 is Yule", x, function(n) yule_cdf(n, 1, 1))

cat("3.3 Telegraph\n")
end <- vapply(paths_of(function() tele_path(2, 0.8, 2)), function(p) tail(p$x, 1), numeric(1))
edge <- abs(end) > 4 - 1e-9
check_mean("no turn at all", edge, exp(-1.6))
grid <- seq(-4, 4, length.out = 4001)
cum <- cumsum(tele_density(grid, 2, 2, 0.8)) * (grid[2] - grid[1])
check("density adds up to 1", abs(cum[4001] + exp(-1.6) - 1) < 1e-3)
check_continuous("position, given a turn", end[!edge], approxfun(grid, cum / cum[4001], rule = 2))
check_mean("variance", end^2, tele_variance(2, 2, 0.8))

cat("4.4 Elephant random walk\n")
for (m in c(0.3, 0.9)) {
  S <- elephant_paths(8000, 60, m)
  check_mean(paste("E(S_60^2), memory", m), S[61, ]^2, elephant_variance(60, m)[60])
  # Against the definition: pick one earlier step, and repeat or reverse it.
  direct <- replicate(4000, {
    s <- sample(c(-1, 1), 1)
    for (k in 1:11) s <- c(s, s[sample.int(k, 1)] * if (runif(1) < m) 1 else -1)
    sum(s)
  })
  check_mean(paste("E(S_12^2) by the definition, memory", m), direct^2, elephant_variance(12, m)[12])
}

cat("4.5 Sinai's walk\n")
p <- sinai_environment(21, 0.8)
won <- vapply(1:200, function(i) {           # from site 0 (column 11), until site 1 or 21
  X <- sinai_paths(matrix(c(rep(0.5, 600), p, rep(0.5, 600)), 10, 1221, byrow = TRUE), 600)
  mean(apply(X, 2, function(x) {
    hit <- which(abs(x) == 10)
    if (length(hit)) x[hit[1]] > 0 else NA
  }), na.rm = TRUE)
}, numeric(1))
check_mean("right end before left end", won[is.finite(won)], sinai_reach_right(p, 11))

cat("4.6 Undo walk\n")
for (q in c(0.3, 0.5, 0.7)) {
  X <- undo_paths(4000, 50, q)$X[51, ]
  check_law(paste("X_50, undo =", q), X, function(x) undo_cdf(x, 50, q))
}
r <- 0.3 / 0.7                                 # long run: two-sided geometric
z <- (1 - sqrt(1 - r^2)) / r
check("long-run law, undo = 0.7", abs(undo_cdf(0, 1000, 0.7) - undo_cdf(-1, 1000, 0.7) - (1 - r) / sqrt(1 - r^2)) < 1e-6 &&
        abs((undo_cdf(2, 1000, 0.7) - undo_cdf(1, 1000, 0.7)) * sqrt(1 - r^2) / (1 - r) - z^2) < 1e-6)

cat("5.7 Random Fibonacci\n")
l <- fib_logs(200, 3000, 0.5)
g <- exp(mean((l[3000, ] - l[500, ]) / 2500, na.rm = TRUE))
check("Viswanath's constant", abs(g - fib_viswanath) < 0.003, sprintf("(%.4f)", g))
check("always plus: Fibonacci numbers", max(abs(exp(fib_logs(1, 10, 1)[, 1]) - c(1, 1, 2, 3, 5, 8, 13, 21, 34, 55))) < 1e-6)

cat("7.6 Parking\n")
th <- park_mean(30)
for (l in c(2.5, 8)) check_mean(paste("cars on a street of length", l),
                                replicate(5000, length(park_street(l))), th$M[which.min(abs(th$x - l))])
check("Renyi's constant", abs((th$M[length(th$M)] - th$M[length(th$M) - 2000]) / 10 - park_constant) < 1e-3)
check_continuous("gaps on a long street", diff(park_street(5000)) - 1,
                 Vectorize(function(x) integrate(park_gap_density, 0, min(max(x, 0), 1))$value))
x <- park_street(50)
check("no overlaps, no room left", all(diff(x) >= 1) && all(diff(c(-1, x, 50)) < 2))

cat("7.7 Sandpile\n")
g <- sand_random(12, 1000)
one <- matrix(0, 12, 12)
for (j in rep(seq_along(g), g)) {
  one[j] <- one[j] + 1
  one <- sand_settle(one)$Z
}
check("the order of the grains does not matter", all(one == sand_settle(g)$Z))
a <- sand_avalanches(12, 20000)$size
blocks <- colMeans(matrix(a, 500))
check_mean("mean avalanche size (Dhar)", blocks, sand_mean_size(12))

cat("8.1 Habit process\n")
w <- habit_waits(200000, 2, 0.6)
check_continuous("waiting times are exponential", w[seq(1, 200000, by = 40)], function(x) pexp(x, 2))
check("correlation of neighbours", abs(cor(w[-1], w[-200000]) - 0.6) < 0.02)
x <- counts_at(paths_of(function() habit_path(1, 0.6, 2000), 2000), 2000)
check("long-run variance / mean", abs(var(x) / 2000 / habit_dispersion(0.6) - 1) < 0.12, sprintf("(%.2f)", var(x) / 2000))

cat("8.2 Yule with random rate\n")
for (sh in c(1, 2.5)) check_law(paste("Y_0.8, shape", sh), pmin(ryule_at(4000, 0.8, sh, 2), 500),
                                function(n) ifelse(n >= 500, 1, ifelse(n < 1, 0, 1 - ryule_tail(pmax(n, 0), 0.8, sh, 2))))
check_law("Y_0.8 from full paths", pmin(1 + vapply(1:3000, function(i) length(ryule_path(0.8, 1, 2)), numeric(1)), 500),
          function(n) ifelse(n >= 500, 1, 1 - ryule_tail(n, 0.8, 1, 2)))

cat("8.3 Echo process\n")
for (q in c(0.5, 1)) {
  p <- paths_of(function() echo_path(1.5, q, 2, 9), 5000)
  x <- counts_at(p, 9)
  check_law(paste("N_9 is Polya-Aeppli, p =", q), x, pmf_cdf(echo_pmf(max(x) + 20, 9, 1.5, q, 2)))
  w <- counts_at(p, 8) - counts_at(p, 4)
  check_law(paste("window (4, 8] is Poisson, p =", q), w, function(n) ppois(n, 4 * echo_rate(1.5, q, 2)))
  pr <- cor.test(counts_at(p, 5) - counts_at(p, 4), counts_at(p, 8) - counts_at(p, 5))$p.value
  check(paste("no correlation inside (4, 8], p =", q), pr > 0.001, sprintf("(p = %.3f)", pr))
  w <- counts_at(p, 9) - counts_at(p, 1.5)
  check(paste("variance / mean in (1.5, 9], p =", q), abs(var(w) / mean(w) / echo_dispersion(6, q, 2) - 1) < 0.08)
}

p <- paths_of(function() echo_path(1.5, 0.9, 2, 9), 5000)
for (a in c(0, 1, 3)) {
  w <- counts_at(p, 9) - counts_at(p, a)
  check_law(sprintf("window (%g, 9], exact law", a), w, pmf_cdf(echo_window_pmf(max(w) + 5, a, 9, 1.5, 0.9, 2)))
}

cat("8.4 Evolving Galton-Watson\n")
runs <- lapply(1:8000, function(i) evo_run(0.8, 0.3, 12)$size)
alive <- vapply(runs, function(s) s[13] > 0, TRUE)
check_mean("alive in generation 12", alive, evo_survival(0.8, 0.3, 12)[13])
check_mean("mean of generation 3", vapply(runs, `[`, numeric(1), 4), evo_mean(3, 0.8, 0.3))
check("no mutation: ordinary Galton-Watson",
      max(abs(evo_survival(0.9, 0, 10) - (1 - gw_extinct_by(10, 0.9)))) < 1e-9)

cat("8.5 Coral process\n")
A <- vapply(1:20, function(i) mean((coral_points(1000, 0)$arrival * 2 * sqrt(0:999))[501:1000]), numeric(1))
check_mean("no pull: distance to the nearest of n random points", A, 1)
p <- coral_points(500, 0.8)
check("landed at 1/5 of the distance", max(abs(sqrt(p$dx^2 + p$dy^2) - 0.2 * p$arrival)) < 1e-9)

cat("8.6 Matryoshka walk\n")
for (q in c(0.4, 0.9)) {
  X <- matryoshka_walk(127, q, 4000)
  cdf <- pmf_cdf(matryoshka_pmf(7, q))
  check_law(paste("position after 127 steps, p =", q), (X[128, ] + 127) / 2, cdf)
  check_mean(paste("variance after 90 steps, p =", q), X[91, ]^2, matryoshka_var(90, q))
}
pmf <- matryoshka_pmf(7, 0.8)
check("variance agrees with the exact distribution", abs(sum(seq(-127, 127, 2)^2 * pmf) / matryoshka_var(127, 0.8) - 1) < 1e-9)
check("p above 0.707: variance grows like n^(2 + 2 log2 p)",
      abs(log2(matryoshka_var(2^13 - 1, 0.9) / matryoshka_var(2^12 - 1, 0.9)) - (2 + 2 * log2(0.9))) < 0.01)

cat("8.7 Bloodhound\n")
foxes <- lapply(1:10, function(i) fox_walk(8))
check("no nose: the exact mean is the number of steps of the fox",
      all(vapply(foxes, function(f) abs(hunt_mean(f, 0) / f$n - 1) < 1e-8, TRUE)))
f <- foxes[[1]]
V <- replicate(3000, tabulate(hunt(f, 0), max(f$id)))
v <- tabulate(f$id, max(f$id))
check_mean("visits of the hound to the place the fox liked most", V[which.max(v), ], max(v))
check_mean("half a nose: simulation and exact mean", replicate(3000, length(hunt(f, 0.5)) - 1), hunt_mean(f, 0.5))
erase <- function(p) { out <- integer(0); for (s in p) out <- c(if (s %in% out) out[seq_len(match(s, out) - 1)] else out, s); out }
check("perfect nose: the loop erasure of the fox's path",
      all(vapply(foxes, function(f) identical(as.integer(hunt(f, 1)), as.integer(erase(f$id))), TRUE)))

cat("8.8 Hourglass\n")
for (r in c(0.5, 3)) {
  x <- replicate(4000, hourglass_at(hourglass_run(r, 2, 40), 40, 2))
  check_mean(paste("top is empty, rate", r), x == 0, hourglass_empty(r, 2))
  check_continuous(paste("otherwise uniform, rate", r), x[x > 0], punif)
}

cat("8.9 Moth\n")
for (a in c(30, 88, 140)) {
  end <- replicate(4000, log(Mod(moth_path(10, a, 50, 0.3)[11])))
  check_mean(paste("drift at", a, "degrees"), end / 10, moth_drift(a, 50, 0.3))
}
check("totally drunk: no drift at all", abs(moth_drift(20, 1000, 0.3)) < 1e-12)

cat("8.10 Origami\n")
s <- replicate(4000, { o <- origami(6); c(length(o$crease) - 2, o$length[7]) })
check_mean("creases after 6 folds", s[1, ], origami_creases(6))
check_mean("length after 6 folds", s[2, ], 0.75^6)
o <- origami(7)
x <- (seq_len(20000) - 0.5) / 20000 * o$length[8]
check("no paper is lost", abs(mean(layers(o, x)) * o$length[8] - 1) < 0.01)
check("in half: 2^n - 1 creases", length(origami(8, half = TRUE)$crease) - 2 == 255)

cat("8.11 Sunflower\n")
s <- sunflower(800, 20, 3)
check("no new colours", all(s$colour <= 20))
check("one parent: no randomness", identical(sunflower(500, 20, 1)$colour, sunflower(500, 20, 1)$colour))
co <- replicate(20, c(rim_colours(sunflower(1500, 30)$colour, 1500), rim_colours(cactus(6000, 30), 6000, 30)))
check("more colours survive than on a cactus", mean(co[1, ]) > 2 * mean(co[2, ]))
m <- sunflower(1020, 20, 3, 0.1)$colour
check_mean("new colours", m[21:1020] == 21:1020, 0.1)

cat("8.12 Drunk planet\n")
p <- planet_look(rep(-0.7, 40000), rep(0.6, 40000))
v2 <- p$vr^2 + p$vt^2
check("energy is right everywhere", max(abs(v2 / 2 - 1 / p$r + 0.7)) < 1e-6)
check_mean("mean of speed squared is -2 x energy", v2, 1.4)
check_mean("a kick adds kick^2 on average", ((p$vt + 0.3 * rnorm(40000))^2 + (p$vr + 0.3 * rnorm(40000))^2) / 2 - v2 / 2, 0.09)
life <- planet_life(1500, 0.02, 10000)
for (q in c(0.25, 0.5, 0.75)) check_mean(paste("life, quantile", q), life <= planet_mean_life(0.02) / qgamma(1 - q, 2), q)

cat("8.13 Monkey with a backspace key\n")
for (b in c(0.3, 0.4)) check_mean(paste("ever writes the word, b =", b), is.finite(monkey_keys(20000, 2, 3, b, 2000)), monkey_prob(2, 3, b))
for (b in c(0.6, 0.8)) check_mean(paste("mean number of keys, b =", b), monkey_keys(4000, 2, 3, b, 50000), monkey_mean(2, 3, b))
check("certain from one half on", all(abs(monkey_prob(4, 5, c(0.5, 0.7)) - 1) < 1e-9) && monkey_prob(4, 5, 0.499) < 0.99)
check("best share is about 1/2 + 1/(4m)", abs(monkey_best(50, 26) - 0.505) < 0.0002)
check_mean("a single monkey agrees", replicate(1500, monkey_path(2, 3, 0.7)$keys), monkey_mean(2, 3, 0.7))

cat("8.14 Burning bridges\n")
w <- lapply(1:400, function(i) bridges_walk(1, 1500))
end <- vapply(w, function(v) if (v$trapped) abs(v$x[v$steps + 1]) + abs(v$y[v$steps + 1]) else NA_real_, 1)
check("all bridges burn: trapped only at home", sum(!is.na(end)) > 5 && all(end == 0, na.rm = TRUE))
e <- w[[1]]
n <- length(e$x)
check("no bridge is crossed twice", !anyDuplicated(paste(e$x[-1] + e$x[-n], e$y[-1] + e$y[-n])))
check("no bridge burns: every step is one long", all(abs(diff(bridges_walk(0, 500)$x)) + abs(diff(bridges_walk(0, 500)$y)) <= 2) && !bridges_walk(0, 500)$trapped)

cat("8.15 Love chase\n")
l <- replicate(4000, { l <- love_loops(love_choose(20)); c(l$loops, sum(l$on)) })
check_mean("number of loops", l[1, ], love_mean_loops(20))
check_mean("people in loops", l[2, ], love_mean_people(20))
f <- love_choose(12)
x <- runif(12)
y <- runif(12)
r <- love_run(f, x, y, 400)
check("everybody ends in the centre of the loop", max(abs(tail(r$x, 1) - love_end(f, x)), abs(tail(r$y, 1) - love_end(f, y))) < 1e-6)

cat("8.16 Spider\n")
w <- spider_web(600, 4)
on_web <- function(i) {   # is the end of thread i really on an older thread?
  j <- seq_len(i - 1)
  d <- sqrt((w$A[j, 1] - w$A[i, 1])^2 + (w$A[j, 2] - w$A[i, 2])^2) + sqrt((w$B[j, 1] - w$A[i, 1])^2 + (w$B[j, 2] - w$A[i, 2])^2)
  min(abs(d - w$length[j])) < 1e-9
}
check("threads start on older threads", all(vapply(5:604, on_web, TRUE)))
check("never leaves the frame", all(abs(w$A) + 0 <= 1 + 1e-9, abs(w$B) <= 1 + 1e-9))
first <- replicate(4000, spider_web(1, 4)$length[5])
# two places on a square with side sqrt(2): same, next or opposite side
u <- matrix(runif(2e5), ncol = 2)
check_mean("length of the first thread", first, sqrt(2) * mean(c(abs(u[, 1] - u[, 2]), sqrt(u[, 1]^2 + u[, 2]^2), sqrt(u[, 1]^2 + u[, 2]^2), sqrt(1 + (u[, 1] - u[, 2])^2))))

cat("8.17 Drunk sailors\n")
check("top-heavy 1: mean time is n / stagger^2", abs(sailors_mean_time(7, 1, 1.5) / (7 / 2.25) - 1) < 1e-3)
for (h in c(0.8, 1, 2)) check_mean(paste("mean time until it capsizes, top-heavy", h), sailors_capsize(800, 4, h, 1, 300, 0.002), sailors_mean_time(4, h))
end <- replicate(400, { s <- sailors_ship(9, 0.5, 1, 1.5); tail(s$tilt, 1) })
check_mean("variance of the tilt of a whole ship", end^2, (1 - exp(-1.5)) / 9)

cat("8.18 Zeno's drunk tortoise\n")
D <- zeno_distances(30, 2, 1.5, 100, 20000)
check_mean("mean distance in the long run", D[31, ], zeno_mean(2, 1.5))
R <- matrix(rexp(20000 * 30), 20000)             # squared length / 2
prod_law <- 1.5^2 / 2 * exp(as.vector(log(2 * R) %*% (2^-(1:30))))
check("the law is the infinite product", suppressWarnings(ks.test(D[31, ], prod_law)$p.value) > 0.001)
check("the start is forgotten", { set.seed(5); a <- zeno_distances(30, 1, 1, 1e6); set.seed(5); b <- zeno_distances(30, 1, 1, 1e-6); abs(a[31] / b[31] - 1) < 1e-6 })
z <- replicate(2000, { l <- zeno_chase(12, 2, 1.5, 3, 5)$looks; sqrt(sum((l[14, ] - l[13, ])^2)) })
check_mean("a whole chase agrees", z, zeno_mean(2, 1.5))

cat("8.19 Noon gun\n")
s <- replicate(3000, { X <- town_clocks(6, 2, 25); c(X[26, 2], X[26, 2] - X[26, 3], town_clocks(6, 2, 25, TRUE)[26, 2]) })
check_mean("error, nobody knows", s[1, ]^2, town_error(25, 6, 2)^2)
check_mean("difference of two clocks", s[2, ]^2, town_difference(25, 6, 2)^2)
check_mean("error, one person knows", s[3, ]^2, town_error(25, 6, 2, TRUE)^2)
check("limits", abs(town_error(1e5, 6, 2, TRUE) - 2 * sqrt(5)) < 1e-9 && abs(town_difference(1e5, 6, 2) - 2 * sqrt(2) * 5 / 2) < 1e-9)

cat("8.20 Drunk die\n")
d <- die_roll(8, 40000)
check("sides stay different", all(d$top != d$north, d$top != d$east, d$north != d$east, d$top + d$north != 7, d$top + d$east != 7, d$north + d$east != 7))
for (n in 2:3) check_mean(paste("first number again after", n, "rolls"), d$top[n + 1, ] == 1, die_same(n))
check_mean("the next number is 3.5 on average, after a 6", d$top[8, d$top[7, ] == 6], 3.5)
check_mean("variance of the sum of 8 numbers", (colSums(d$top[2:9, ]) - 28)^2, die_sum_var(8))
home <- d$x[9, ] == 0 & d$y[9, ] == 0
p <- die_home(8)
check("12 positions at home", sum(p > 0) == 12 && length(unique(paste(d$top[9, home], d$north[9, home], d$east[9, home]))) == 12)
check_mean("position at home as at the start", (d$top[9, ] == 1 & d$north[9, ] == 2)[home], p[1])
check("in the long run all 12 are equally likely", max(abs(die_home(80)[1:12] - 1 / 12)) < 0.001)

cat("8.21 Worn-out Galton board\n")
b <- replicate(6000, worn_board(6, 7, 0.4)$bin)
check_law("the first ball is binomial", b[1, ], function(q) pbinom(q, 7, 0.5))
check_law("the sixth ball is binomial", b[6, ], function(q) pbinom(q, 7, 0.5))
check_mean("two balls in the same bin", b[2, ] == b[5, ], worn_same_bin(7, 0.4))
check("hard pegs: the usual board", abs(worn_same_bin(7, 1e12) - sum(dbinom(0:7, 7, 0.5)^2)) < 1e-9)
w <- worn_board(50, 5, 1)
check("no ball is lost", all(rowSums(w$left + w$right) == 50))

cat("8.22 Earworm\n")
check_mean("goes on as before", replicate(5000, earworm_repeats(5, 0.3)), earworm_same(5, 0.3))
same <- function(f) replicate(5000, { x <- f(12, 3, 0.4); c(sum(x[4:12] == x[1:9]), length(unique(x)), sum(x[3:12] == x[1:10])) })
u <- same(earworm)
v <- same(earworm_markov)
for (i in 1:3) check(paste("learned or born with it, statistic", i), abs(t.test(u[i, ], v[i, ])$statistic) < 4)

cat("8.23 Hungry fish\n")
size <- c(1, 2, 3, 6)
r <- replicate(6000, unlist(fish_pond(size)[c("last", "meals")]))
for (i in c(1, 4)) check_mean(paste("fish", i, "is the last one"), r[1, ] == i, size[i] / 12)
check_mean("meals of the last fish, any sizes", r[2, ], fish_meals(4))
hunt <- function(size) {                          # the largest always hunts the smallest
  id <- seq_along(size)
  while (length(size) > 1) {
    o <- order(size)
    id <- id[o]
    size <- size[o]
    m <- length(size)
    if (runif(1) < size[1] / (size[1] + size[m])) id[m] <- id[1]
    size[m] <- size[1] + size[m]
    size <- size[-1]
    id <- id[-1]
  }
  id
}
check_mean("the way they meet does not matter", replicate(6000, hunt(size)) == 2, 2 / 12)

cat("8.24 Volleyball\n")
won <- function(p) p[nrow(p), 1] > p[nrow(p), 2]
check("server at 24:24 wins with 1 / (3 - 2s)", all(abs(sapply(c(0.1, 0.5, 0.8), function(s) volley_deuce(s, s) - 1 / (3 - 2 * s))) < 1e-12))
e <- replicate(4000, { p <- volley_set(0.4, 0.25, start = c(24, 24), a_serves = FALSE); c(won(p), nrow(p) - 1) })
check_mean("different teams from 24:24", e[1, ], volley_deuce(0.4, 0.25, FALSE))
check_mean("length after 24:24", replicate(4000, nrow(volley_set(0.3, 0.3, start = c(24, 24))) - 1), 2 / 0.3)
check_mean("a whole set", replicate(4000, won(volley_set(0.4, 0.33))), volley_win(0.4, 0.33))
d <- replicate(3000, { p <- volley_set(1 / 3, 1 / 3, to = 300); p[401, 1] - p[401, 2] })
check_mean("variance of the difference per rally", d^2 / 400, 0.5 * (1 + 2 / 3 / 400 * 1.5))

cat("8.25 Fire, water, grass\n")
b <- replicate(4000, { s <- types_battle(c(2, 5, 4), 40); c(prod(s[min(41, nrow(s)), ]), 0) })[1, ]
check_mean("mean product after 40 meetings", b, types_product(40, c(2, 5, 4)))
w <- replicate(3000, which.max({ s <- types_battle(c(2, 5, 4)); s[nrow(s), ] }))
p <- types_win(c(2, 5, 4))
for (i in 1:3) check_mean(paste("winner", i), w == i, p[i])
check("two fire creatures against 10 and 10", abs(sum(types_win(c(2, 10, 10))) - 1) < 1e-9 && which.max(types_win(c(2, 10, 10))) == 1)

cat("8.26 Ljubljana dragon\n")
dragons <- lapply(1:30, function(i) dragon_turns(sample(c(-1, 1), 9, TRUE)))
check("tail to head is exactly the root of the length", all(vapply(dragons, function(t) abs(Mod(tail(dragon_path(t), 1)) - sqrt(512)) < 1e-9, TRUE)))
check("no way is used twice", all(vapply(dragons, function(t) { z <- dragon_path(t); m <- round(2 * (z[-1] + z[-length(z)]) / 2 * 2); !anyDuplicated(paste(Re(m), Im(m))) }, TRUE)))
check("mistakes do not change the mean square (exact)", all(sapply(c(0.01, 0.2, 0.5, 0.9), function(p) abs(dragon_mean_square(dragons[[1]], p) - 512)) < 1e-6))
for (p in c(0.05, 0.3)) check_mean(paste("mean square, simulated, mistakes", p), replicate(4000, Mod(tail(dragon_path(dragon_snap(dragons[[2]], p)), 1))^2), 512)

cat("8.27 River of seven names\n")
r <- rivers(4000, 40, 0.2, 0.3)
ups <- colSums(r$below[1:40, ] & !r$below[2:41, ])
check("mean number of names", abs(mean(ups) + 1 - rivers_names(40, 0.2, 0.3)) < 0.25)
r <- rivers(6000, 600, 0, 1)
check("no karst: 1 / sqrt(pi m) rivers per place", abs(rivers_left(r)[601] / 6000 * sqrt(pi * 600) - 1) < 0.08)
check("rivers never part again", all(apply(r$id, 1, function(i) length(unique(i))) == cummin(rivers_left(r))))
r <- rivers(8, 4000, 0.3, 0.2)
check("in the end there is one river", rivers_left(r)[4001] == 1)

cat("8.28 Shonen hero\n")
for (s in c(1e-9, 1e9)) check("share of victories does not depend on the start", abs(mean(hero_story(1e5, 1.5, 2, s)$win) - hero_wins(1.5, 2)) < 0.003)
check("nor on how the fights are decided", abs(mean(hero_story(1e5, 1.5, 2, k = 5)$win) - hero_wins(1.5, 2)) < 0.003)
check("growth of the power", abs(tail(hero_story(1e5, 1.5, 2)$hero, 1) / 1e5 / hero_growth(1.5, 2) - 1) < 0.01)

cat("8.29 Time loop\n")
check_mean("perfect memory", replicate(4000, time_loop(8, 0.3)$days), loop_days(8, 0.3))
check("at most n + 1 days", all(replicate(300, time_loop(8, 0.3)$days) <= 9))
check_mean("no memory", replicate(3000, time_loop(8, 0.3, 1, 1e5)$days), 0.7^-8)
k <- time_loop(300, 0.5, 0.1, 6000)$knew
check("you never know more than (1 - f) / f", abs(mean(k[-(1:100)]) - 9) < 0.5)
x <- time_loop(40, 0.5, 0.1, 3000)
check("bound for getting free", loop_bound(40, 0.5, 0.1) < 1e-7 && !x$free)

cat("8.30 Crossing a street in Hanoi\n")
s <- replicate(3000, { s <- street(3, 0.7, 200); b <- start_lanes(s, 1.2); c(start_tourist(s, 1.2) + 3.6, b[3] + 1.2) })
check_mean("waits for a free street", s[1, ], time_tourist(3, 0.7, 1.2))
check_mean("lane by lane", s[2, ], time_lanes(3, 0.7, 1.2))
x <- street(4, 0.8, 500)
a <- start_tourist(x, 1)
check("the way is really free", all(vapply(1:4, function(j) !any(x[[j]] > a + j - 1 + 1e-9 & x[[j]] < a + j - 1e-9), TRUE)))

cat("8.31 Songkran\n")
check("odd number: somebody stays dry", all(replicate(400, any(songkran_buckets(sample(c(3, 5, 7, 9, 21), 1)) == 0))))
b <- replicate(4000, songkran_buckets(4, FALSE)[1])
for (k in 0:2) check_mean(paste("circle of 4, buckets:", k), b == k, c(0.25, 0.5, 0.25)[k + 1])
check_mean("large circle, dry", replicate(1500, songkran_buckets(50, FALSE)[7]) == 0, 0.25)
check("never more than 5 buckets", max(replicate(100, songkran_buckets(200))) <= 5)
check("3 people: always a winner", all(replicate(100, tail(songkran_game(3), 1)) == 1))

cat("8.32 Amidakuji\n")
check("nobody ends at the same place", all(replicate(200, !anyDuplicated(amida(9, 30)$place[31, ]))))
e <- replicate(6000, amida(6, 14)$place[15, 2])
p <- amida_prob(6, 14, 2)
for (j in c(1, 2, 5)) check_mean(paste("second person ends at line", j), e == j, p[j])
check("probabilities add up", abs(sum(p) - 1) < 1e-12 && abs(amida_prob(6, 0, 2)[2] - 1) < 1e-12)
check("many rungs are fair", max(abs(amida_prob(8, 1000) - 1 / 8)) < 1e-6)

cat("8.33 Red envelopes\n")
X <- envelopes(40000, 6, 60)
check("no money is lost", max(abs(rowSums(X) - 60)) < 1e-9 && min(X) >= 0)
s <- envelope_sd(6, 60)
for (k in c(1, 4, 6)) {
  check_mean(paste("mean of person", k), X[, k], 10)
  check_mean(paste("variance of person", k), (X[, k] - 10)^2, s[k]^2)
}
check("the spread grows, the last two are alike", all(diff(s)[1:4] > 0) && abs(s[5] - s[6]) < 1e-9)

cat("8.34 Ikat\n")
S <- replicate(20000, ikat_shift(21, 1.5)[c(6, 21)])
check_mean("contrast after 5 threads", cos(2 * pi * S[1, ] / 15), ikat_contrast(5, 15, 1.5))
check_mean("contrast after 20 threads", cos(2 * pi * S[2, ] / 30), ikat_contrast(20, 30, 1.5))
check("no slip: the design", identical(ikat_cloth(30, 30, 12, 0), t(vapply(1:30, function(i) ikat_design(i, 1:30, 12), numeric(30)))))

cat("8.35 Archipelago\n")
f <- replicate(150, { f <- landscape(128, 5); c(mean(f^2), euler_number(f > 1), euler_number(f > -0.5)) })
check_mean("variance 1", f[1, ], 1)
s <- landscape_slope(128, 5)
check("islands minus lakes, level 1", abs(mean(f[2, ]) / euler_mean(1, s) - 1) < 0.06)
check("islands minus lakes, level -0.5", abs(mean(f[3, ]) / euler_mean(-0.5, s) - 1) < 0.08)
m <- matrix(FALSE, 20, 20)
m[3:8, 3:8] <- TRUE
m[5:6, 5:6] <- FALSE
m[12:14, 12:14] <- TRUE
check("two islands, one lake", euler_number(m) == 1 && count_pieces(m) == 2 && count_pieces(!m, TRUE) == 2)

cat("8.36 Kolam\n")
k <- lapply(c(5, 15, 25, 40), function(b) kolam_grow(6, 5, 0, b))
check("counted with a finger", all(vapply(k, function(k) kolam_trace(6, 5, k$bridges) == tail(k$lines, 1), TRUE)))
k <- replicate(50, { k <- kolam_grow(7, 6, 1); c(tail(k$lines, 1), nrow(k$bridges)) })
check("careful: always one line, after wh - 1 bridges", all(k[1, ] == 1, k[2, ] == 41))
check("3 x 3 dots: 192 kolams with one line", abs(10^kolam_single(3, 3) - 192) < 1e-6)
r <- replicate(20000, { b <- kolam_bridges(2, 3)[runif(7) < 0.5, , drop = FALSE]; nrow(b) == 5 && kolam_trace(2, 3, b) == 1 })
check_mean("one line by chance, 2 x 3 dots", r, 10^kolam_single(2, 3) / 2^7)

cat("9.1 Procrastinator\n")
for (e in c(0.7, 2)) {
  p <- paths_of(function() procr_path(e, 1.5, 60))
  check_continuous(paste("time left at t = 60, eagerness", e), vapply(p, procr_left, numeric(1), t = 60),
                   function(x) pgamma(x, e + 1, 1 / 1.5))
  check_continuous(paste("time left when work is done, eagerness", e), vapply(p, `[[`, numeric(1), "before_30"),
                   function(x) pgamma(x, e, 1 / 1.5))
}
check_mean("work per unit of time",
           vapply(p, function(q) length(q$done), numeric(1)) + 1 - vapply(p, procr_left, numeric(1), t = 60) / 1.5, 60 / 1.5)
# Against the definition, in tiny time steps:
left <- rep(1, 2000)
for (s in 1:8000) {
  work <- runif(2000) < pmin(1, 2 / left * 0.002)
  left <- pmax(left - 0.002, 1e-6) + work * rexp(2000, 1)
}
check_continuous("step by step, from the definition", left, function(x) pgamma(x, 3, 1))

cat("9.2 Time traveller\n")
w <- travel_run(5000, 150, 0.1)
check_law("date", w$date, function(x) pnbinom(x, 2, 0.1))
check_law("position", w$position, function(x) travel_cdf(x, 0.1))

cat("9.3 Adrenaline walk\n")
a <- adren_steps(5000, 41, 1.3)
check_law("length of step 41", (a$power[41, ] + 40) / 2, function(k) pbinom(k, 40, 0.5))
check("rule: longer after the same direction, shorter after a turn",
      max(abs(abs(a$step[2:41, 1] / a$step[1:40, 1]) -
                  ifelse(sign(a$step[2:41, 1]) == sign(a$step[1:40, 1]), 1.3, 1 / 1.3))) < 1e-9)

cat("9.4 Snake\n")
h <- snake_head(200000, 1 / 3)
size <- snake_lengths(h)
for (k in c(3, 8, 15)) {
  blocks <- colMeans(matrix(size[-1] > k, 2000))
  check_mean(paste("P(length >", k, ") counts self-avoiding walks"), blocks, snake_tail(k))
}
cells <- paste(h[, 1], h[, 2])
check("the body never overlaps, and one cell more would",
      all(vapply(sample(1000:200000, 500), function(i) {
        b <- cells[(i - size[i] + 1):i]
        !anyDuplicated(b) && cells[i - size[i]] %in% b
      }, TRUE)))

cat("9.5 Galaxy\n")
count <- function(b, x) replicate(4000, {
  d <- galaxy_stars(60, 0.9, 1.3, 0.4)$d
  sum(d > b & d <= x * b)
})
x <- count(0.5, 1.3)
check_law("stars in a thin ring are Poisson", x, function(n) ppois(n, 60 / (1 - 0.9 / 1.69) * 0.25 * 0.69))
x <- count(0.4, 2.2)
check("variance / mean in a wide ring", abs(var(x) / mean(x) / galaxy_dispersion(2.2, 0.9, 1.3) - 1) < 0.09)

x <- replicate(3000, {
  s <- galaxy_stars(60, 0.95, 1.15, 2 * pi / 5)
  sum(s$a %% (2 * pi) < 2 * pi / 5 & s$d > 1.15^-5)
})
check_law("stars in a long slice are Poisson", x,
          function(n) ppois(n, 60 / (1 - 0.95 / 1.15^2) * (1 - 1.15^-10) / 5))

cat("9.6 Daydream\n")
v <- replicate(400, {
  H <- dream_canvas(20, 60, 0.2)
  mean(cos(H - H[c(2:20, 1), ]))
})
check_mean("similarity of neighbours", v, dream_correlation(20, 60, 0.2)[2, 1])

cat("9.7 Drunk ant\n")
a <- ant_run(13000, 0)
check("sober: highway of period 104, shift (2, 2)",
      all(abs(diff(a$x[12000:13000], 104)) == 2) && all(abs(diff(a$y[12000:13000], 104)) == 2))
x <- replicate(1500, { a <- ant_run(200, 0.5, 501); a$x[201]^2 + a$y[201]^2 })
check_mean("half of all turns wrong: mean square distance is n", x, 200)

cat(if (failed == 0) "\nAll checks passed.\n" else paste0("\n", failed, " check(s) FAILED.\n"))
if (failed > 0) quit(status = 1)
