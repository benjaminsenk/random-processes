# Chapter 7.1 - Spatial Poisson process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
intensity <- 200  # mean number of points
n_sim     <- 100  # number of simulations behind the other panels
seed      <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("7-spatial/7.1-spatial-poisson/simulate.R")
set.seed(seed)
show_figure("7-spatial/7.1-spatial-poisson/figure.png", function() {
  spois_draw(intensity, n_sim)
})
