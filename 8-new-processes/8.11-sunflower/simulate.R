# Chapter 8.11 - Sunflower: the functions. Parameters are in run.R.

# Seed i sits at distance sqrt(i) and angle i * angle (in degrees). The first
# seeds (founders) have colours of their own. Each later seed copies the colour of
# one of its `parents` nearest older seeds, chosen at random, or (with probability
# mutation) gets a brand-new colour. A colour is the number of the seed that had it first.
sunflower <- function(n, founders = 30, parents = 3, mutation = 0, angle = 137.5078) {
  i <- seq_len(n)
  x <- sqrt(i) * cos(i * angle * pi / 180)
  y <- sqrt(i) * sin(i * angle * pi / 180)
  colour <- i
  for (s in i[i > founders]) {
    if (runif(1) < mutation) next
    old <- max(1, s - ceiling(8 * sqrt(s)) - 10):(s - 1)    # only the rim can be near
    d <- (x[old] - x[s])^2 + (y[old] - y[s])^2
    near <- old[order(d)[seq_len(min(parents, length(old)))]]
    colour[s] <- colour[near[sample.int(length(near), 1)]]
  }
  list(x = x, y = y, colour = colour)
}
# The same without growth: rows of always the same number of seeds, as on a cactus.
cactus <- function(n, founders = 30, parents = 3) {
  colour <- seq_len(n)
  for (s in seq_len(n)[-seq_len(founders)]) {
    colour[s] <- colour[max(1, s - founders - 1 + sample.int(parents, 1) - 1)]
  }
  colour
}
# Number of different colours among the seeds of the rim, when there are m seeds.
rim_colours <- function(colour, m, width = 3.5 * sqrt(m)) {
  length(unique(colour[max(1, ceiling(m - width + 1)):m]))
}
sunflower_colours <- function(colour) {
  u <- unique(colour)
  hue <- setNames((seq_along(u) * 0.618034) %% 1, u)
  hsv(hue[as.character(colour)], 0.75, rep(c(0.95, 0.75), length.out = length(u))[match(colour, u)])
}

# Figure: a sunflower | another number of parents | how many colours survive?
sunflower_draw <- function(n = 2000, founders = 30, parents = 3, mutation = 0, angle = 137.5078, n_sim = 10) {
  flower <- function(k, main) {
    s <- sunflower(n, founders, k, mutation, angle)
    r <- sqrt(n)
    empty_map(c(-r, r), c(-r, r) * 1.08, main)
    points(s$x, s$y, pch = 16, cex = 34 / r, col = sunflower_colours(s$colour))
  }
  flower(parents, paste("Parents:", parents))
  other <- if (parents == 1) 3 else 1
  flower(other, paste("Parents:", other))

  at <- unique(round(exp(seq(log(2 * founders), log(n), length.out = 12))))
  rim <- function(f, w) rowMeans(replicate(n_sim, { co <- f(); vapply(at, function(m) rim_colours(co, m, w(m)), 1) }))
  a <- rim(function() sunflower(n, founders, parents, mutation, angle)$colour, function(m) 3.5 * sqrt(m))
  b <- rim(function() cactus(n, founders, parents), function(m) founders)
  plot(at, a, log = "x", type = "o", pch = 15, col = BLUE, ylim = c(0, 1.3 * max(a, b)), main = "Colours on the rim",
       xlab = "seeds (log scale)", ylab = "number of colours")
  lines(at, b, type = "o", pch = 16, col = GREY)
  key("topright", c("sunflower", "cactus (no growth)"), c(BLUE, GREY), pch = c(15, 16), lwd = 1)
}
