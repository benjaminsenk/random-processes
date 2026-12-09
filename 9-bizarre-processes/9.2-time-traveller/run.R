# Chapter 9.2 - Time traveller. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
trip  <- 0.05  # probability of travelling back in time
n     <- 400   # steps in the life of the traveller (left panel)
n_sim <- 4000  # number of simulations behind the other panels
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("9-bizarre-processes/9.2-time-traveller/simulate.R")
set.seed(seed)
show_figure("9-bizarre-processes/9.2-time-traveller/figure.png", function() {
  travel_draw(trip, n, n_sim)
})
