# Chapter 8.1 - Habit process. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
rate    <- 1     # rate of the exponential waiting times
habit   <- 0.8   # probability of repeating the previous waiting time
t_max   <- 50    # time horizon
n_paths <- 20    # number of paths drawn
n_sim   <- 3000  # number of simulations behind the other panels
seed    <- 1     # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.1-habit/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.1-habit/figure.png", function() {
  habit_draw(rate, habit, t_max, n_paths, n_sim)
})
