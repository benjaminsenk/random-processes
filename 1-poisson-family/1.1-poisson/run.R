# Chapter 1.1 - Poisson process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
lambda  <- 2      # rate: average number of points per unit of time (> 0)
t_max   <- 10     # simulate on the time interval [0, t_max]
n_paths <- 20     # paths drawn in the left panel
n_sim   <- 5000   # simulations behind the middle panel
seed    <- 1      # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("1-poisson-family/1.1-poisson/simulate.R")
set.seed(seed)
show_figure("1-poisson-family/1.1-poisson/figure.png", function() {
  poisson_draw(lambda, t_max, n_paths, n_sim)
})
