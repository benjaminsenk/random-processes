# All processes with sliders. Needs one package: install.packages("shiny")
# In RStudio: open this file and press "Run App". In R: shiny::runApp()

library(shiny)
source("R/common.R", local = TRUE)
for (f in list.files(pattern = "^simulate\\.R$", recursive = TRUE)) source(f, local = TRUE)

# --- How a chapter is described -----------------------------------------------
# chapter(family, title, list of controls, how to draw). In the last part, v$x is
# the current value of the control x.

num <- function(label, min, max, start, step) {
  function(id) sliderInput(id, label, min, max, start, step)
}
pick <- function(label, ...) {
  function(id) selectInput(id, label, c(...))
}
chapters <- list()
chapter <- function(family, title, controls, draw) {
  key <- paste0("ch", length(chapters) + 1)
  chapters[[key]] <<- list(family = family, title = title, controls = controls, draw = draw)
}

# --- The chapters -------------------------------------------------------------

chapter("1 Poisson family", "1.1 Poisson",
  list(lambda = num("Rate", 0.2, 10, 2, 0.1),
       t_max = num("Time horizon", 1, 20, 10, 1),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) poisson_draw(v$lambda, v$t_max, v$n_paths, n_sim = 2000))

chapter("1 Poisson family", "1.2 Random Poisson",
  list(clock = pick("Clock", "exponential: a(t) = e^t - 1" = "exponential", "linear: a(t) = t" = "linear"),
       shape = num("Shape of V", 0.5, 10, 1, 0.5),
       rate = num("Rate of V", 0.5, 10, 1, 0.5),
       t_max = num("Time horizon", 0.5, 5, 3, 0.5),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) mixed_draw(v$t_max, v$shape, v$rate, v$clock, v$n_paths, n_sim = 2000))

chapter("1 Poisson family", "1.3 Inhomogeneous",
  list(base = num("Average rate", 0.5, 10, 3, 0.5),
       swing = num("Swing", 0, 1, 0.9, 0.1),
       period = num("Period", 1, 20, 5, 1),
       t_max = num("Time horizon", 1, 30, 15, 1),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) inhom_draw(v$base, v$swing, v$period, v$t_max, v$n_paths, n_sim = 2000))

chapter("1 Poisson family", "1.4 Compound",
  list(lambda = num("Rate of jumps", 0.2, 10, 2, 0.2),
       jump = pick("Jumps", "exponential", "normal"),
       size = num("Mean jump", 0.5, 5, 1, 0.5),
       t_max = num("Time horizon", 1, 20, 10, 1),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) compound_draw(v$lambda, v$jump, v$size, v$t_max, v$n_paths, n_sim = 2000))

chapter("1 Poisson family", "1.5 Renewal",
  list(shape = num("Shape", 0.3, 20, 5, 0.1),
       mean = num("Mean waiting time", 0.5, 3, 1, 0.5),
       t_max = num("Time horizon", 5, 50, 20, 5),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) renewal_draw(v$shape, v$mean, v$t_max, v$n_paths, n_sim = 2000))

chapter("1 Poisson family", "1.6 Hawkes",
  list(mu = num("Base rate", 0.1, 2, 0.5, 0.1),
       alpha = num("Triggered per point", 0, 0.9, 0.7, 0.05),
       beta = num("Fading", 0.5, 5, 2, 0.5),
       t_max = num("Time horizon", 5, 50, 30, 5),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) hawkes_draw(v$mu, v$alpha, v$beta, v$t_max, v$n_paths, n_sim = 500))

chapter("1 Poisson family", "1.7 Fractional Poisson",
  list(beta = num("Beta", 0.3, 1, 0.7, 0.05),
       lambda = num("Lambda", 0.2, 3, 1, 0.2),
       t_max = num("Time horizon", 10, 100, 50, 10),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) fpp_draw(v$beta, v$lambda, v$t_max, v$n_paths, n_sim = 1000))

chapter("2 Branching family", "2.1 Galton-Watson",
  list(m = num("Mean number of children", 0.1, 2, 1.3, 0.05),
       offspring = pick("Offspring distribution", "poisson", "geometric", "binary"),
       z0 = num("Ancestors", 1, 20, 1, 1),
       n_gen = num("Generations", 2, 30, 15, 1),
       n_paths = num("Paths drawn", 1, 50, 30, 1)),
  function(v) gw_draw(v$m, v$offspring, v$z0, v$n_gen, v$n_paths, n_sim = 2000))

