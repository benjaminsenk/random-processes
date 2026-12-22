# Chapter 8.32 - Amidakuji. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n     <- 8     # number of people
rungs <- 24    # number of rungs
n_sim <- 5000  # number of lotteries
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.32-amidakuji/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.32-amidakuji/figure.png", function() {
  amida_draw(n, rungs, n_sim)
})
