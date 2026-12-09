# Chapter 6.7 - Stable Levy process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
alpha   <- 1.5     # stability, between 0 and 2: smaller = wilder jumps; 2 = Brownian
                   #   motion
t_max   <- 1       # time horizon
n_paths <- 5       # number of paths drawn
n_sim   <- 100000  # number of simulations behind the other panels
seed    <- 1       # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("6-brownian-family/6.7-stable-levy/simulate.R")
set.seed(seed)
show_figure("6-brownian-family/6.7-stable-levy/figure.png", function() {
  stable_draw(alpha, t_max, n_paths, n_sim)
})
