# Chapter 8.27 - River of seven names. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
width <- 80    # width of the map; there are width / 2 springs
rows  <- 200   # way from the springs to the sea
sink  <- 0.05  # probability that a river sinks into the ground, per step
rise  <- 0.1   # probability that it comes up again
n_sim <- 20    # more is slower and more precise
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.27-seven-names/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.27-seven-names/figure.png", function() {
  rivers_draw(width, rows, sink, rise, n_sim)
})
