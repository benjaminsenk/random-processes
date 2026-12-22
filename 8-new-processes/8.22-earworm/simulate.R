# Chapter 8.22 - Earworm: the functions. Parameters are in run.R.

# A tune on `notes` notes. After note i comes another note j, with a probability
# proportional to a + (how often j has followed i so far).
earworm <- function(n, notes, a) {
  count <- matrix(0, notes, notes)
  x <- integer(n)
  x[1] <- sample.int(notes, 1)
  for (t in seq_len(n - 1)) {
    i <- x[t]
    j <- sample.int(notes, 1, prob = replace(a + count[i, ], i, 0))
    count[i, j] <- count[i, j] + 1
    x[t + 1] <- j
  }
  x
}

# The same tunes in another way: first all the habits, then a Markov chain.
# Each row has the Dirichlet(a, ..., a) distribution on the other notes.
earworm_habits <- function(notes, a) {
  g <- matrix(rgamma(notes^2, a), notes)
  diag(g) <- 0
  g / rowSums(g)
}
earworm_markov <- function(n, notes, a) {
  P <- earworm_habits(notes, a)
  x <- integer(n)
  x[1] <- sample.int(notes, 1)
  for (t in seq_len(n - 1)) x[t + 1] <- sample.int(notes, 1, prob = P[x[t], ])
  x
}

# Does the tune go on in the same way, the first time that a note comes again?
earworm_repeats <- function(notes, a) {
  x <- earworm(notes + 2, notes, a)
  second <- which(duplicated(x))[1]
  x[second + 1] == x[match(x[second], x) + 1]
}
earworm_same <- function(notes, a) (a + 1) / ((notes - 1) * a + 1)

# Figure: two tunes | the habits settle down | does it repeat itself?
earworm_draw <- function(notes = 8, a = 0.1, n = 100, n_sim = 3000) {
  plot(NULL, xlim = c(0, n), ylim = c(0.5, 2 * notes + 3), yaxt = "n", main = "Two tunes", xlab = "time", ylab = "note")
  for (k in 0:1) {
    x <- earworm(n, notes, c(a, 1000)[k + 1]) + (1 - k) * (notes + 1)
    rect(seq_len(n) - 1, x - 0.4, seq_len(n) - 0.1, x + 0.4, col = c(BLUE, GREY)[k + 1], border = NA)
  }
  key("top", c("earworm", "no memory"), c(BLUE, GREY), pch = 15, horiz = TRUE)

  long <- 3000
  x <- earworm(long, notes, a)
  i <- which.max(tabulate(x, notes))
  after <- x[which(x[-long] == i) + 1]
  m <- length(after)
  share <- sapply(seq_len(notes), function(j) cumsum(after == j) / seq_len(m))
  plot(NULL, xlim = c(1, m), ylim = c(0, 1.15), log = "x", main = "What follows the most frequent note?",
       xlab = "times it was played (log scale)", ylab = "share of each follower")
  matlines(seq_len(m), share, lty = 1, lwd = 2, col = c(BLUE, ORANGE, AQUA, GREY))

  at <- c(0.03, 0.1, 0.3, 1, 3, 10)
  sim <- vapply(at, function(v) mean(replicate(n_sim, earworm_repeats(notes, v))), 1)
  fine <- exp(seq(log(0.03), log(10), length.out = 60))
  plot_compare(at, sim, earworm_same(notes, fine), x_theory = fine, log = "x", main = "Does it go on as before?",
               xlab = "curiosity a (log scale)", ylab = "probability", ylim = c(0, 1.1), where = "topright")
  abline(h = 1 / (notes - 1), lty = 2, col = GREY)
  text(0.03, 1 / (notes - 1), "no memory", adj = c(0, -0.6), col = "#666666")
}
