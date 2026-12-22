# Chapter 8.36 - Kolam. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
w     <- 9    # dots in a row
h     <- 9    # rows
n_sim <- 200  # number of kolams behind the right panel
seed  <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.36-kolam/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.36-kolam/figure.png", function() {
  kolam_draw(w, h, n_sim)
})
