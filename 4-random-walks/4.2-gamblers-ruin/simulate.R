# Chapter 4.2 - Gambler's ruin: the functions. Parameters are in run.R.

# Play many games at once, each from its own starting capital, until 0 or target.
ruin_games <- function(start, target, p) {
  x <- start
  time <- numeric(length(x))
  repeat {
    playing <- which(x > 0 & x < target)
    if (length(playing) == 0) break
    x[playing] <- x[playing] + ifelse(runif(length(playing)) < p, 1, -1)
    time[playing] <- time[playing] + 1
  }
  list(won = x == target, time = time)
}

# One game, with the whole path.
ruin_path <- function(start, target, p) {
  x <- start
  while (tail(x, 1) > 0 && tail(x, 1) < target) {
    x <- c(x, tail(x, 1) + if (runif(1) < p) 1 else -1)
  }
  x
}

ruin_fair <- function(p) abs(p - 0.5) < 1e-9
ruin_win_prob <- function(i, target, p) {
  if (ruin_fair(p)) return(i / target)
  r <- (1 - p) / p
  (1 - r^i) / (1 - r^target)
}
ruin_mean_time <- function(i, target, p) {
  if (ruin_fair(p)) return(i * (target - i))
  (i - target * ruin_win_prob(i, target, p)) / (1 - 2 * p)
}

# Figure: games | probability of winning | length of a game.
ruin_draw <- function(start = 10, target = 20, p = 0.48, n_paths = 10, n_sim = 1000) {
  start <- min(start, target - 1)
  games <- replicate(n_paths, ruin_path(start, target, p), simplify = FALSE)
  plot(NULL, xlim = c(0, max(lengths(games))), ylim = c(0, target * 1.2), main = "Games",
       xlab = "round", ylab = "capital")
  abline(h = c(0, target), lty = 2, col = INK)
  for (g in games) {
    n <- length(g)
    colour <- if (g[n] == target) BLUE else GREY
    lines(seq_len(n) - 1, g, col = fade(colour, 0.7), lwd = 1.3)
    points(n - 1, g[n], pch = 16, col = colour)
  }
  key("topright", c("wins", "ruined"), c(BLUE, GREY), pch = 16, horiz = TRUE)

  i <- seq_len(target - 1)
  g <- ruin_games(rep(i, n_sim), target, p)
  by_start <- function(x) rowMeans(matrix(x, target - 1))
  plot_compare(i, by_start(g$won), ruin_win_prob(i, target, p), ylim = c(0, 1.3),
               main = "Probability of winning", xlab = "starting capital", ylab = "probability")
  plot_compare(i, by_start(g$time), ruin_mean_time(i, target, p), main = "Average length of a game",
               xlab = "starting capital", ylab = "rounds")
}
