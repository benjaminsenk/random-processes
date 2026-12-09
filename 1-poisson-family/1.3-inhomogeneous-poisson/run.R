# Chapter 1.3 - Inhomogeneous Poisson process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
base    <- 3     # average rate
swing   <- 0.9   # how far the rate swings, from 0 (not at all) to 1
period  <- 5     # length of one cycle
t_max   <- 15    # time horizon
n_paths <- 20    # number of paths drawn
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("1-poisson-family/1.3-inhomogeneous-poisson/simulate.R")
set.seed(seed)
show_figure("1-poisson-family/1.3-inhomogeneous-poisson/figure.png", function() {
  inhom_draw(base, swing, period, t_max, n_paths, n_sim)
})
