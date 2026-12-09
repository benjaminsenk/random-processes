# Chapter 3.2 - Branching Brownian motion. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
beta    <- 1     # splitting rate of each particle
t_max   <- 5     # time horizon; keep beta * t_max below about 6, the number of
                 #   particles grows like exp(beta * t)
n_paths <- 15    # number of paths drawn
n_sim   <- 1500  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("3-bridges/3.2-branching-brownian-motion/simulate.R")
set.seed(seed)
show_figure("3-bridges/3.2-branching-brownian-motion/figure.png", function() {
  bbm_draw(beta, t_max, n_paths, n_sim)
})
