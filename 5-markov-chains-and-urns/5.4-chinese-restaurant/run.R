# Chapter 5.4 - Chinese restaurant process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
theta   <- 3     # how much people like new tables
n       <- 200   # number of customers
n_paths <- 20    # number of paths drawn
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("5-markov-chains-and-urns/5.4-chinese-restaurant/simulate.R")
set.seed(seed)
show_figure("5-markov-chains-and-urns/5.4-chinese-restaurant/figure.png", function() {
  crp_draw(theta, n, n_paths, n_sim)
})
