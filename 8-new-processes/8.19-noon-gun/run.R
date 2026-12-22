# Chapter 8.19 - Noon gun. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n     <- 20    # number of people
error <- 1     # error when setting a clock, in minutes
days  <- 1000  # number of days
n_sim <- 300   # number of towns
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.19-noon-gun/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.19-noon-gun/figure.png", function() {
  town_draw(n, error, days, n_sim)
})
