# Chapter 8.2 - Yule process with random rate. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
shape   <- 1       # the birth rate is Gamma(shape, rate) distributed; shape = 1 is
                   #   exponential
rate    <- 1       # rate parameter of the Gamma distribution; also the time at which
                   #   the mean explodes
horizon <- 1.5     # time horizon, in multiples of the explosion time
n_paths <- 30      # number of paths drawn
n_sim   <- 100000  # number of simulations behind the other panels
seed    <- 1       # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.2-yule-random-rate/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.2-yule-random-rate/figure.png", function() {
  ryule_draw(shape, rate, horizon, n_paths, n_sim)
})
