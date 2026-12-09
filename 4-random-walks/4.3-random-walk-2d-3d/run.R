# Chapter 4.3 - Random walk in 2D and 3D. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n        <- 10000  # number of steps in the pictures
n_return <- 60     # the right panel follows walks for this many steps
n_sim    <- 4000   # number of simulations behind the other panels
seed     <- 1      # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("4-random-walks/4.3-random-walk-2d-3d/simulate.R")
set.seed(seed)
show_figure("4-random-walks/4.3-random-walk-2d-3d/figure.png", function() {
  walkd_draw(n, n_return, n_sim)
})
