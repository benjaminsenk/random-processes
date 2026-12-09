# Chapter 1.7 - Fractional Poisson process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
beta    <- 0.7   # between 0 and 1: smaller = longer pauses; 1 = Poisson process
lambda  <- 1     # rate parameter
t_max   <- 50    # time horizon
n_paths <- 20    # number of paths drawn
n_sim   <- 3000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("1-poisson-family/1.7-fractional-poisson/simulate.R")
set.seed(seed)
show_figure("1-poisson-family/1.7-fractional-poisson/figure.png", function() {
  fpp_draw(beta, lambda, t_max, n_paths, n_sim)
})
