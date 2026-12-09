# Chapter 7.5 - Gaussian random field. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
reach <- 0.08  # how far the dependence reaches (the size of the hills)
sd    <- 1     # standard deviation of the heights
n_sim <- 200   # number of simulations behind the other panels
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("7-spatial/7.5-gaussian-random-field/simulate.R")
set.seed(seed)
show_figure("7-spatial/7.5-gaussian-random-field/figure.png", function() {
  field_draw(reach, sd, n_sim)
})
