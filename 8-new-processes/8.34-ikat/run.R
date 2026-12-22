# Chapter 8.34 - Ikat. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
size  <- 60   # size of the pattern, in threads
slip  <- 2    # how much each thread slips (standard deviation)
n_sim <- 5000  # number of cloths behind the right panel
seed  <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.34-ikat/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.34-ikat/figure.png", function() {
  ikat_draw(size, slip, n_sim)
})
