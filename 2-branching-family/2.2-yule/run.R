# Chapter 2.2 - Yule process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
beta    <- 1      # birth rate of each individual (> 0)
y0      <- 1      # population at time 0
t_max   <- 4      # time interval [0, t_max]; keep beta * t_max below about 7,
                  #   the population grows like exp(beta * t)
n_paths <- 20     # paths drawn in the left panel
n_sim   <- 5000   # simulations behind the middle panel
seed    <- 1      # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("2-branching-family/2.2-yule/simulate.R")
set.seed(seed)
show_figure("2-branching-family/2.2-yule/figure.png", function() {
  yule_draw(beta, t_max, y0, n_paths, n_sim)
})
