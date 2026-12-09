# Chapter 4.2 - Gambler's ruin. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
start   <- 10    # starting capital (left panel)
target  <- 20    # the gambler stops on reaching this
p       <- 0.48  # probability of winning one round
n_paths <- 10    # number of paths drawn
n_sim   <- 1000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("4-random-walks/4.2-gamblers-ruin/simulate.R")
set.seed(seed)
show_figure("4-random-walks/4.2-gamblers-ruin/figure.png", function() {
  ruin_draw(start, target, p, n_paths, n_sim)
})
