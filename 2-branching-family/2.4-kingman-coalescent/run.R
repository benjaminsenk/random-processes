# Chapter 2.4 - Kingman coalescent. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n       <- 20    # number of individuals today
n_paths <- 20    # paths drawn in the middle panel
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("2-branching-family/2.4-kingman-coalescent/simulate.R")
set.seed(seed)
show_figure("2-branching-family/2.4-kingman-coalescent/figure.png", function() {
  kingman_draw(n, n_paths, n_sim)
})
