# Chapter 8.26 - Ljubljana dragon: the functions. Parameters are in run.R.

# Fold a strip of paper in half, again and again. folds = +1 or -1 for each fold.
# Then open every crease to a right angle. Returns the turns: +1 left, -1 right.
dragon_turns <- function(folds) {
  t <- numeric(0)
  for (f in rev(folds)) t <- c(t, f, -rev(t))
  t
}
# The path of the dragon, as complex numbers. All pieces have length 1.
dragon_path <- function(turns) cumsum(c(0, 1, 1i^cumsum(turns)))
# Each crease snaps to the wrong side with probability wrong.
dragon_snap <- function(turns, wrong) turns * ifelse(runif(length(turns)) < wrong, -1, 1)

# Exact mean of the squared distance from tail to head, for any given turns.
# (For the turns of a dragon it is always the number of pieces: see the theorem.)
dragon_mean_square <- function(turns, wrong) {
  k <- 1 - 2 * wrong
  A <- 1 + 0i
  M <- 1
  for (t in turns) {
    A <- 1 + Conj(1i * t * k) * A
    M <- M + 2 * Re(A) - 1
  }
  M
}

# Figure: a dragon | the same dragon with mistakes | from tail to head
dragon_draw <- function(n = 11, wrong = 0.02, n_sim = 1000) {
  folds <- sample(c(-1, 1), n, replace = TRUE)
  t <- dragon_turns(folds)
  show <- function(t, main) {
    z <- dragon_path(t)
    m <- length(z)
    empty_map(range(Re(z)), range(Im(z)) + c(0, 0.15) * diff(range(Im(z))), main)
    col <- colorRampPalette(c("#bfe3c0", AQUA, "#0b4f36"))(m)
    # cut the corners, so that one can see that the dragon never crosses itself
    mid <- (z[-1] + z[-m]) / 2
    segments(Re(mid[-(m - 1)]), Im(mid[-(m - 1)]), Re(mid[-1]), Im(mid[-1]), col = col, lwd = 1.6)
    points(Re(z[c(1, m)]), Im(z[c(1, m)]), pch = 16, col = c(INK, ORANGE), cex = 1.4)
    key("topleft", c("tail", "head"), c(INK, ORANGE), pch = 16)
  }
  show(t, paste("A dragon of", 2^n, "pieces"))
  show(dragon_snap(t, wrong), paste0("The same, with ", 100 * wrong, "% mistakes"))

  at <- c(0, 0.01, 0.03, 0.1, 0.2, 0.3, 0.4, 0.5)
  d <- lapply(at, function(p) replicate(n_sim, Mod(tail(dragon_path(dragon_snap(t, p)), 1))) / 2^(n / 2))
  plot(NULL, xlim = c(0, 0.5), ylim = c(0, 2.6), main = "From tail to head", xlab = "share of mistakes", ylab = "distance / square root of the length")
  for (i in seq_along(at)) {
    q <- quantile(d[[i]], c(0.05, 0.95))
    segments(at[i], q[1], at[i], q[2], col = fade(BLUE, 0.45), lwd = 7)
  }
  points(at, sqrt(vapply(d, function(v) mean(v^2), 1)), pch = 15, col = BLUE, cex = 1.2)
  fine <- seq(0, 0.5, 0.01)
  lines(fine, sqrt(vapply(fine, function(p) dragon_mean_square(t, p), 1) / 2^n), col = ORANGE, lwd = 2)
  key("topright", c("root mean square", "theory", "90% of the dragons"), c(BLUE, ORANGE, fade(BLUE, 0.45)), pch = c(15, NA, 15), lwd = c(NA, 2, NA))
}
