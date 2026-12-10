# Chapter 8.7 - Bloodhound. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
radius <- 10    # the fox walks until it leaves a disc of this radius
nose   <- 0.5   # 0: picks any trail, 1: always finds the freshest one
n_sim  <- 1000  # number of hunts
seed   <- 5     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.7-bloodhound/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.7-bloodhound/figure.png", function() {
  hound_draw(radius, nose, n_sim)
})
