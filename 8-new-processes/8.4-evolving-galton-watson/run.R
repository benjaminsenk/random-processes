# Chapter 8.4 - Evolving Galton-Watson process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
m        <- 0.9   # mean number of children of the first individual
mutation <- 0.1   # size of mutations; 0 = ordinary Galton-Watson process
n_gen    <- 50    # number of generations
n_paths  <- 300   # number of paths drawn
n_sim    <- 5000  # number of simulations behind the other panels
seed     <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.4-evolving-galton-watson/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.4-evolving-galton-watson/figure.png", function() {
  evo_draw(m, mutation, n_gen, n_paths, n_sim)
})
