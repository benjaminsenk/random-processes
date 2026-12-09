# Chapter 7.3 - Percolation. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
p     <- 0.6  # probability that a site is open
L     <- 60   # the grid is L x L
n_sim <- 60   # number of grids behind the middle and right panels
seed  <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("7-spatial/7.3-percolation/simulate.R")
set.seed(seed)
show_figure("7-spatial/7.3-percolation/figure.png", function() {
  perc_draw(p, L, n_sim)
})
