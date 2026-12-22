# Chapter 8.31 - Songkran. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n     <- 41    # number of people in the left panel
n_sim <- 3000  # number of simulations
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.31-songkran/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.31-songkran/figure.png", function() {
  songkran_draw(n, n_sim)
})
