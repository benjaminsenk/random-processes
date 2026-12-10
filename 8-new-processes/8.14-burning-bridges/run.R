# Chapter 8.14 - Burning bridges. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
p     <- 1     # chance that a bridge burns after you cross it
n_max <- 3000  # longest walk
n_sim <- 200   # number of walks
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.14-burning-bridges/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.14-burning-bridges/figure.png", function() {
  bridges_draw(p, n_max, n_sim)
})
