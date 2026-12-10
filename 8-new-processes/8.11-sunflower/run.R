# Chapter 8.11 - Sunflower. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n        <- 2000      # number of seeds
founders <- 30        # seeds at the start, each with its own colour
parents  <- 3         # a seed copies one of this many nearest older seeds
mutation <- 0         # probability of a brand-new colour
angle    <- 137.5078  # angle between one seed and the next, in degrees
n_sim    <- 10        # number of repetitions behind the right panel
seed     <- 1         # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.11-sunflower/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.11-sunflower/figure.png", function() {
  sunflower_draw(n, founders, parents, mutation, angle, n_sim)
})
