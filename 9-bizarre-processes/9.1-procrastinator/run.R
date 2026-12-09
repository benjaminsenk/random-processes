# Chapter 9.1 - Procrastinator. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
eagerness <- 1     # how strongly the pressure works
delay     <- 1     # mean time by which the deadline is moved
t_max     <- 25    # time shown in the left panel
n_sim     <- 5000  # number of simulations behind the other panels
seed      <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("9-bizarre-processes/9.1-procrastinator/simulate.R")
set.seed(seed)
show_figure("9-bizarre-processes/9.1-procrastinator/figure.png", function() {
  procr_draw(eagerness, delay, t_max, n_sim)
})
