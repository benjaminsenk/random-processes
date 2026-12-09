# Chapter 1.4 - Compound Poisson process: the functions. Parameters: run.R.

# Jump sizes: a random draw, and the distribution function and density of the sum
# of n jumps. size is the mean jump; normal jumps have standard deviation size too.
compound_jumps <- list(
  exponential = list(
    draw = function(n, size) rexp(n, 1 / size),
    psum = function(x, n, size) pgamma(x, n, 1 / size),
    dsum = function(x, n, size) dgamma(x, n, 1 / size)),
  normal = list(
    draw = function(n, size) rnorm(n, size, size),
    psum = function(x, n, size) pnorm(x, n * size, sqrt(n) * size),
    dsum = function(x, n, size) dnorm(x, n * size, sqrt(n) * size))
)

# One path: Poisson jump times, then a running sum of random jumps.
compound_path <- function(lambda, t_max, jump, size) {
  n <- rpois(1, lambda * t_max)
  list(t = c(0, sort(runif(n, 0, t_max))),
       x = c(0, cumsum(compound_jumps[[jump]]$draw(n, size))))
}

# Density of X_t away from 0: average over the number of jumps n >= 1.
compound_density <- function(x, lambda, t, jump, size) {
  n <- 1:qpois(1 - 1e-9, lambda * t)
  colSums(dpois(n, lambda * t) *
            t(sapply(n, function(k) compound_jumps[[jump]]$dsum(x, k, size))))
}

# Figure: paths | distribution of X_t | variance over time.
compound_draw <- function(lambda = 2, jump = "exponential", size = 1, t_max = 10,
                          n_paths = 20, n_sim = 5000) {
  paths <- replicate(n_sim, compound_path(lambda, t_max, jump, size), simplify = FALSE)
  plot_steps(head(paths, n_paths), t_max, function(t) lambda * size * t,
             ylab = expression(X[t]))

  plot_density(steps_at(paths, t_max), function(x) compound_density(x, lambda, t_max, jump, size),
               main = paste("Total at time", t_max), xlab = expression(X[t]))

  tt <- seq(0, t_max, length.out = 11)
  second <- 2 * size^2   # E(jump^2), the same for both kinds of jumps
  plot_compare(tt, sapply(tt, function(t) var(steps_at(paths, t))), lambda * second * tt,
               main = "Variance grows linearly", xlab = "time t", ylab = expression(Var(X[t])))
}
