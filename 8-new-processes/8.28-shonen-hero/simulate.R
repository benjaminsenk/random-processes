# Chapter 8.28 - Shonen hero: the functions. Parameters are in run.R.

# In each episode the hero (power h) fights a villain (power v), and wins with
# probability h^k / (h^k + v^k). After a victory comes a new villain, `worse` times as
# strong as the last one. After a defeat the hero trains, and is `training` times as
# strong. Returns the logarithms (base 10) of the powers before each episode, and the wins.
hero_story <- function(episodes, worse, training, hero = 1, villain = 1, k = 1) {
  a <- log10(worse)
  b <- log10(training)
  h <- v <- numeric(episodes + 1)
  win <- logical(episodes)
  h[1] <- log10(hero)
  v[1] <- log10(villain)
  u <- runif(episodes)
  for (i in seq_len(episodes)) {
    win[i] <- u[i] < 1 / (1 + 10^(k * (v[i] - h[i])))
    h[i + 1] <- h[i] + if (win[i]) 0 else b
    v[i + 1] <- v[i] + if (win[i]) a else 0
  }
  list(hero = h, villain = v, win = win)
}
# Share of victories in the long run, and growth of the power (log10) per episode.
hero_wins <- function(worse, training) log(training) / (log(worse) + log(training))
hero_growth <- function(worse, training) 1 / (1 / log10(worse) + 1 / log10(training))

# Figure: one story | three beginnings | stronger villains
hero_draw <- function(worse = 1.5, training = 2, episodes = 60, n_sim = 200) {
  s <- hero_story(episodes, worse, training)
  t <- 0:episodes
  plot(NULL, xlim = c(0, episodes), ylim = c(0, 1.25 * max(s$hero, s$villain)), yaxt = "n", main = "Power of hero and villain",
       xlab = "episode", ylab = "power (log scale)")
  ticks <- pretty(c(0, max(s$hero, s$villain)), 5)
  ticks <- unique(round(ticks))
  axis(2, at = ticks, labels = parse(text = paste0("10^", ticks)), las = 1)
  lines(t, s$villain, type = "s", col = GREY, lwd = 2)
  lines(t, s$hero, type = "s", col = ORANGE, lwd = 2.5)
  points(which(!s$win), s$hero[which(!s$win) + 1], pch = 4, col = INK, cex = 0.7)
  key("topleft", c("hero", "villain", "defeat"), c(ORANGE, GREY, INK), lwd = c(2.5, 2, NA), pch = c(NA, NA, 4))

  long <- 3000
  plot(NULL, xlim = c(1, long), ylim = c(0, 1.25), log = "x", main = "Share of victories", xlab = "episodes (log scale)", ylab = "share")
  cols <- c(AQUA, BLUE, ORANGE)
  start <- c(1e6, 1, 1e-6)
  for (j in 1:3) for (r in 1:4) {
    w <- hero_story(long, worse, training, start[j])$win
    lines(seq_len(long), cumsum(w) / seq_len(long), col = fade(cols[j], 0.7))
  }
  abline(h = hero_wins(worse, training), lty = 2, lwd = 2, col = INK)
  key("topright", c("born strong", "born equal", "born weak", "theory"), c(cols, INK), lwd = 2, lty = c(1, 1, 1, 2), ncol = 2)

  w <- c(1.1, 1.25, 1.5, 2, 3, 5)
  sim <- vapply(w, function(x) mean(replicate(n_sim / 10, tail(hero_story(2000, x, training)$hero, 1))) / 2000, 1)
  fine <- seq(1.05, 5, 0.05)
  plot_compare(w, sim, hero_growth(fine, training), x_theory = fine, main = "Stronger villains, stronger hero", xlab = "each villain is ... times as strong",
               ylab = "zeros gained per episode", ylim = c(0, 0.35))
  abline(h = log10(training), lty = 2, col = GREY)
}
