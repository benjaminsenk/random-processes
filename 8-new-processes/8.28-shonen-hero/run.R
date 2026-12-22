# Chapter 8.28 - Shonen hero. Run from the repository root.

# ---- PARAMETERS: change these ------------------------------------------------
worse    <- 1.5  # each new villain is this many times as strong as the last
training <- 2    # after a defeat, the hero is this many times as strong
episodes <- 60   # episodes in the left panel
n_sim    <- 200  # number of stories
seed     <- 1    # change for a different random realisation
# ------------------------------------------------------------------------------

source("R/common.R")
source("8-new-processes/8.28-shonen-hero/simulate.R")
set.seed(seed)
show_figure("8-new-processes/8.28-shonen-hero/figure.png", function() {
  hero_draw(worse, training, episodes, n_sim)
})
