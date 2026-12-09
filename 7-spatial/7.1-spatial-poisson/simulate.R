# Chapter 7.1 - Spatial Poisson process: the functions. Parameters are in run.R.

# Points in the unit square (d = 2) or unit cube (d = 3): a Poisson number of
# them, each placed uniformly.
spois_points <- function(intensity, d) {
  n <- rpois(1, intensity)
  list(x = runif(n), y = runif(n), z = if (d == 3) runif(n))
}

# Figure: in the plane | in space | distance to the nearest neighbour.
spois_draw <- function(intensity = 200, n_sim = 100) {
  p <- spois_points(intensity, 2)
  empty_map(c(0, 1), c(0, 1), paste("Plane:", length(p$x), "points"))
  rect(0, 0, 1, 1, border = "#c8c8c8")
  points(p$x, p$y, pch = 16, col = BLUE, cex = 0.8)

  p <- spois_points(intensity, 3)
  to_screen <- empty_box(c(0, 1), c(0, 1), c(0, 1), paste("Space:", length(p$x), "points"))
  far <- order(p$y, decreasing = TRUE)     # draw far points first, smaller and lighter
  s <- to_screen(p$x[far], p$y[far], p$z[far])
  near <- 1 - p$y[far]
  points(s$x, s$y, pch = 16, cex = 0.5 + 0.8 * near, col = blues(100)[1 + floor(99 * near)])

  r <- unlist(replicate(n_sim, nearest_distances(spois_points(intensity, 2)), simplify = FALSE))
  plot_density(r, function(x) 2 * pi * intensity * x * exp(-pi * intensity * x^2),
               main = "Distance to the nearest neighbour (plane)", xlab = "distance", trim = c(0, 0.995))
}
