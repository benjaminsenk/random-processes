# Chapter 8.9 - Moth. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
angle   <- 75   # angle to the lamp in degrees, 0 = straight at it
noise   <- 40   # standard deviation of the error in degrees
hop     <- 0.1  # step length, as a share of the distance to the lamp
n       <- 600  # number of steps
n_paths <- 10   # moths in the middle panel
seed    <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.9-moth/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.9-moth/figure.png", function() {
  moth_draw(angle, noise, hop, n, n_paths)
})
