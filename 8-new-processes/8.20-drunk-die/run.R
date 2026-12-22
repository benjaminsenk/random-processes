# Chapter 8.20 - Drunk die. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
rolls <- 150     # number of rolls in the left panel
n_sim <- 100000  # number of dice
seed  <- 1       # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.20-drunk-die/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.20-drunk-die/figure.png", function() {
  die_draw(rolls, n_sim)
})
