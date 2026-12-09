# Chapter 7.2 - Thomas cluster process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
parents  <- 15    # mean number of clusters
children <- 12    # mean number of points per cluster
spread   <- 0.03  # size of a cluster (standard deviation)
n_sim    <- 100   # number of simulations behind the other panels
seed     <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("7-spatial/7.2-thomas-cluster/simulate.R")
set.seed(seed)
show_figure("7-spatial/7.2-thomas-cluster/figure.png", function() {
  thomas_draw(parents, children, spread, n_sim)
})
