# Chapter 8.5 - Coral process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
pull  <- 0.95  # share of the way that a newcomer jumps, 0 to 1
n     <- 4000  # number of points
n_sim <- 10    # number of repetitions behind the right panel
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.5-coral/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.5-coral/figure.png", function() {
  coral_draw(pull, n, n_sim)
})
