# Chapter 2.3 - Birth-death process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
birth   <- 1     # birth rate of each individual
death   <- 0.8   # death rate of each individual
x0      <- 3     # population at time 0
t_max   <- 6     # time horizon; keep (birth - death) * t_max below about 5
n_paths <- 30    # number of paths drawn
n_sim   <- 3000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("2-branching-family/2.3-birth-death/simulate.R")
set.seed(seed)
show_figure("2-branching-family/2.3-birth-death/figure.png", function() {
  bd_draw(birth, death, x0, t_max, n_paths, n_sim)
})
