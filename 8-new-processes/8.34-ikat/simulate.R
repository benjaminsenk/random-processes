# Chapter 8.34 - Ikat: the functions. Parameters are in run.R.

# A design: colour number (1 to 5) at the place (x, y). It repeats with period `size`.
ikat_design <- function(x, y, size) {
  a <- abs((x / size) %% 1 - 0.5) * 2
  b <- abs((y / size) %% 1 - 0.5) * 2
  r <- a + b
  i <- 1 + (r > 0.28) + (r > 0.55) + (r > 0.8) + (r > 1.15)
  ifelse(i == 5 & (1 - a) + (1 - b) < 0.35, 3, i)
}
# The threads are dyed first, and then they slip: each thread lies higher or lower than
# the one before it, by a normal amount with standard deviation `slip`.
ikat_shift <- function(threads, slip) cumsum(c(0, slip * rnorm(threads - 1)))
ikat_cloth <- function(threads, height, size, slip) {
  s <- ikat_shift(threads, slip)
  t(vapply(seq_len(threads), function(i) ikat_design(i, seq_len(height) + s[i], size), numeric(height)))
}
# Contrast of a wave with the given wavelength, on average over many cloths, at the
# distance x (in threads) from the first thread.
ikat_contrast <- function(x, wavelength, slip) exp(-2 * pi^2 * slip^2 * x / wavelength^2)

# Figure: the design | the cloth | what survives?
ikat_draw <- function(size = 60, slip = 2, n_sim = 5000) {
  cols <- c("#f6efe0", "#c2272d", "#f2b632", "#1d3f8f", "#0f7a5a")
  show <- function(z, main) {
    empty_map(c(0, 240), c(0, 240), main)
    image(0:240, 0:240, z, col = cols, zlim = c(1, 5), add = TRUE)
  }
  show(ikat_cloth(240, 240, size, 0), "The design")
  show(ikat_cloth(240, 240, size, slip), "The cloth")
  x <- 0:240
  S <- replicate(n_sim, ikat_shift(241, slip))
  L <- size * c(1, 0.5, 0.25)
  hue <- c(BLUE, ORANGE, AQUA)
  plot(NULL, xlim = c(0, 240), ylim = c(-0.1, 1.3), main = "What survives?", xlab = "distance (threads)", ylab = "contrast, mean of many cloths")
  for (j in 1:3) {
    k <- seq(1, 241, 12)
    points(x[k], rowMeans(cos(2 * pi * S / L[j]))[k], pch = 15, col = hue[j])
    lines(x, ikat_contrast(x, L[j], slip), col = hue[j], lwd = 2)
  }
  key("topright", paste("pattern of size", round(L)), hue, lwd = 2)
}
