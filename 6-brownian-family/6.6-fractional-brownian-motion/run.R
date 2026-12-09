# Chapter 6.6 - Fractional Brownian motion. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
H       <- 0.75  # Hurst parameter, between 0 and 1: 1/2 is Brownian motion
t_max   <- 1     # time horizon
n_paths <- 20    # number of paths drawn
n_sim   <- 2000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("6-brownian-family/6.6-fractional-brownian-motion/simulate.R")
set.seed(seed)
show_figure("6-brownian-family/6.6-fractional-brownian-motion/figure.png", function() {
  fbm_draw(H, t_max, n_paths, n_sim)
})
