# Chapter 6.5 - Cox-Ingersoll-Ross process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
x0      <- 3     # starting value
level   <- 1     # the level it is pulled to
pull    <- 1     # strength of the pull
sigma   <- 0.8   # volatility
t_max   <- 6     # time horizon
t_early <- 0.5   # time shown in the middle panel
n_paths <- 20    # number of paths drawn
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("6-brownian-family/6.5-cox-ingersoll-ross/simulate.R")
set.seed(seed)
show_figure("6-brownian-family/6.5-cox-ingersoll-ross/figure.png", function() {
  cir_draw(x0, level, pull, sigma, t_max, t_early, n_paths, n_sim)
})