chapter("2 Branching family", "2.2 Yule",
  list(beta = num("Birth rate", 0.1, 1.5, 1, 0.1),
       y0 = num("Initial population", 1, 10, 1, 1),
       t_max = num("Time horizon", 1, 4, 4, 0.5),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) yule_draw(v$beta, v$t_max, v$y0, v$n_paths, n_sim = 1000))

chapter("2 Branching family", "2.3 Birth-death",
  list(birth = num("Birth rate", 0.1, 1, 1, 0.1),
       death = num("Death rate", 0.2, 2, 0.8, 0.1),
       x0 = num("Initial population", 1, 10, 3, 1),
       t_max = num("Time horizon", 1, 6, 6, 0.5),
       n_paths = num("Paths drawn", 1, 50, 30, 1)),
  function(v) bd_draw(v$birth, v$death, v$x0, v$t_max, v$n_paths, n_sim = 500))

chapter("2 Branching family", "2.4 Kingman coalescent",
  list(n = num("Individuals", 2, 40, 20, 1),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) kingman_draw(v$n, v$n_paths, n_sim = 3000))

chapter("2 Branching family", "2.5 Luria-Delbruck",
  list(m = num("Mutations per culture", 0.2, 8, 2, 0.2),
       n_cultures = num("Cultures", 10, 100, 50, 10)),
  function(v) ld_draw(v$m, v$n_cultures, n_sim = 2000))

# The slider sets h(t_max), so that no clock can make the process explode.
chapter("3 Bridges", "3.1 Pascal",
  list(clock = pick("Clock", "standard: h(t) = t" = "standard", "log: h(t) = log(1 + t)" = "log",
                    "quadratic: h(t) = t^2" = "quadratic"),
       h_max = num("Clock reading at the end, h(t)", 1, 5, 3, 0.25),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) {
    t_max <- round(pascal_clocks[[v$clock]]$inv(v$h_max), 2)
    pascal_draw(v$clock, t_max, round(t_max / 2, 2), v$n_paths, n_sim = 1500)
  })

chapter("3 Bridges", "3.2 Branching BM",
  list(beta = num("Splitting rate", 0.2, 1.2, 1, 0.1),
       t_max = num("Time horizon", 2, 5, 5, 0.5),
       n_paths = num("Paths drawn", 1, 50, 15, 1)),
  function(v) bbm_draw(v$beta, v$t_max, v$n_paths, n_sim = 200))

chapter("3 Bridges", "3.3 Telegraph",
  list(speed = num("Speed", 0.5, 3, 1, 0.5),
       flips = num("Turns per unit of time", 0.1, 5, 1, 0.1),
       t_max = num("Time horizon", 1, 20, 5, 1),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) tele_draw(v$speed, v$flips, v$t_max, v$n_paths, n_sim = 3000))

chapter("4 Random walks", "4.1 Simple walk",
  list(n = num("Steps", 10, 200, 100, 10),
       p = num("Probability up", 0.1, 0.9, 0.5, 0.05),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) walk_draw(v$n, v$p, v$n_paths, n_sim = 2000))

chapter("4 Random walks", "4.2 Gambler's ruin",
  list(start = num("Starting capital", 1, 29, 10, 1),
       target = num("Target", 5, 30, 20, 1),
       p = num("Probability of winning a round", 0.3, 0.7, 0.48, 0.01),
       n_paths = num("Paths drawn", 1, 50, 10, 1)),
  function(v) ruin_draw(v$start, v$target, v$p, v$n_paths, n_sim = 200))

chapter("4 Random walks", "4.3 Walk in 2D/3D",
  list(n = num("Steps", 500, 20000, 10000, 500),
       n_return = num("Steps in the right panel", 10, 100, 60, 10)),
  function(v) walkd_draw(v$n, v$n_return, n_sim = 2000))

