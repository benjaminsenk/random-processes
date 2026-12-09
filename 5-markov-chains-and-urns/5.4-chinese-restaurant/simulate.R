# Chapter 5.4 - Chinese restaurant process: the functions. Parameters are in run.R.

# Table of each customer 1..n. Customer i opens a new table with probability
# theta / (theta + i - 1). Otherwise he joins the table of a random earlier customer.
crp_seating <- function(n, theta) {
  opens <- runif(n) < theta / (theta + seq_len(n) - 1)
  table_of <- numeric(n)
  for (i in seq_len(n)) {
    table_of[i] <- if (opens[i]) sum(opens[seq_len(i)]) else table_of[ceiling(runif(1) * (i - 1))]
  }
  table_of
}

# P(k tables) for k = 0..n: add the customers one by one.
crp_tables_pmf <- function(n, theta) {
  pmf <- 1
  for (i in seq_len(n)) {
    p <- theta / (theta + i - 1)
    pmf <- c(pmf * (1 - p), 0) + c(0, pmf * p)
  }
  pmf
}

# Figure: one evening | number of tables | its distribution.
crp_draw <- function(theta = 3, n = 200, n_paths = 20, n_sim = 5000) {
  seat <- crp_seating(n, theta)
  plot(seq_len(n), seat, pch = 16, cex = 0.7, col = BLUE, xlim = c(0, 1.12 * n),
       main = "One evening, with table sizes", xlab = "customer", ylab = "table")
  size <- tabulate(seat)
  text(n * 1.08, seq_along(size), size, cex = 0.75, col = INK)

  p <- theta / (theta + seq_len(n) - 1)
  open <- matrix(runif(n * n_sim) < p, n)
  tables <- apply(open[, seq_len(n_paths), drop = FALSE], 2, cumsum)
  plot_curves(seq_len(n), tables, mean = cumsum(p), main = "Occupied tables",
              xlab = "customers", ylab = "tables")

  plot_distribution(colSums(open), pmf_cdf(crp_tables_pmf(n, theta)),
                    main = paste("Tables after", n, "customers"), xlab = "tables")
}
