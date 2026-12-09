# Chapter 9.3 - Adrenaline walk. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
gain    <- 1.2   # factor by which steps get longer or shorter
n       <- 500   # number of steps
n_paths <- 20    # number of paths drawn
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("9-bizarre-processes/9.3-adrenaline-walk/simulate.R")
set.seed(seed)
show_figure("9-bizarre-processes/9.3-adrenaline-walk/figure.png", function() {
  adren_draw(gain, n, n_paths, n_sim)
})
