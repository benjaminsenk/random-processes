# Chapter 8.12 - Drunk planet. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
kick  <- 0.05  # strength of the kicks (the planet starts with speed 1)
n_sim <- 3000  # number of planets
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.12-drunk-planet/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.12-drunk-planet/figure.png", function() {
  planet_draw(kick, n_sim)
})
