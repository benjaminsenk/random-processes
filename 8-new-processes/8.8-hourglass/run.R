# Chapter 8.8 - Hourglass. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
rate  <- 1     # turns per unit of time
full  <- 2     # time that all the sand needs to run through
t_max <- 30    # time horizon of the left panel
n_sim <- 5000  # number of simulations
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.8-hourglass/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.8-hourglass/figure.png", function() {
  hourglass_draw(rate, full, t_max, n_sim)
})
