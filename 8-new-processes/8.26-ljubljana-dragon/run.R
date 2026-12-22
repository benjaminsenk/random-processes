# Chapter 8.26 - Ljubljana dragon. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n     <- 11    # number of folds
wrong <- 0.02  # share of creases that open to the wrong side
n_sim <- 1000  # number of dragons
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.26-ljubljana-dragon/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.26-ljubljana-dragon/figure.png", function() {
  dragon_draw(n, wrong, n_sim)
})
