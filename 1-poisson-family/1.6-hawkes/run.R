# Chapter 1.6 - Hawkes process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
mu      <- 0.5   # base rate, always present
alpha   <- 0.7   # mean number of points directly triggered by each point; below 1
beta    <- 2     # how fast the excitement fades
t_max   <- 30    # time horizon
n_paths <- 20    # number of paths drawn
n_sim   <- 2000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("1-poisson-family/1.6-hawkes/simulate.R")
set.seed(seed)
show_figure("1-poisson-family/1.6-hawkes/figure.png", function() {
  hawkes_draw(mu, alpha, beta, t_max, n_paths, n_sim)
})
