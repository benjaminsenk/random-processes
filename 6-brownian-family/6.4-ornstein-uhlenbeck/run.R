# Chapter 6.4 - Ornstein-Uhlenbeck process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
x0      <- 4     # starting value
level   <- 0     # the level it is pulled to
pull    <- 1     # strength of the pull
sigma   <- 1     # volatility
t_max   <- 6     # time horizon
n_paths <- 20    # number of paths drawn
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("6-brownian-family/6.4-ornstein-uhlenbeck/simulate.R")
set.seed(seed)
show_figure("6-brownian-family/6.4-ornstein-uhlenbeck/figure.png", function() {
  ou_draw(x0, level, pull, sigma, t_max, n_paths, n_sim)
})
