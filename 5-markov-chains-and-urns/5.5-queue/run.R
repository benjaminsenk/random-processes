# Chapter 5.5 - M/M/1 queue. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
arrival <- 0.6   # arrival rate of customers
service <- 1     # service rate; must be above arrival for a stable queue
t_max   <- 100   # time horizon
n_paths <- 5     # number of paths drawn
n_sim   <- 3000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("5-markov-chains-and-urns/5.5-queue/simulate.R")
set.seed(seed)
show_figure("5-markov-chains-and-urns/5.5-queue/figure.png", function() {
  queue_draw(arrival, service, t_max, n_paths, n_sim)
})
