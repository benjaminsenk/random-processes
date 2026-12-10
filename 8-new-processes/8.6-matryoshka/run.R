# Chapter 8.6 - Matryoshka walk. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
p       <- 0.9   # probability that step n copies step n/2
k       <- 10    # the walk has 2^k - 1 steps
n_paths <- 10    # paths in the left panel
n_sim   <- 2000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.6-matryoshka/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.6-matryoshka/figure.png", function() {
  matryoshka_draw(p, k, n_paths, n_sim)
})
