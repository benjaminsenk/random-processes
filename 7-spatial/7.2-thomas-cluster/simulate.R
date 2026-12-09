# Chapter 7.2 - Thomas cluster process: the functions. Parameters are in run.R.

# Invisible parents (Poisson) on the unit square, each with a Poisson number of
# children, scattered around it with standard deviation spread. The square is
# glued at opposite sides (%% 1), so that children are not lost over the edge.
thomas_points <- function(parents, children, spread) {
  n <- rpois(1, parents)
  px <- runif(n)
  py <- runif(n)
  kids <- rpois(n, children)
  list(x = (rep(px, kids) + rnorm(sum(kids), 0, spread)) %% 1,
       y = (rep(py, kids) + rnorm(sum(kids), 0, spread)) %% 1, px = px, py = py)
}

# How many times more pairs at distance r than in a Poisson process.
thomas_pairs_theory <- function(r, parents, spread) {
  1 + exp(-r^2 / (4 * spread^2)) / (4 * pi * parents * spread^2)
}
thomas_pairs <- function(patterns, breaks, intensity) {
  counts <- rowSums(vapply(patterns, function(p) {
    if (length(p$x) < 2) return(numeric(length(breaks) - 1))
    D <- torus_distances(p$x, p$y)
    diff(findInterval(breaks, sort(D[is.finite(D)])))
  }, numeric(length(breaks) - 1)))
  counts / (length(patterns) * intensity^2 * pi * diff(breaks^2))
}

# Figure: one pattern | nearest neighbours | pairs at distance r.
thomas_draw <- function(parents = 15, children = 12, spread = 0.03, n_sim = 100) {
  intensity <- parents * children
  patterns <- replicate(n_sim, thomas_points(parents, children, spread), simplify = FALSE)
  p <- patterns[[1]]
  empty_map(c(0, 1), c(0, 1.08), "One pattern")
  rect(0, 0, 1, 1, border = "#c8c8c8")
  points(p$x, p$y, pch = 16, col = fade(BLUE, 0.8), cex = 0.8)
  points(p$px, p$py, pch = 4, col = ORANGE, lwd = 2)
  key("top", c("points", "invisible parents"), c(BLUE, ORANGE), pch = c(16, 4), horiz = TRUE)

  plot_density(unlist(lapply(patterns, nearest_distances)), NULL,
               main = "Distance to the nearest neighbour", xlab = "distance", trim = c(0, 0.99))
  curve(2 * pi * intensity * x * exp(-pi * intensity * x^2), add = TRUE, col = GREY, lwd = 2)
  key("right", "Poisson process", GREY, lwd = 2)

  breaks <- seq(0, min(0.4, 8 * spread), length.out = 21)
  mid <- (breaks[-1] + breaks[-21]) / 2
  observed <- mean(vapply(patterns, function(p) length(p$x), numeric(1)))
  plot_compare(mid, thomas_pairs(patterns, breaks, observed), thomas_pairs_theory(mid, parents, spread),
               main = "Pairs, compared with Poisson", xlab = "distance r", ylab = "g(r)",
               where = "topright")
  abline(h = 1, lty = 2, col = GREY)
}
