# Chapter 5.6 - SIR epidemic: the functions. Parameters are in run.R.

# One epidemic. Infections come at rate beta * S * I / N, recoveries at rate gamma * I.
sir_path <- function(N, I0, beta, gamma) {
  S <- N - I0
  I <- I0
  t <- 0
  out <- matrix(NA, 2 * N + 1, 3)
  out[1, ] <- c(0, S, I)
  row <- 1
  while (I > 0) {
    infect <- beta * S * I / N
    recover <- gamma * I
    t <- t + rexp(1, infect + recover)
    if (runif(1) * (infect + recover) < infect) {
      S <- S - 1
      I <- I + 1
    } else {
      I <- I - 1
    }
    row <- row + 1
    out[row, ] <- c(t, S, I)
  }
  out <- out[seq_len(row), , drop = FALSE]
  list(t = out[, 1], S = out[, 2], x = out[, 3])   # x = number infected
}

# The deterministic model (differential equations), by small Euler steps.
sir_ode <- function(N, I0, beta, gamma, t_max, steps = 4000) {
  dt <- t_max / steps
  S <- N - I0
  I <- I0
  out <- matrix(c(0, S, I), steps + 1, 3, byrow = TRUE)
  for (s in seq_len(steps)) {
    new <- beta * S * I / N * dt
    I <- I + new - gamma * I * dt
    S <- S - new
    out[s + 1, ] <- c(s * dt, S, I)
  }
  out
}

# Exact law of the total number ever infected: P(total = k), k = 0..N. Follows
# the probabilities through all pairs (j new infections, r recoveries).
sir_total_pmf <- function(N, I0, beta, gamma) {
  S0 <- N - I0
  pmf <- numeric(N + 1)
  now <- c(1, numeric(N))                # now[r + 1]: at j infections, r recoveries
  for (j in 0:S0) {
    nxt <- numeric(N + 1)
    p <- beta * (S0 - j) / N / (beta * (S0 - j) / N + gamma)   # next event: infection
    for (r in 0:(I0 + j - 1)) {
      nxt[r + 1] <- now[r + 1] * p
      now[r + 2] <- now[r + 2] + now[r + 1] * (1 - p)
    }
    pmf[I0 + j + 1] <- now[I0 + j + 1]   # everyone has recovered: it is over
    now <- nxt
  }
  pmf
}

# Figure: one epidemic | many epidemics | total number infected.
sir_draw <- function(N = 200, I0 = 2, beta = 2, gamma = 1, n_paths = 30, n_sim = 2000) {
  paths <- replicate(n_sim, sir_path(N, I0, beta, gamma), simplify = FALSE)
  total <- vapply(paths, function(p) N - tail(p$S, 1), numeric(1))
  one <- paths[[which.min(abs(total - quantile(total, 0.8)))]]   # a fairly large one
  t_max <- max(one$t)
  cols <- c(BLUE, ORANGE, AQUA)
  plot(NULL, xlim = c(0, t_max), ylim = c(0, 1.2 * N), main = "One epidemic", xlab = "time t",
       ylab = "people")
  lines(one$t, one$S, type = "s", col = cols[1], lwd = 2)
  lines(one$t, one$x, type = "s", col = cols[2], lwd = 2)
  lines(one$t, N - one$S - one$x, type = "s", col = cols[3], lwd = 2)
  key("top", c("susceptible", "infected", "recovered"), cols, lwd = 2, horiz = TRUE,
      x.intersp = 0.4, seg.len = 1)

  ode <- sir_ode(N, I0, beta, gamma, t_max)
  some <- head(paths, n_paths)
  plot(NULL, xlim = c(0, t_max), ylim = c(0, 1.2 * max(ode[, 3], unlist(lapply(some, `[[`, "x")))),
       main = "Infected: many epidemics", xlab = "time t", ylab = "infected")
  for (p in some) lines(p$t, p$x, type = "s", col = fade(BLUE, 0.45))
  lines(ode[, 1], ode[, 3], col = ORANGE, lwd = 2.5)
  key("topright", c("simulated", "deterministic model"), c(BLUE, ORANGE), lwd = c(1.2, 2.5))

  plot_distribution(total, pmf_cdf(sir_total_pmf(N, I0, beta, gamma)),
                    main = "How many are ever infected?", xlab = "total infected")
}
