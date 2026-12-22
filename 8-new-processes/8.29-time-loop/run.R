# Chapter 8.29 - Time loop. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n      <- 25    # number of dangers in a day
q      <- 0.5   # probability that an unknown danger kills you
forget <- 0.05  # probability to forget a danger, each night
n_sim  <- 300   # number of simulations
seed   <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.29-time-loop/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.29-time-loop/figure.png", function() {
  loop_draw(n, q, forget, n_sim)
})
