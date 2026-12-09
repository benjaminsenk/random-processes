# Chapter 7.3 - Percolation: the functions. Parameters are in run.R.

# Neighbours of every site of an L x L grid. Sites are numbered column by column.
perc_neighbours <- function(L) {
  row <- rep(seq_len(L), L)
  col <- rep(seq_len(L), each = L)
  lapply(seq_len(L * L), function(i) {
    c(if (row[i] > 1) i - 1, if (row[i] < L) i + 1,
      if (col[i] > 1) i - L, if (col[i] < L) i + L)
  })
}

# Open the sites one by one in random order, joining clusters as we go. One sweep
# covers all values of p at once: site i is open at level p if u[i] <= p.
# Stops when all sites with u <= p_stop are open. Returns
#   cluster:  label of the cluster of each site (0 = closed)
#   largest:  size of the largest cluster after 1, 2, ... open sites
#   crossing: the p at which a cluster first connects top and bottom
perc_sweep <- function(L, nb = perc_neighbours(L), p_stop = 1) {
  n <- L * L
  u <- runif(n)
  sites <- order(u)[seq_len(sum(u <= p_stop))]
  parent <- seq_len(n)                  # following parents leads to the cluster's root
  size <- rep(1, n)
  top <- rep(seq_len(L) == 1, L)
  bottom <- rep(seq_len(L) == L, L)
  open <- logical(n)
  largest <- numeric(length(sites))
  best <- 0
  crossing <- Inf
  for (s in seq_along(sites)) {
    root <- i <- sites[s]
    open[i] <- TRUE
    for (j in nb[[i]]) if (open[j]) {
      while (parent[j] != j) j <- parent[j]
      if (j != root) {
        if (size[j] > size[root]) {     # hang the smaller cluster under the larger
          small <- root
          root <- j
        } else {
          small <- j
        }
        parent[small] <- root
        size[root] <- size[root] + size[small]
        top[root] <- top[root] || top[small]
        bottom[root] <- bottom[root] || bottom[small]
      }
    }
    best <- max(best, size[root])
    largest[s] <- best
    if (is.infinite(crossing) && top[root] && bottom[root]) crossing <- u[i]
  }
  cluster <- numeric(n)
  for (i in sites) {
    j <- i
    while (parent[j] != j) j <- parent[j]
    cluster[i] <- j
  }
  list(cluster = matrix(cluster, L), largest = largest, u = u, crossing = crossing)
}

perc_critical <- 0.5927

# Figure: one grid | probability of crossing | size of the largest cluster.
perc_draw <- function(p = 0.6, L = 60, n_sim = 60) {
  nb <- perc_neighbours(L)
  one <- perc_sweep(L, nb, p_stop = p)
  colour <- matrix(1, L, L)
  colour[one$cluster > 0] <- 2
  colour[one$cluster == as.numeric(names(which.max(table(one$cluster[one$cluster > 0]))))] <- 3
  if (!any(one$cluster > 0)) colour[] <- 1
  empty_map(c(0, 1), c(0, 1.08), if (is.finite(one$crossing)) "Open from top to bottom" else "No way through")
  z <- t(colour[L:1, ])
  image((seq_len(L) - 0.5) / L, (seq_len(L) - 0.5) / L, z, col = c("#f0f0f0", "#a8cbf5", BLUE),
        breaks = c(0.5, 1.5, 2.5, 3.5), add = TRUE)
  key("top", c("closed", "open", "largest cluster"), c("#d8d8d8", "#a8cbf5", BLUE), pch = 15, horiz = TRUE,
      x.intersp = 0.5)

  sweeps <- replicate(n_sim, perc_sweep(L, nb), simplify = FALSE)
  grid <- seq(0, 1, length.out = 201)
  crossing <- vapply(sweeps, `[[`, numeric(1), "crossing")
  panel <- function(y, main, ylab) {
    plot(grid, y, type = "s", col = BLUE, lwd = 2, ylim = c(0, 1.2), yaxt = "n", main = main,
         xlab = "p", ylab = ylab)
    axis(2, seq(0, 1, 0.2))
    abline(v = perc_critical, lty = 2, col = ORANGE, lwd = 2)
    abline(v = p, col = GREY)
    key("topleft", c("simulated", "critical point", "your p"), c(BLUE, ORANGE, GREY), lty = c(1, 2, 1),
        lwd = c(2, 2, 1))
  }
  panel(ecdf(crossing)(grid), "A way from top to bottom", "probability")
  share <- rowMeans(vapply(sweeps, function(s) {
    c(0, s$largest)[findInterval(grid, sort(s$u)) + 1] / L^2
  }, numeric(201)))
  panel(share, "Largest cluster", "share of all sites")
}