chapter("4 Random walks", "4.4 Elephant walk",
  list(memory = num("Memory", 0, 1, 0.85, 0.05),
       n = num("Steps", 100, 2000, 1000, 100),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) elephant_draw(v$memory, v$n, v$n_paths, n_sim = 2000))

chapter("4 Random walks", "4.5 Sinai's walk",
  list(strength = num("Roughness", 0, 2, 1, 0.1),
       n = num("Steps", 500, 5000, 5000, 500),
       n_paths = num("Paths drawn", 1, 50, 6, 1)),
  function(v) sinai_draw(v$strength, v$n, v$n_paths, n_sim = 60))

chapter("4 Random walks", "4.6 Undo walk",
  list(undo = num("Undo probability", 0, 0.9, 0.5, 0.05),
       n = num("Steps", 100, 1000, 1000, 100),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) undo_draw(v$undo, v$n, v$n_paths, n_sim = 1000))

chapter("5 Markov chains and urns", "5.1 Markov chain",
  list(P = pick("Example", "weather", "cycle", "trap"),
       start = num("Starting state", 1, 3, 1, 1),
       n = num("Steps", 5, 60, 30, 5)),
  function(v) mc_draw(v$P, v$start, v$n, n_sim = 2000))

chapter("5 Markov chains and urns", "5.2 Ehrenfest urn",
  list(N = num("Balls", 4, 60, 30, 2),
       x0 = num("In the left urn at the start", 0, 60, 30, 1),
       n = num("Steps", 20, 400, 150, 20),
       n_paths = num("Paths drawn", 1, 50, 15, 1)),
  function(v) ehrenfest_draw(v$N, v$x0, v$n, v$n_paths))

chapter("5 Markov chains and urns", "5.3 Polya urn",
  list(red = num("Red balls", 1, 20, 1, 1),
       blue = num("Blue balls", 1, 20, 1, 1),
       add = num("Added each time", 1, 20, 1, 1),
       n = num("Draws", 20, 500, 300, 20),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) polya_draw(v$red, v$blue, v$add, v$n, v$n_paths, n_sim = 2000))

chapter("5 Markov chains and urns", "5.4 Chinese restaurant",
  list(theta = num("Theta", 0.2, 20, 3, 0.2),
       n = num("Customers", 10, 400, 200, 10),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) crp_draw(v$theta, v$n, v$n_paths, n_sim = 2000))

chapter("5 Markov chains and urns", "5.5 Queue",
  list(arrival = num("Arrival rate", 0.1, 1.2, 0.6, 0.05),
       service = num("Service rate", 0.5, 1.5, 1, 0.05),
       t_max = num("Time horizon", 20, 200, 100, 20),
       n_paths = num("Paths drawn", 1, 50, 5, 1)),
  function(v) queue_draw(v$arrival, v$service, v$t_max, v$n_paths, n_sim = 1000))

chapter("5 Markov chains and urns", "5.6 SIR epidemic",
  list(N = num("Population", 20, 300, 200, 20),
       I0 = num("Infected at the start", 1, 10, 2, 1),
       beta = num("Infection rate", 0.2, 5, 2, 0.1),
       gamma = num("Recovery rate", 0.5, 2, 1, 0.1),
       n_paths = num("Paths drawn", 1, 50, 30, 1)),
  function(v) sir_draw(v$N, v$I0, v$beta, v$gamma, v$n_paths, n_sim = 300))

chapter("5 Markov chains and urns", "5.7 Random Fibonacci",
  list(plus = num("Probability of plus", 0, 1, 0.5, 0.05),
       n = num("Length", 50, 1000, 300, 50),
       n_paths = num("Paths drawn", 1, 50, 10, 1)),
  function(v) fib_draw(v$plus, v$n, v$n_paths, n_sim = 40))

chapter("6 Brownian family", "6.1 Brownian motion",
  list(drift = num("Drift", -2, 2, 0, 0.1),
       sigma = num("Volatility", 0.2, 3, 1, 0.1),
       t_max = num("Time horizon", 1, 10, 1, 1),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) bm_draw(v$drift, v$sigma, v$t_max, v$n_paths, n_sim = 1000))

