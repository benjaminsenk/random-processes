# Chapter 4.6 - Undo walk. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
undo    <- 0.5   # probability of pressing undo
n       <- 1000  # number of steps
n_paths <- 20    # number of paths drawn
n_sim   <- 3000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("4-random-walks/4.6-undo-walk/simulate.R")
set.seed(seed)
show_figure("4-random-walks/4.6-undo-walk/figure.png", function() {
  undo_draw(undo, n, n_paths, n_sim)
})
