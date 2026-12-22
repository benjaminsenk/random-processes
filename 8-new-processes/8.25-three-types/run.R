# Chapter 8.25 - Fire, water, grass. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
fire  <- 20   # fire creatures at the start
water <- 20   # water creatures
grass <- 20   # grass creatures
n_sim <- 500  # number of battles behind the middle panel
seed  <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.25-three-types/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.25-three-types/figure.png", function() {
  types_draw(fire, water, grass, n_sim)
})
