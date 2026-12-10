# Chapter 8.13 - Monkey with a backspace key. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
m     <- 3     # length of the word
k     <- 4     # number of letters on the keyboard
b     <- 0.6   # share of backspaces
n_sim <- 1000  # number of monkeys
seed  <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.13-monkey/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.13-monkey/figure.png", function() {
  monkey_draw(m, k, b, n_sim)
})
