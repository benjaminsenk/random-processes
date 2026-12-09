# Chapter 7.4 - Ising model: the functions. Parameters are in run.R.

# One sweep over an L x L grid of spins +1 / -1 (L even, opposite sides glued).
# Sites are coloured like a chessboard: all white neighbours of black sites are
# fixed while the black ones are redrawn, so half the grid moves at once.
ising_sweep <- function(S, temperature) {
  L <- nrow(S)
  before <- c(L, seq_len(L - 1))
  after <- c(2:L, 1)
  board <- (row(S) + col(S)) %% 2
  for (half in 0:1) {
    sum_nb <- S[before, ] + S[after, ] + S[, before] + S[, after]
    up <- runif(L * L) < 1 / (1 + exp(-2 * sum_nb / temperature))
    flip <- board == half
    S[flip] <- ifelse(up[flip], 1, -1)
  }
  S
}

ising_random <- function(L) matrix(sample(c(-1, 1), L * L, replace = TRUE), L)

ising_critical <- 2 / log(1 + sqrt(2))   # about 2.269

# Average magnetisation of an infinitely large grid (Onsager, Yang).
ising_magnetisation <- function(temperature) {
  ifelse(temperature >= ising_critical, 0, pmax(0, 1 - sinh(2 / temperature)^-4)^(1 / 8))
}

# Figure: the grid | magnetisation over time | magnetisation and temperature.
ising_draw <- function(temperature = 2.2, L = 64, n_sweeps = 300, n_sim = 200) {
  L <- 2 * ceiling(L / 2)
  S <- ising_random(L)
  m <- numeric(n_sweeps + 1)
  m[1] <- mean(S)
  for (s in seq_len(n_sweeps)) {
    S <- ising_sweep(S, temperature)
    m[s + 1] <- mean(S)
  }
  empty_map(c(0, 1), c(0, 1.08), paste("After", n_sweeps, "sweeps"))
  image((seq_len(L) - 0.5) / L, (seq_len(L) - 0.5) / L, S, col = c("#dbe8fa", BLUE), add = TRUE)
  key("top", c("spin up", "spin down"), c(BLUE, "#b9d2f3"), pch = 15, horiz = TRUE)

  plot(0:n_sweeps, m, type = "l", col = BLUE, lwd = 1.5, ylim = c(-1, 1), main = "Magnetisation of this grid",
       xlab = "sweeps", ylab = "average spin")
  abline(h = 0, lty = 2, col = GREY)

  # For each temperature: start with all spins up, let it settle, then average.
  temps <- seq(1.4, 3.4, by = 0.2)
  size <- min(L, 32)
  sim <- vapply(temps, function(tp) {
    G <- matrix(1, size, size)
    for (s in seq_len(n_sim)) G <- ising_sweep(G, tp)
    total <- 0
    for (s in seq_len(n_sim)) {
      G <- ising_sweep(G, tp)
      total <- total + abs(mean(G))
    }
    total / n_sim
  }, numeric(1))
  fine <- seq(1.4, 3.4, length.out = 400)
  plot_compare(temps, sim, ising_magnetisation(fine), x_theory = fine, ylim = c(0, 1.25),
               main = paste0("|Magnetisation|, ", size, " x ", size, " grid"), xlab = "temperature",
               ylab = "", labels = c("simulated", "infinite grid"), where = "topright")
  abline(v = temperature, col = GREY)
}
