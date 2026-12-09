# Chapter 5.1 - Finite Markov chain. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
P     <- "weather"  # transition matrix: "weather", "cycle", "trap", or your own
#   Your own matrix: rows = today, columns = tomorrow, each row adds up to 1.
#   P <- matrix(c(0.9, 0.1,
#                 0.5, 0.5), 2, byrow = TRUE,
#               dimnames = list(c("on", "off"), c("on", "off")))
start <- 1          # number of the starting state
n     <- 30         # number of steps
n_sim <- 5000       # number of simulations behind the other panels
seed  <- 1          # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("5-markov-chains-and-urns/5.1-markov-chain/simulate.R")
set.seed(seed)
show_figure("5-markov-chains-and-urns/5.1-markov-chain/figure.png", function() {
  mc_draw(P, start, n, n_sim)
})
