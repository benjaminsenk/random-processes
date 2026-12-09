# Chapter 5.2 - Ehrenfest urn. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
N       <- 30   # number of balls
x0      <- 30   # balls in the left urn at the start
n       <- 150  # steps drawn in the left panel
n_paths <- 15   # number of paths drawn
seed    <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("5-markov-chains-and-urns/5.2-ehrenfest-urn/simulate.R")
set.seed(seed)
show_figure("5-markov-chains-and-urns/5.2-ehrenfest-urn/figure.png", function() {
  ehrenfest_draw(N, x0, n, n_paths)
})
