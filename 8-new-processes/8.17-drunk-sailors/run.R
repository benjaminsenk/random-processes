# Chapter 8.17 - Drunk sailors. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n       <- 30   # number of sailors
heavy   <- 1.2  # how top-heavy the ship is; above 1 it is unstable
stagger <- 1    # how much the sailors stagger
n_sim   <- 300  # number of ships
seed    <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.17-drunk-sailors/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.17-drunk-sailors/figure.png", function() {
  sailors_draw(n, heavy, stagger, n_sim)
})
