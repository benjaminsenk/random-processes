# Chapter 8.23 - Hungry fish. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n       <- 20    # number of fish
largest <- 10    # size of the largest fish; the smallest has size 1
n_sim   <- 5000  # number of ponds
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.23-hungry-fish/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.23-hungry-fish/figure.png", function() {
  fish_draw(n, largest, n_sim)
})
