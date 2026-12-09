# Chapter 8.3 - Echo process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
rate  <- 2     # rate of original points
p     <- 0.9   # probability that a point has an echo
ratio <- 2     # the echo of time t comes at time ratio * t
t_max <- 20    # time horizon
n_sim <- 5000  # number of simulations behind the other panels
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.3-echo/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.3-echo/figure.png", function() {
  echo_draw(rate, p, ratio, t_max, n_sim)
})
