# Chapter 8.13 - Monkey with a backspace key: the functions. Parameters are in run.R.

# The screen shows the first `good` letters of the word, and then `bad` other
# letters. The monkey is done when good = m and bad = 0. It hits backspace with
# probability b, and otherwise one of the k letters. Returns the number of letters
# on the screen after each key, until it is done.
monkey_path <- function(m, k, b, max_keys = 1e5) {
  key <- runif(max_keys)
  good <- bad <- 0
  len <- integer(max_keys)
  right <- b + (1 - b) / k
  for (i in seq_len(max_keys)) {
    if (key[i] < b) {
      if (bad > 0) bad <- bad - 1 else if (good > 0) good <- good - 1
    } else if (bad == 0 && key[i] < right) good <- good + 1
    else bad <- bad + 1
    len[i] <- good + bad
    if (good == m && bad == 0) return(list(length = c(0, len[1:i]), keys = i))
  }
  list(length = c(0, len), keys = Inf)
}

# Many monkeys at once: number of keys until done (Inf: not within max_keys).
monkey_keys <- function(n, m, k, b, max_keys = 1e4) {
  good <- bad <- numeric(n)
  keys <- rep(Inf, n)
  who <- seq_len(n)
  for (i in seq_len(max_keys)) {
    u <- runif(length(who))
    del <- u < b
    ok <- !del & bad == 0 & u < b + (1 - b) / k
    wrong <- !del & !ok
    shorter <- del & bad == 0 & good > 0
    bad <- bad - (del & bad > 0) + wrong
    good <- good + ok - shorter
    done <- good == m & bad == 0
    if (any(done)) {
      keys[who[done]] <- i
      who <- who[!done]
      good <- good[!done]
      bad <- bad[!done]
      if (!length(who)) break
    }
  }
  keys
}

# Probability that the word ever appears.
monkey_prob <- function(m, k, b) {
  vapply(b, function(b) {
    a <- (1 - b) / k
    wrong <- (1 - b) * (k - 1) / k
    back <- min(1, b / (1 - b))
    p <- 1
    f <- 1
    for (j in seq_len(m)) {
      f <- a / (1 - wrong * back - b * f)        # from j - 1 right letters to j
      p <- p * f
    }
    p
  }, numeric(1))
}
# Mean number of keys (infinite for b <= 1/2).
monkey_mean <- function(m, k, b) {
  vapply(b, function(b) {
    if (b <= 0.5) return(Inf)
    a <- (1 - b) / k
    e <- 0
    total <- 0
    for (j in seq_len(m)) {
      e <- (1 + (1 - b) * (k - 1) / k / (2 * b - 1) + b * e) / a
      total <- total + e
    }
    total
  }, numeric(1))
}
monkey_best <- function(m, k) optimize(function(b) log(monkey_mean(m, k, b)), c(0.5 + 1e-6, 0.95), tol = 1e-9)$minimum

# Figure: one monkey | does it ever succeed? | how long does it take?
monkey_draw <- function(m = 3, k = 4, b = 0.6, n_sim = 1000) {
  p <- monkey_path(m, k, b, 20000)
  plot(seq_along(p$length) - 1, p$length, type = "s", col = BLUE, main = "One monkey", xlab = "keys pressed",
       ylab = "letters on the screen", ylim = c(0, 1.2 * max(p$length)))
  abline(h = m, lty = 2, col = GREY)
  if (is.finite(p$keys)) points(p$keys, m, pch = 16, cex = 1.5, col = ORANGE)
  key("topleft", if (is.finite(p$keys)) "done!" else "not yet done", ORANGE, pch = 16)

  at <- seq(0.05, 0.45, 0.05)
  sim <- vapply(at, function(v) mean(is.finite(monkey_keys(n_sim, m, k, v, 3000))), 1)
  fine <- seq(0.01, 0.99, 0.01)
  plot_compare(at, sim, monkey_prob(m, k, fine), x_theory = fine, main = "Does it ever write the word?",
               xlab = "share of backspaces", ylab = "probability", ylim = c(0, 1.3), xlim = c(0, 1))
  abline(v = 0.5, lty = 2, col = GREY)

  at <- c(0.58, 0.62, 0.66, 0.7, 0.75, 0.8)
  sim <- vapply(at, function(v) { x <- monkey_keys(200, m, k, v, 30000); if (all(is.finite(x))) mean(x) else NA }, 1)
  fine <- seq(0.505, 0.85, 0.005)
  best <- monkey_best(m, k)
  plot_compare(at, sim, monkey_mean(m, k, fine), x_theory = fine, log = "y", main = "How long does it take?",
               xlab = "share of backspaces", ylab = "mean number of keys (log scale)", yaxt = "n", xlim = c(0.5, 0.85),
               ylim = c(0.7, 3) * range(monkey_mean(m, k, fine)))
  ticks <- 10^(0:9)
  axis(2, at = ticks, labels = parse(text = paste0("10^", 0:9)), las = 1)
  abline(v = best, lty = 2, col = GREY)
  text(best, 0.8 * min(monkey_mean(m, k, fine)), sprintf("best: %.3f", best), pos = 4, col = "#666666")
}