chapter("6 Brownian family", "6.2 Brownian bridge",
  list(a = num("Start", -3, 3, 0, 0.5),
       b = num("End", -3, 3, 0, 0.5),
       sigma = num("Volatility", 0.2, 3, 1, 0.1),
       t_max = num("Time horizon", 1, 10, 1, 1),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) bridge_draw(v$a, v$b, v$sigma, v$t_max, v$n_paths, n_sim = 1000))

chapter("6 Brownian family", "6.3 Geometric BM",
  list(s0 = num("Starting value", 10, 200, 100, 10),
       mu = num("Growth of the mean", -0.2, 0.3, 0.05, 0.01),
       sigma = num("Volatility", 0.05, 1, 0.5, 0.05),
       t_max = num("Time horizon", 1, 20, 10, 1),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) gbm_draw(v$s0, v$mu, v$sigma, v$t_max, v$n_paths, n_sim = 1500))

chapter("6 Brownian family", "6.4 Ornstein-Uhlenbeck",
  list(x0 = num("Start", -5, 5, 4, 0.5),
       level = num("Level", -5, 5, 0, 0.5),
       pull = num("Pull", 0.1, 5, 1, 0.1),
       sigma = num("Volatility", 0.1, 3, 1, 0.1),
       t_max = num("Time horizon", 1, 20, 6, 1),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) ou_draw(v$x0, v$level, v$pull, v$sigma, v$t_max, v$n_paths, n_sim = 2000))

