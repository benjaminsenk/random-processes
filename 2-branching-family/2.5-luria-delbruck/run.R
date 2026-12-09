# Chapter 2.5 - Luria-Delbrück process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
m          <- 2     # mean number of mutations in a culture
n_cultures <- 50    # cultures in the left panel
n_sim      <- 5000  # number of simulations behind the other panels
seed       <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("2-branching-family/2.5-luria-delbruck/simulate.R")
set.seed(seed)
show_figure("2-branching-family/2.5-luria-delbruck/figure.png", function() {
  ld_draw(m, n_cultures, n_sim)
})
