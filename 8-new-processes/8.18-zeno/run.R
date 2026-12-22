# Chapter 8.18 - Zeno's drunk tortoise. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
speed   <- 1     # speed of Achilles
stagger <- 1     # how much the tortoise staggers (standard deviation per unit of time)
start   <- 6     # distance at the start
stages  <- 25    # number of stages in the left panel
n_sim   <- 5000  # number of chases
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.18-zeno/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.18-zeno/figure.png", function() {
  zeno_draw(speed, stagger, start, stages, n_sim)
})
