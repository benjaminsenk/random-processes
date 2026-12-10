# Chapter 8.10 - Origami. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n     <- 8     # number of folds
n_sim <- 5000  # number of simulations
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.10-origami/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.10-origami/figure.png", function() {
  origami_draw(n, n_sim)
})
