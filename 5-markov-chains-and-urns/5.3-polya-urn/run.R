# Chapter 5.3 - Polya urn. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
red     <- 1     # red balls at the start
blue    <- 1     # blue balls at the start
add     <- 1     # balls added after each draw
n       <- 300   # number of draws
n_paths <- 20    # number of paths drawn
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("5-markov-chains-and-urns/5.3-polya-urn/simulate.R")
set.seed(seed)
show_figure("5-markov-chains-and-urns/5.3-polya-urn/figure.png", function() {
  polya_draw(red, blue, add, n, n_paths, n_sim)
})
