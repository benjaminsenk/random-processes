# Chapter 1.4 - Compound Poisson process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
lambda  <- 2              # rate of jumps
jump    <- "exponential"  # kind of jumps: "exponential" (always positive) or "normal"
size    <- 1              # mean jump; normal jumps have the same standard deviation
t_max   <- 10             # time horizon
n_paths <- 20             # number of paths drawn
n_sim   <- 5000           # number of simulations behind the other panels
seed    <- 1              # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("1-poisson-family/1.4-compound-poisson/simulate.R")
set.seed(seed)
show_figure("1-poisson-family/1.4-compound-poisson/figure.png", function() {
  compound_draw(lambda, jump, size, t_max, n_paths, n_sim)
})
