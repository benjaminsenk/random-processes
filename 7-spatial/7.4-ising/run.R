# Chapter 7.4 - Ising model. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
temperature <- 2.2  # temperature; the critical one is about 2.269
L           <- 64   # the grid is L x L, with L even
n_sweeps    <- 300  # sweeps over the grid (left and middle)
n_sim       <- 200  # sweeps per temperature (right panel)
seed        <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("7-spatial/7.4-ising/simulate.R")
set.seed(seed)
show_figure("7-spatial/7.4-ising/figure.png", function() {
  ising_draw(temperature, L, n_sweeps, n_sim)
})
