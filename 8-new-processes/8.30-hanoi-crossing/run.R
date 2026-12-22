# Chapter 8.30 - Crossing a street in Hanoi. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
lanes <- 6     # number of lanes
rate  <- 0.6   # motorbikes per second in each lane
step  <- 1     # seconds that you need for one lane
n_sim <- 1000  # number of crossings
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.30-hanoi-crossing/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.30-hanoi-crossing/figure.png", function() {
  hanoi_draw(lanes, rate, step, n_sim)
})
