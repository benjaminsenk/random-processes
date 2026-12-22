# Chapter 8.21 - Worn-out Galton board. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
rows  <- 12    # rows of pegs
a     <- 0.5   # hardness of the pegs; a small number wears out fast
balls <- 3000  # number of balls
n_sim <- 2000  # number of boards behind the right panel
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.21-worn-board/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.21-worn-board/figure.png", function() {
  worn_draw(rows, a, balls, n_sim)
})
