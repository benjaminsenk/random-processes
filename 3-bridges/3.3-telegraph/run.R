# Chapter 3.3 - Telegraph process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
speed   <- 1      # speed
flips   <- 1      # rate of turning around
t_max   <- 5      # time horizon
n_paths <- 20     # number of paths drawn
n_sim   <- 10000  # number of simulations behind the other panels
seed    <- 1      # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("3-bridges/3.3-telegraph/simulate.R")
set.seed(seed)
show_figure("3-bridges/3.3-telegraph/figure.png", function() {
  tele_draw(speed, flips, t_max, n_paths, n_sim)
})
