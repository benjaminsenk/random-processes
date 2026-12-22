# Chapter 8.23 - Hungry fish: the functions. Parameters are in run.R.

# Two random fish meet, again and again. One eats the other: a fish of size a eats
# one of size b with probability a / (a + b), and then has the size a + b.
# Returns the sizes after each meal (one row for each), the last fish, and its meals.
fish_pond <- function(size) {
  n <- length(size)
  S <- matrix(0, n, n)
  S[1, ] <- size
  meals <- numeric(n)
  alive <- seq_len(n)
  for (i in seq_len(n - 1)) {
    two <- alive[sample.int(length(alive), 2)]
    if (runif(1) < size[two[1]] / sum(size[two])) two <- rev(two)
    eaten <- two[1]
    eater <- two[2]
    size[eater] <- size[eater] + size[eaten]
    size[eaten] <- 0
    meals[eater] <- meals[eater] + 1
    alive <- alive[alive != eaten]
    S[i + 1, ] <- size
  }
  list(sizes = S, last = alive, meals = meals[alive])
}
# Mean number of meals of the last fish.
fish_meals <- function(n) vapply(n, function(n) 2 * sum(1 / seq_len(n)) - 2, numeric(1))

# Figure: one pond | who is left? | how many meals?
fish_draw <- function(n = 20, largest = 10, n_sim = 5000) {
  size <- seq(1, largest, length.out = n)
  p <- fish_pond(size)
  S <- p$sizes / sum(size)
  S[S == 0] <- NA
  plot(NULL, xlim = c(0, n - 1), ylim = c(0, 1.1), main = paste("A pond with", n, "fish"), xlab = "meals so far", ylab = "size (share of all)")
  matlines(0:(n - 1), S, lty = 1, col = fade(BLUE, 0.6))
  lines(0:(n - 1), S[, p$last], col = ORANGE, lwd = 3)
  key("topleft", c("the last fish", "the others"), c(ORANGE, BLUE), lwd = c(3, 1.5))

  last <- tabulate(replicate(n_sim, fish_pond(size)$last), n) / n_sim
  plot_compare(size, last, size / sum(size), main = "Who is left in the end?", xlab = "size at the start", ylab = "probability",
               ylim = c(0, 1.5 * max(last)))

  at <- c(2, 5, 10, 20, 50, 100)
  sim <- vapply(at, function(m) mean(replicate(max(100, n_sim / 10), fish_pond(rep(1, m))$meals)), 1)
  fine <- 2:100
  plot_compare(at, sim, fish_meals(fine), x_theory = fine, log = "x", main = "Meals of the last fish",
               xlab = "fish at the start (log scale)", ylab = "mean number", ylim = c(0, 11))
}
