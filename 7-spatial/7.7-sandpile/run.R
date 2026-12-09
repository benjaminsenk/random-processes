# Chapter 7.7 - Abelian sandpile. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
grains <- 10000  # grains dropped on one spot (left panel)
L      <- 30     # the other panels use an L x L grid
n_sim  <- 5000   # grains dropped one by one (right panel)
seed   <- 1      # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("7-spatial/7.7-sandpile/simulate.R")
set.seed(seed)
show_figure("7-spatial/7.7-sandpile/figure.png", function() {
  sand_draw(grains, L, n_sim)
})
