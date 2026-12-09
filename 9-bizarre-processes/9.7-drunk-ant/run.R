# Chapter 9.7 - Drunk ant. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
mistakes <- 0.001  # probability of turning the wrong way
n        <- 15000  # number of steps
n_paths  <- 8      # number of paths drawn
seed     <- 1      # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("9-bizarre-processes/9.7-drunk-ant/simulate.R")
set.seed(seed)
show_figure("9-bizarre-processes/9.7-drunk-ant/figure.png", function() {
  ant_draw(mistakes, n, n_paths)
})
