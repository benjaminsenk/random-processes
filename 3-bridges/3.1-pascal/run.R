# Chapter 3.1 - Pascal process. Run from the repository root.

source("R/common.R")
source("3-bridges/3.1-pascal/simulate.R")

# ---- PARAMETERS: change these ------------------------------------------------
clock    <- "standard"  # "standard":  h(t) = t           (standard Pascal process)
                        # "log":       h(t) = log(1 + t)
                        # "quadratic": h(t) = t^2
                        # or your own, with its inverse, for example
                        #   clock <- list(h   = function(t) 2 * t,
                        #                 inv = function(u) u / 2)
t_max    <- 3           # time interval [0, t_max]; keep h(t_max) below about 6,
                        #   the process grows like exp(h(t))
t_record <- 1.5         # the right panel counts records in (t_record, t_max]
n_paths  <- 20          # paths drawn in the left panel
n_sim    <- 5000        # simulations behind the other two panels
seed     <- 1           # change for a different random realisation
# ------------------------------------------------------------------------------

set.seed(seed)
show_figure("3-bridges/3.1-pascal/figure.png", function() {
  pascal_draw(clock, t_max, t_record, n_paths, n_sim)
})
