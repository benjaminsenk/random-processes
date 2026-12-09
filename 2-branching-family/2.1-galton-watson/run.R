# Chapter 2.1 - Galton-Watson process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
m          <- 1.3        # mean number of children. The one that matters:
                         #   m < 1 dies out, m = 1 critical, m > 1 may explode
offspring  <- "poisson"  # "poisson", "geometric" or "binary" (0 or 2 children,
                         #   needs m <= 2)
z0         <- 1          # number of ancestors in generation 0
n_gen      <- 15         # number of generations
n_paths    <- 30         # paths drawn in the left panel
n_sim      <- 5000       # simulations behind the middle panel
tree_depth <- 6          # generations shown in the family tree
seed       <- 2          # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("2-branching-family/2.1-galton-watson/simulate.R")
set.seed(seed)
show_figure("2-branching-family/2.1-galton-watson/figure.png", function() {
  gw_draw(m, offspring, z0, n_gen, n_paths, n_sim, tree_depth)
})
