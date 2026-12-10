# Chapter 8.12 - Drunk planet: the functions. Parameters are in run.R.
# Units: the gravity of the sun is 1, and the planet starts on a circle of radius 1,
# so its energy is -1/2. The planet is free as soon as its energy is 0 or more.

# Place and speed at a random moment of the orbit with energy E < 0 and angular
# momentum L: distance r, speed outwards vr, speed sideways vt.
planet_look <- function(E, L) {
  e <- sqrt(pmax(0, 1 + 2 * E * L^2))            # eccentricity
  M <- runif(length(E), 0, 2 * pi)
  u <- M + e * sin(M)
  for (i in 1:60) {                              # Kepler's equation u - e sin u = M
    d <- (u - e * sin(u) - M) / (1 - e * cos(u))
    u <- u - pmax(-1, pmin(1, d))
    if (max(abs(d)) < 1e-10) break
  }
  r <- pmax((1 - e * cos(u)) / (-2 * E), 1e-9)
  vt <- L / r
  list(r = r, vt = vt, vr = sqrt(pmax(0, 2 * (E + 1 / r) - vt^2)) * sign(sin(u)))
}

# Number of kicks until each of n planets is free. Each kick changes the speed by a
# normal amount with standard deviation `kick`, in both directions.
planet_life <- function(n, kick, max_kicks = 20 / kick^2) {
  E <- rep(-0.5, n)
  L <- rep(1, n)
  life <- rep(Inf, n)
  who <- seq_len(n)
  for (k in seq_len(max_kicks)) {
    p <- planet_look(E, L)
    vt <- p$vt + kick * rnorm(length(E))
    vr <- p$vr + kick * rnorm(length(E))
    E <- (vt^2 + vr^2) / 2 - 1 / p$r
    L <- p$r * vt
    out <- E >= 0
    life[who[out]] <- k
    who <- who[!out]
    E <- E[!out]
    L <- L[!out]
    if (!length(who)) break
  }
  life
}

# Small kicks: the life is mean_life / G, with G from the gamma(2) distribution.
planet_mean_life <- function(kick) 0.5 / kick^2
planet_density <- function(t, kick) {
  m <- planet_mean_life(kick)
  m^2 / t^3 * exp(-m / t)
}
planet_cdf <- function(t, kick) pgamma(planet_mean_life(kick) / t, 2, lower.tail = FALSE)

# One planet, with all its orbits (place and direction), for the picture.
planet_orbits <- function(kick, max_kicks) {
  x <- 1; y <- 0; vx <- 0; vy <- 1
  out <- list()
  for (k in seq_len(max_kicks)) {
    r <- sqrt(x^2 + y^2)
    E <- (vx^2 + vy^2) / 2 - 1 / r
    if (E >= 0) break
    L <- x * vy - y * vx
    ex <- vy * L - x / r                         # points to the closest place
    ey <- -vx * L - y / r
    out[[k]] <- c(a = -1 / (2 * E), e = sqrt(ex^2 + ey^2), w = atan2(ey, ex), E = E)
    p <- planet_look(E, abs(L))
    cosf <- pmax(-1, pmin(1, (L^2 / p$r - 1) / max(sqrt(ex^2 + ey^2), 1e-9)))
    f <- acos(cosf) * ifelse(p$vr >= 0, 1, -1) * sign(L)
    th <- atan2(ey, ex) + f
    x <- p$r * cos(th); y <- p$r * sin(th)
    vt <- sign(L) * p$vt
    vx <- p$vr * cos(th) - vt * sin(th) + kick * rnorm(1)
    vy <- p$vr * sin(th) + vt * cos(th) + kick * rnorm(1)
  }
  do.call(rbind, out)
}

# Figure: the orbits of one planet | how long does it live? | stronger kicks
planet_draw <- function(kick = 0.05, n_sim = 3000) {
  o <- planet_orbits(kick, 20 / kick^2)
  o <- o[unique(round(seq(1, nrow(o), length.out = 25))), , drop = FALSE]
  R <- min(4, max(o[, "a"] * (1 + o[, "e"])))
  empty_map(c(-R, R), c(-R, R) * 1.1, "Orbits of one planet, until it is free")
  cols <- blues(nrow(o))
  for (i in seq_len(nrow(o))) {
    f <- seq(0, 2 * pi, length.out = 300)
    r <- o[i, "a"] * (1 - o[i, "e"]^2) / (1 + o[i, "e"] * cos(f))
    lines(r * cos(f + o[i, "w"]), r * sin(f + o[i, "w"]), col = fade(cols[i], 0.7))
  }
  points(0, 0, pch = 16, cex = 2, col = ORANGE)
  key("topleft", c("sun", "early", "late"), c(ORANGE, cols[1], cols[length(cols)]), pch = c(16, NA, NA), lwd = c(NA, 2, 2))

  life <- planet_life(n_sim, kick)
  plot_density(life, function(t) planet_density(t, kick), main = "How long does it live?",
               xlab = "kicks until it is free", trim = c(0, 0.95))

  s <- c(0.05, 0.07, 0.1, 0.14, 0.2, 0.28)
  med <- vapply(s, function(v) median(planet_life(min(n_sim, 400), v)), 1)
  fine <- exp(seq(log(0.05), log(0.28), length.out = 50))
  plot_compare(s, med, planet_mean_life(fine) / qgamma(0.5, 2), x_theory = fine, log = "xy", main = "Stronger kicks",
               xlab = "kick (log scale)", ylab = "median life (log scale)", where = "topright")
}
