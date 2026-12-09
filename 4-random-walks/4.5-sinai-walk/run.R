# Chapter 4.5 - Sinai's walk. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
strength <- 1     # roughness of the landscape; 0 = simple random walk
n        <- 5000  # number of steps
n_paths  <- 6     # number of paths drawn
n_sim    <- 200   # number of simulations behind the other panels
seed     <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("4-random-walks/4.5-sinai-walk/simulate.R")
set.seed(seed)
show_figure("4-random-walks/4.5-sinai-walk/figure.png", function() {
  sinai_draw(strength, n, n_paths, n_sim)
})
