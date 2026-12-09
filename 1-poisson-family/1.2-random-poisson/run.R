# Chapter 1.2 - Poisson process with random rate. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
shape   <- 1              # V ~ Gamma(shape, rate). shape = rate = 1 is the
rate    <- 1              #   Exp(1) of Bruss & Rogers. E(V) = shape / rate
clock   <- "exponential"  # "exponential": a(t) = e^t - 1 (Bruss & Rogers)
                          # "linear":      a(t) = t
t_max   <- 3              # time interval [0, t_max]; keep it below about 7 for
                          #   the exponential clock, the counts grow like e^t
n_paths <- 20             # paths drawn in the left panel
n_sim   <- 5000           # simulations behind the middle panel
seed    <- 1              # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("1-poisson-family/1.2-random-poisson/simulate.R")
set.seed(seed)
show_figure("1-poisson-family/1.2-random-poisson/figure.png", function() {
  mixed_draw(t_max, shape, rate, clock, n_paths, n_sim)
})
