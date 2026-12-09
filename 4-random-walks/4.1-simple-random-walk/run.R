# Chapter 4.1 - Simple random walk. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n       <- 100   # number of steps
p       <- 0.5   # probability of a step up
n_paths <- 20    # number of paths drawn
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("4-random-walks/4.1-simple-random-walk/simulate.R")
set.seed(seed)
show_figure("4-random-walks/4.1-simple-random-walk/figure.png", function() {
  walk_draw(n, p, n_paths, n_sim)
})
