# Chapter 6.1 - Brownian motion. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
drift   <- 0     # average movement per unit of time
sigma   <- 1     # volatility
t_max   <- 1     # time horizon
n_paths <- 20    # number of paths drawn
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("6-brownian-family/6.1-brownian-motion/simulate.R")
set.seed(seed)
show_figure("6-brownian-family/6.1-brownian-motion/figure.png", function() {
  bm_draw(drift, sigma, t_max, n_paths, n_sim)
})
