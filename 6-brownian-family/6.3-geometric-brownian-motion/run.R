# Chapter 6.3 - Geometric Brownian motion. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
s0      <- 100   # starting value
mu      <- 0.05  # growth rate of the mean
sigma   <- 0.5   # volatility
t_max   <- 10    # time horizon
n_paths <- 20    # number of paths drawn
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("6-brownian-family/6.3-geometric-brownian-motion/simulate.R")
set.seed(seed)
show_figure("6-brownian-family/6.3-geometric-brownian-motion/figure.png", function() {
  gbm_draw(s0, mu, sigma, t_max, n_paths, n_sim)
})
