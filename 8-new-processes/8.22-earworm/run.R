# Chapter 8.22 - Earworm. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
notes <- 8     # number of different notes
a     <- 0.1   # curiosity: a small number repeats itself a lot
n     <- 100   # length of the tunes in the left panel
n_sim <- 3000  # number of tunes behind the right panel
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.22-earworm/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.22-earworm/figure.png", function() {
  earworm_draw(notes, a, n, n_sim)
})
