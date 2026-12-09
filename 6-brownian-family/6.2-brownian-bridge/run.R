# Chapter 6.2 - Brownian bridge. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
a       <- 0     # value at time 0
b       <- 0     # value at time t_max
sigma   <- 1     # volatility
t_max   <- 1     # time horizon
n_paths <- 20    # number of paths drawn
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("6-brownian-family/6.2-brownian-bridge/simulate.R")
set.seed(seed)
show_figure("6-brownian-family/6.2-brownian-bridge/figure.png", function() {
  bridge_draw(a, b, sigma, t_max, n_paths, n_sim)
})
