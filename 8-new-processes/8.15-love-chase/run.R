# Chapter 8.15 - Love chase. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n     <- 60    # number of people
t_max <- 15    # duration of the chase
n_sim <- 1000  # number of simulations
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.15-love-chase/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.15-love-chase/figure.png", function() {
  love_draw(n, t_max, n_sim)
})