chapter("6 Brownian family", "6.5 Cox-Ingersoll-Ross",
  list(x0 = num("Start", 0.1, 5, 3, 0.1),
       level = num("Level", 0.2, 3, 1, 0.1),
       pull = num("Pull", 0.2, 3, 1, 0.1),
       sigma = num("Volatility", 0.2, 2, 0.8, 0.1),
       t_max = num("Time horizon", 1, 20, 6, 1),
       t_early = num("Time in the middle panel", 0.1, 2, 0.5, 0.1),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
    function(v) cir_draw(v$x0, v$level, v$pull, v$sigma, v$t_max, v$t_early, v$n_paths, n_sim =
                        2000))

chapter("6 Brownian family", "6.6 Fractional BM",
  list(H = num("H", 0.05, 0.95, 0.75, 0.05),
       t_max = num("Time horizon", 1, 10, 1, 1),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) fbm_draw(v$H, v$t_max, v$n_paths, n_sim = 1000))

chapter("6 Brownian family", "6.7 Stable Levy",
  list(alpha = num("Alpha", 0.5, 2, 1.5, 0.05),
       t_max = num("Time horizon", 1, 10, 1, 1),
       n_paths = num("Paths drawn", 1, 50, 5, 1)),
  function(v) stable_draw(v$alpha, v$t_max, v$n_paths, n_sim = 50000))

chapter("7 Spatial processes", "7.1 Spatial Poisson",
  list(intensity = num("Mean number of points", 10, 500, 200, 10)),
  function(v) spois_draw(v$intensity, n_sim = 25))

chapter("7 Spatial processes", "7.2 Thomas cluster",
  list(parents = num("Clusters", 1, 30, 15, 1),
       children = num("Points per cluster", 1, 20, 12, 1),
       spread = num("Size of a cluster", 0.01, 0.1, 0.03, 0.005)),
  function(v) thomas_draw(v$parents, v$children, v$spread, n_sim = 25))

chapter("7 Spatial processes", "7.3 Percolation",
  list(p = num("p", 0.05, 0.95, 0.6, 0.01),
       L = num("Grid size", 10, 80, 60, 10)),
  function(v) perc_draw(v$p, v$L, n_sim = 20))

chapter("7 Spatial processes", "7.4 Ising",
  list(temperature = num("Temperature", 0.5, 5, 2.2, 0.05),
       L = num("Grid size", 16, 96, 64, 16),
       n_sweeps = num("Sweeps", 20, 600, 300, 20)),
  function(v) ising_draw(v$temperature, v$L, v$n_sweeps, n_sim = 80))

chapter("7 Spatial processes", "7.5 Random field",
  list(reach = num("Reach", 0.03, 0.2, 0.08, 0.01),
       sd = num("Height", 0.5, 3, 1, 0.5)),
  function(v) field_draw(v$reach, v$sd, n_sim = 50))

chapter("7 Spatial processes", "7.6 Parking",
  list(length = num("Length of the street", 5, 100, 40, 5)),
  function(v) park_draw(v$length, n_sim = 80))

chapter("7 Spatial processes", "7.7 Sandpile",
  list(grains = num("Grains on one spot", 500, 20000, 10000, 500),
       L = num("Grid size", 10, 40, 30, 5)),
  function(v) sand_draw(v$grains, v$L, n_sim = 1500))

chapter("8 New processes", "8.1 Habit",
  list(rate = num("Rate", 0.2, 3, 1, 0.2),
       habit = num("Habit", 0, 0.95, 0.8, 0.05),
       t_max = num("Time horizon", 10, 100, 50, 10),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) habit_draw(v$rate, v$habit, v$t_max, v$n_paths, n_sim = 1000))

chapter("8 New processes", "8.2 Yule, random rate",
  list(shape = num("Shape", 0.5, 5, 1, 0.5),
       rate = num("Rate", 0.5, 3, 1, 0.5),
       horizon = num("Horizon / explosion time", 0.5, 2, 1.5, 0.1),
       n_paths = num("Paths drawn", 1, 50, 30, 1)),
  function(v) ryule_draw(v$shape, v$rate, v$horizon, v$n_paths, n_sim = 30000))

chapter("8 New processes", "8.3 Echo",
  list(rate = num("Rate of originals", 0.5, 5, 2, 0.5),
       p = num("Probability of an echo", 0, 1, 0.9, 0.05),
       ratio = num("Ratio", 1.2, 5, 2, 0.1),
       t_max = num("Time horizon", 5, 40, 20, 5)),
  function(v) echo_draw(v$rate, v$p, v$ratio, v$t_max, n_sim = 2000))

chapter("8 New processes", "8.4 Evolving Galton-Watson",
  list(m = num("Children of the first one", 0.5, 1.5, 0.9, 0.05),
       mutation = num("Mutation", 0, 0.4, 0.1, 0.02),
       n_gen = num("Generations", 10, 60, 50, 5),
       n_paths = num("Paths drawn", 1, 50, 300, 1)),
  function(v) evo_draw(v$m, v$mutation, v$n_gen, v$n_paths, n_sim = 1000))

chapter("8 New processes", "8.5 Coral",
  list(pull = num("Pull", 0, 0.99, 0.95, 0.01),
       n = num("Points", 500, 4000, 4000, 500)),
  function(v) coral_draw(v$pull, v$n, n_sim = 3))

chapter("8 New processes", "8.6 Matryoshka walk",
  list(p = num("Probability of a copy", 0, 1, 0.9, 0.05),
       k = num("Doublings", 6, 12, 10, 1),
       n_paths = num("Paths drawn", 1, 50, 10, 1)),
  function(v) matryoshka_draw(v$p, v$k, v$n_paths, n_sim = 500))

chapter("8 New processes", "8.7 Bloodhound",
  list(radius = num("Radius", 4, 14, 10, 1),
       nose = num("Nose", 0, 1, 0.5, 0.1)),
  function(v) hound_draw(v$radius, v$nose, n_sim = 300))

chapter("8 New processes", "8.8 Hourglass",
  list(rate = num("Turns per unit of time", 0.1, 5, 1, 0.1),
       full = num("Running time", 0.5, 5, 2, 0.5),
       t_max = num("Time horizon", 5, 50, 30, 5)),
  function(v) hourglass_draw(v$rate, v$full, v$t_max, n_sim = 2000))

chapter("8 New processes", "8.9 Moth",
  list(angle = num("Angle to the lamp", 0, 180, 75, 1),
       noise = num("Error", 0, 180, 40, 5),
       hop = num("Step length", 0.02, 0.5, 0.1, 0.02),
       n = num("Steps", 100, 2000, 600, 100)),
  function(v) moth_draw(v$angle, v$noise, v$hop, v$n))

chapter("8 New processes", "8.10 Origami",
  list(n = num("Folds", 1, 14, 8, 1)),
  function(v) origami_draw(v$n, n_sim = 2000))

chapter("8 New processes", "8.11 Sunflower",
  list(n = num("Seeds", 500, 3000, 1500, 250),
       founders = num("Founders", 5, 100, 30, 5),
       parents = num("Parents", 1, 6, 3, 1),
       mutation = num("Mutation", 0, 0.1, 0, 0.005),
       angle = num("Angle", 90, 180, 137.5, 0.1)),
  function(v) sunflower_draw(v$n, v$founders, v$parents, v$mutation, v$angle, n_sim = 2))

chapter("8 New processes", "8.12 Drunk planet",
  list(kick = num("Strength of the kicks", 0.05, 0.3, 0.07, 0.01)),
  function(v) planet_draw(v$kick, n_sim = 1000))

chapter("8 New processes", "8.13 Monkey with a backspace key",
  list(m = num("Letters in the word", 1, 4, 3, 1),
       k = num("Letters on the keyboard", 2, 6, 4, 1),
       b = num("Share of backspaces", 0.05, 0.95, 0.6, 0.05)),
  function(v) monkey_draw(v$m, v$k, v$b, n_sim = 500))

chapter("8 New processes", "8.14 Burning bridges",
  list(p = num("Chance that a bridge burns", 0.1, 1, 1, 0.05),
       n_max = num("Longest walk", 200, 2000, 1000, 100)),
  function(v) bridges_draw(v$p, v$n_max, n_sim = 60))

chapter("8 New processes", "8.15 Love chase",
  list(n = num("People", 2, 300, 60, 1),
       t_max = num("Duration", 1, 30, 15, 1)),
  function(v) love_draw(v$n, v$t_max, n_sim = 500))

chapter("8 New processes", "8.16 Spider",
  list(n = num("Threads", 0, 2000, 400, 50),
       corners = num("Corners", 3, 30, 5, 1)),
  function(v) spider_draw(v$n, v$corners, n_sim = 5))

chapter("8 New processes", "8.17 Drunk sailors",
  list(n = num("Sailors", 2, 100, 30, 1),
       heavy = num("How top-heavy", 0, 3, 1.2, 0.1),
       stagger = num("Staggering", 0.5, 2, 1, 0.1)),
  function(v) sailors_draw(v$n, v$heavy, v$stagger, n_sim = 100))

chapter("8 New processes", "8.18 Zeno's drunk tortoise",
  list(speed = num("Speed of Achilles", 0.5, 8, 1, 0.5),
       stagger = num("Staggering of the tortoise", 0.2, 3, 1, 0.1),
       start = num("Distance at the start", 0, 50, 6, 1),
       stages = num("Stages", 2, 100, 25, 1)),
  function(v) zeno_draw(v$speed, v$stagger, v$start, v$stages, n_sim = 2000))

chapter("8 New processes", "8.19 Noon gun",
  list(n = num("People", 3, 60, 20, 1),
       error = num("Error in minutes", 0.1, 5, 1, 0.1),
       days = num("Days", 50, 1000, 500, 50)),
  function(v) town_draw(v$n, v$error, v$days, n_sim = 60))

chapter("8 New processes", "8.20 Drunk die",
  list(rolls = num("Rolls", 5, 2000, 150, 5)),
  function(v) die_draw(v$rolls, n_sim = 20000))

chapter("8 New processes", "8.21 Worn-out Galton board",
  list(rows = num("Rows of pegs", 2, 20, 12, 1),
       a = num("Hardness of the pegs", 0.05, 20, 0.5, 0.05),
       balls = num("Balls", 1, 5000, 2000, 100)),
  function(v) worn_draw(v$rows, v$a, v$balls, n_sim = 500))

chapter("8 New processes", "8.22 Earworm",
  list(notes = num("Notes", 3, 12, 8, 1),
       a = num("Curiosity", 0.01, 3, 0.1, 0.01),
       n = num("Length of the tune", 20, 300, 100, 10)),
  function(v) earworm_draw(v$notes, v$a, v$n, n_sim = 1000))

chapter("8 New processes", "8.23 Hungry fish",
  list(n = num("Fish", 2, 60, 20, 1),
       largest = num("Size of the largest", 1, 50, 10, 1)),
  function(v) fish_draw(v$n, v$largest, n_sim = 2000))

chapter("8 New processes", "8.24 Volleyball",
  list(a = num("Team A wins on its own serve", 0.05, 0.95, 0.35, 0.05),
       b = num("Team B wins on its own serve", 0.05, 0.95, 0.35, 0.05),
       n_sets = num("Sets drawn", 1, 30, 8, 1)),
  function(v) volley_draw(v$a, v$b, v$n_sets, n_sim = 500))

chapter("8 New processes", "8.25 Fire, water, grass",
  list(fire = num("Fire", 1, 30, 20, 1),
       water = num("Water", 1, 30, 20, 1),
       grass = num("Grass", 1, 30, 20, 1)),
  function(v) types_draw(v$fire, v$water, v$grass, n_sim = 60))

chapter("8 New processes", "8.26 Ljubljana dragon",
  list(n = num("Folds", 1, 14, 11, 1),
       wrong = num("Mistakes", 0, 0.5, 0.02, 0.01)),
  function(v) dragon_draw(v$n, v$wrong, n_sim = 100))

chapter("8 New processes", "8.27 River of seven names",
  list(width = num("Width of the map", 20, 160, 80, 10),
       rows = num("Way to the sea", 30, 300, 150, 10),
       sink = num("Sinks", 0, 0.5, 0.05, 0.01),
       rise = num("Comes up", 0.01, 0.5, 0.1, 0.01)),
  function(v) rivers_draw(v$width, v$rows, v$sink, v$rise, n_sim = 5))

chapter("8 New processes", "8.28 Shonen hero",
  list(worse = num("Next villain: times as strong", 1.1, 5, 1.5, 0.1),
       training = num("Training: times as strong", 1.1, 5, 2, 0.1),
       episodes = num("Episodes", 10, 300, 60, 10)),
  function(v) hero_draw(v$worse, v$training, v$episodes, n_sim = 50))

chapter("8 New processes", "8.29 Time loop",
  list(n = num("Dangers in a day", 1, 40, 25, 1),
       q = num("An unknown danger kills", 0.1, 0.9, 0.5, 0.1),
       forget = num("Forget each night", 0.01, 0.3, 0.05, 0.01)),
  function(v) loop_draw(v$n, v$q, v$forget, n_sim = 50))

chapter("8 New processes", "8.30 Crossing a street in Hanoi",
  list(lanes = num("Lanes", 1, 10, 6, 1),
       rate = num("Bikes per second in each lane", 0.1, 1, 0.6, 0.05),
       step = num("Seconds for one lane", 0.5, 1.5, 1, 0.1)),
  function(v) hanoi_draw(v$lanes, v$rate, v$step, n_sim = 100))

chapter("8 New processes", "8.31 Songkran",
  list(n = num("People", 2, 150, 41, 1)),
  function(v) songkran_draw(v$n, n_sim = 300))

chapter("8 New processes", "8.32 Amidakuji",
  list(n = num("People", 2, 20, 8, 1),
       rungs = num("Rungs", 1, 300, 24, 1)),
  function(v) amida_draw(v$n, v$rungs, n_sim = 1000))

chapter("8 New processes", "8.33 Red envelopes",
  list(n = num("People", 2, 50, 10, 1),
       money = num("Money", 10, 1000, 100, 10)),
  function(v) envelope_draw(v$n, v$money, n_sim = 20000))

chapter("8 New processes", "8.34 Ikat",
  list(size = num("Size of the pattern", 10, 120, 60, 5),
       slip = num("Slip of the threads", 0, 8, 2, 0.25)),
  function(v) ikat_draw(v$size, v$slip, n_sim = 500))

chapter("8 New processes", "8.35 Archipelago",
  list(level = num("Sea level", -3, 3, 1, 0.1),
       rough = num("Roughness", 2, 14, 6, 1)),
  function(v) archipelago_draw(v$level, v$rough, n_sim = 16))

chapter("8 New processes", "8.36 Kolam",
  list(w = num("Dots in a row", 2, 20, 9, 1),
       h = num("Rows", 2, 14, 9, 1)),
  function(v) kolam_draw(v$w, v$h, n_sim = 40))

chapter("9 Bizarre processes", "9.1 Procrastinator",
  list(eagerness = num("Eagerness", 0.2, 5, 1, 0.2),
       delay = num("Mean postponement", 0.5, 3, 1, 0.5),
       t_max = num("Time horizon", 5, 60, 25, 5)),
  function(v) procr_draw(v$eagerness, v$delay, v$t_max, n_sim = 2000))

chapter("9 Bizarre processes", "9.2 Time traveller",
  list(trip = num("Probability of a trip", 0.02, 0.3, 0.05, 0.01),
       n = num("Steps", 50, 1000, 400, 50)),
  function(v) travel_draw(v$trip, v$n, n_sim = 1500))

chapter("9 Bizarre processes", "9.3 Adrenaline walk",
  list(gain = num("Gain", 1, 2, 1.2, 0.05),
       n = num("Steps", 50, 1000, 500, 50),
       n_paths = num("Paths drawn", 1, 50, 20, 1)),
  function(v) adren_draw(v$gain, v$n, v$n_paths, n_sim = 2000))

chapter("9 Bizarre processes", "9.4 Snake",
  list(straight = num("Probability of going straight", 0, 0.95, 1 / 3, 0.01),
       n = num("Steps", 5000, 50000, 50000, 5000)),
  function(v) snake_draw(v$straight, v$n))

chapter("9 Bizarre processes", "9.5 Galaxy",
  list(originals = num("Original stars", 5, 100, 40, 5),
       p = num("Probability of an echo", 0.5, 1, 0.98, 0.01),
       ratio = num("Ratio", 1.02, 1.5, 1.05, 0.01),
       twist = num("Twist", -0.5, 0.5, 0.15, 0.05),
       core = num("Radius of the centre", 0.05, 1, 0.12, 0.01)),
  function(v) galaxy_draw(v$originals, v$p, v$ratio, v$twist, v$core, n_sim = 1000))

chapter("9 Bizarre processes", "9.6 Daydream",
  list(drift = num("Drift", 0, 0.5, 0.06, 0.02),
       n = num("Sweeps", 20, 400, 400, 20),
       L = num("Canvas size", 40, 120, 100, 20)),
  function(v) dream_draw(v$drift, v$n, v$L, n_sim = 2))

chapter("9 Bizarre processes", "9.7 Drunk ant",
  list(mistakes = num("Probability of a mistake", 0, 0.02, 0.001, 0.0005),
       n = num("Steps", 1000, 20000, 15000, 1000),
       n_paths = num("Paths drawn", 1, 50, 8, 1)),
  function(v) ant_draw(v$mistakes, v$n, v$n_paths))

# --- The app ------------------------------------------------------------------

control_id <- function(key, name) paste(key, name, sep = "_")

chapter_tab <- function(key) {
  ch <- chapters[[key]]
  controls <- lapply(names(ch$controls), function(n) ch$controls[[n]](control_id(key, n)))
  tabPanelBody(key, do.call(flowLayout, c(unname(controls), list(cellArgs = list(style = "width: 210px;")))),
               plotOutput(control_id(key, "plot"), height = "400px"))
}

families <- vapply(chapters, function(ch) ch$family, "")
titles <- vapply(chapters, function(ch) ch$title, "")
menu <- lapply(split(names(chapters), families), function(k) setNames(as.list(k), titles[k]))

ui <- fluidPage(
  title = "Random processes",
  h2("Random processes"),
  fluidRow(
    column(4, selectInput("chapter", NULL, menu, width = "100%")),
    column(2, actionButton("again", "New realisation"))),
  do.call(tabsetPanel, c(list(id = "tabs", type = "hidden"), lapply(names(chapters), chapter_tab))),
  p(span("Blue", style = paste0("font-weight:bold;color:", BLUE)), "is simulated,",
    span("orange", style = paste0("font-weight:bold;color:", ORANGE)),
    "is theory, unless the legend says otherwise."))

server <- function(input, output, session) {
  observeEvent(input$chapter, updateTabsetPanel(session, "tabs", input$chapter))
  lapply(names(chapters), function(key) {
    ch <- chapters[[key]]
    output[[control_id(key, "plot")]] <- renderPlot({
      set.seed(1 + input$again)   # same sliders, same picture, until the button is pressed
      three_panels()
      ch$draw(lapply(setNames(nm = names(ch$controls)), function(n) input[[control_id(key, n)]]))
    }, res = 100)
  })
}

shinyApp(ui, server)
