# Chapter 8.35 - Archipelago. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
level <- 1   # sea level; the land has mean 0 and standard deviation 1
rough <- 6   # how fine the hills are
n_sim <- 60  # number of landscapes
seed  <- 1   # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.35-archipelago/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.35-archipelago/figure.png", function() {
  archipelago_draw(level, rough, n_sim)
})
