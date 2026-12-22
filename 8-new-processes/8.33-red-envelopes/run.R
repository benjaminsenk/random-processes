# Chapter 8.33 - Red envelopes. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n     <- 10     # number of people
money <- 100    # money in the envelope
n_sim <- 50000  # number of envelopes
seed  <- 1      # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.33-red-envelopes/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.33-red-envelopes/figure.png", function() {
  envelope_draw(n, money, n_sim)
})
