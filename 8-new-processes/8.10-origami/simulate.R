# Chapter 8.10 - Origami: the functions. Parameters are in run.R.

# A strip of paper is the interval from 0 to 1. It is folded n times, each time at
# a uniformly random place of what is left. `crease` = the ends of the strip and
# all its creases (places on the unfolded strip), `at` = where they lie on the
# folded strip, `length` = the length of the folded strip after 0, 1, ... n folds.
origami <- function(n, half = FALSE) {
  crease <- c(0, 1)
  at <- c(0, 1)
  len <- 1
  lens <- 1
  for (i in seq_len(n)) {
    cut <- len * if (half) 0.5 else runif(1)
    a <- head(at, -1)
    b <- tail(at, -1)
    cross <- which((a - cut) * (b - cut) < 0)     # layers that go through the cut
    share <- (cut - a[cross]) / (b[cross] - a[cross])
    new <- crease[cross] + share * (crease[cross + 1] - crease[cross])
    o <- order(c(crease, new))
    at <- abs(c(at, rep(cut, length(new)))[o] - cut)
    crease <- c(crease, new)[o]
    len <- max(cut, len - cut)
    lens <- c(lens, len)
  }
  list(crease = crease, at = at, length = lens)
}

# Number of layers of paper above the place x of the folded strip.
layers <- function(strip, x) {
  a <- head(strip$at, -1)
  b <- tail(strip$at, -1)
  findInterval(x, sort(pmin(a, b))) - findInterval(x, sort(pmax(a, b)))
}

# Mean number of creases after n folds.
origami_creases <- function(n) ((2 * log(2))^n - 1) / (2 * log(2) - 1)

# Figure: where is each piece of paper? | how long is it? | how many creases?
origami_draw <- function(n = 8, n_sim = 5000) {
  s <- origami(n)
  plot(s$crease, s$at, type = "l", col = BLUE, lwd = 1.6, main = paste("The strip after", n, "folds"),
       xlab = "place on the unfolded strip", ylab = "place on the folded strip", ylim = c(0, 1.15 * max(s$at)))
  rug(s$crease, col = ORANGE, ticksize = 0.04, lwd = 1)
  key("topright", "crease", ORANGE, lwd = 1.5)

  lens <- replicate(n_sim, prod(pmax(u <- runif(n), 1 - u)))
  mu <- n * (log(2) - 1)
  sd <- sqrt(n * (1 - 2 * log(2)^2))
  plot_density(lens, function(x) dlnorm(x, mu, sd), main = paste("Length after", n, "folds"),
               xlab = "length", theory = "log-normal approx.")
  abline(v = 2^-n, lty = 2, col = GREY)

  at <- 0:12
  C <- sapply(at, function(k) mean(replicate(max(40, n_sim / 25), length(origami(k)$crease) - 2)))
  plot_compare(at, C + 1, origami_creases(at) + 1, log = "y", main = "Number of creases", xlab = "folds",
               ylab = "creases + 1 (log scale)", ylim = c(1, 2^13))
  lines(at, 2^at, lty = 2, col = GREY)
  text(7, 2^7, "always in half", pos = 2, col = "#666666")
}
