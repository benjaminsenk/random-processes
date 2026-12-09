# Chapter 7.6 - Parking process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
length <- 40   # length of the street, in cars
n_sim  <- 300  # number of simulations behind the other panels
seed   <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("7-spatial/7.6-parking/simulate.R")
set.seed(seed)
show_figure("7-spatial/7.6-parking/figure.png", function() {
  park_draw(length, n_sim)
})
