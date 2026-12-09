# Chapter 9.4 - Snake. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
straight <- 1 / 3  # probability of going straight on (otherwise left or right)
n        <- 50000  # number of steps
seed     <- 1      # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("9-bizarre-processes/9.4-snake/simulate.R")
set.seed(seed)
show_figure("9-bizarre-processes/9.4-snake/figure.png", function() {
  snake_draw(straight, n)
})
