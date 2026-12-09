# Chapter 9.6 - Daydream. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
drift <- 0.06  # how wrong the copies are (in radians)
n     <- 400   # number of sweeps
L     <- 100   # the canvas is L x L
n_sim <- 8     # number of simulations behind the other panels
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("9-bizarre-processes/9.6-daydream/simulate.R")
set.seed(seed)
show_figure("9-bizarre-processes/9.6-daydream/figure.png", function() {
  dream_draw(drift, n, L, n_sim)
})
