# Chapter 8.16 - Spider. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
n       <- 400  # number of threads in the picture
corners <- 5    # corners of the frame
n_sim   <- 10   # number of webs behind the other panels
seed    <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.16-spider/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.16-spider/figure.png", function() {
  spider_draw(n, corners, n_sim)
})
