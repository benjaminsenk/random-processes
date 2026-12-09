# Chapter 9.5 - Galaxy. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
originals <- 40    # mean number of original stars
p         <- 0.98  # probability that a star has an echo
ratio     <- 1.05  # each echo is this many times farther from the centre
twist     <- 0.15  # angle by which each echo is turned (in radians)
core      <- 0.12  # radius of the centre that holds the originals (left panel)
n_sim     <- 3000  # number of simulations behind the other panels
seed      <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("9-bizarre-processes/9.5-galaxy/simulate.R")
set.seed(seed)
show_figure("9-bizarre-processes/9.5-galaxy/figure.png", function() {
  galaxy_draw(originals, p, ratio, twist, core, n_sim)
})
