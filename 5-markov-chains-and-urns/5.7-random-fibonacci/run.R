# Chapter 5.7 - Random Fibonacci sequence. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
plus    <- 0.5  # probability of adding (otherwise subtract)
n       <- 300  # length of the sequence
n_paths <- 10   # number of paths drawn
n_sim   <- 100  # number of simulations behind the other panels
seed    <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("5-markov-chains-and-urns/5.7-random-fibonacci/simulate.R")
set.seed(seed)
show_figure("5-markov-chains-and-urns/5.7-random-fibonacci/figure.png", function() {
  fib_draw(plus, n, n_paths, n_sim)
})
