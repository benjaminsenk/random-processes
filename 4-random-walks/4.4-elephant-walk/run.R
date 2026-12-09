# Chapter 4.4 - Elephant random walk. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
memory  <- 0.85  # probability of repeating (rather than reversing) the remembered
                 #   step
n       <- 1000  # number of steps
n_paths <- 20    # number of paths drawn
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("4-random-walks/4.4-elephant-walk/simulate.R")
set.seed(seed)
show_figure("4-random-walks/4.4-elephant-walk/figure.png", function() {
  elephant_draw(memory, n, n_paths, n_sim)
})
