# Chapter 5.6 - SIR epidemic. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
N       <- 200   # population size
I0      <- 2     # infected at the start
beta    <- 2     # infection rate: contacts per infected person per unit of time
gamma   <- 1     # recovery rate: 1 / mean time of being ill
n_paths <- 30    # number of paths drawn
n_sim   <- 2000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("5-markov-chains-and-urns/5.6-sir-epidemic/simulate.R")
set.seed(seed)
show_figure("5-markov-chains-and-urns/5.6-sir-epidemic/figure.png", function() {
  sir_draw(N, I0, beta, gamma, n_paths, n_sim)
})
