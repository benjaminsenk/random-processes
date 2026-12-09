# Chapter 1.5 - Renewal process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
shape   <- 5     # regularity of the waiting times: 1 = Poisson process, larger = more
                 #   regular, smaller = more clumped
mean    <- 1     # mean waiting time
t_max   <- 20    # time horizon
n_paths <- 20    # number of paths drawn
n_sim   <- 5000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("1-poisson-family/1.5-renewal/simulate.R")
set.seed(seed)
show_figure("1-poisson-family/1.5-renewal/figure.png", function() {
  renewal_draw(shape, mean, t_max, n_paths, n_sim)
})
