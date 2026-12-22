# Chapter 8.24 - Volleyball. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
a      <- 1 / 3  # probability that team A wins a rally when it serves
b      <- 1 / 3  # the same for team B
n_sets <- 8      # sets in the left panel
n_sim  <- 4000   # number of simulations
seed   <- 1      # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.24-volleyball/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.24-volleyball/figure.png", function() {
  volley_draw(a, b, n_sets, n_sim)
})
