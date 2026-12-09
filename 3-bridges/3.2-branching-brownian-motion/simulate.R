# Chapter 3.2 - Branching Brownian motion: the functions. Parameters are in run.R.

# One run in small time steps dt. In each step every particle first splits (into
# a geometric number of copies, the exact law of a Yule process over time dt) and
# then all copies move independently by a N(0, dt) amount.
# Returns a list with one matrix per step: columns = position before and after.
bbm_run <- function(beta, t_max, dt = 0.02) {
  x <- 0
  lapply(seq_len(round(t_max / dt)), function(i) {
    from <- rep(x, 1 + rgeom(length(x), exp(-beta * dt)))
    x <<- from + rnorm(length(from), 0, sqrt(dt))
    cbind(from, x)
  })
}

# Figure: one run | the highest particle | where the particles are.
bbm_draw <- function(beta = 1, t_max = 5, n_paths = 15, n_sim = 1500, dt = 0.02) {
  speed <- sqrt(2 * beta)
  run <- bbm_run(beta, t_max, dt)
  t0 <- (seq_along(run) - 1) * dt
  plot(NULL, xlim = c(0, t_max), ylim = range(unlist(run), speed * t_max, -speed * t_max),
       main = paste("One run:", nrow(run[[length(run)]]), "particles at the end"),
       xlab = "time t", ylab = "position")
  for (i in seq_along(run)) {
    segments(t0[i], run[[i]][, 1], t0[i] + dt, run[[i]][, 2], col = fade(BLUE, 0.5))
  }
  abline(0, speed, lty = 2, col = ORANGE, lwd = 1.5)
  abline(0, -speed, lty = 2, col = ORANGE, lwd = 1.5)

  tops <- replicate(n_paths, vapply(bbm_run(beta, t_max, dt), function(s) max(s[, 2]), numeric(1)))
  tt <- t0 + dt
  plot(NULL, xlim = c(0, t_max), ylim = range(0, tops, speed * t_max * 1.15),
       main = "The highest particle", xlab = "time t", ylab = "maximum")
  matlines(tt, tops, lty = 1, col = fade(BLUE, 0.5))
  lines(tt, speed * tt, lty = 2, col = ORANGE, lwd = 1.5)
  late <- tt >= 1
  lines(tt[late], speed * tt[late] - 3 / (2 * speed) * log(tt[late]), col = ORANGE, lwd = 2.5)
  key("topleft", c("simulated", expression(sqrt(2 * beta) * t), "with log correction"),
      c(BLUE, ORANGE, ORANGE), lty = c(1, 2, 1), lwd = c(1.2, 1.5, 2.5))

  # Expected number of particles above each level: exp(beta t) * P(N(0, t) > level)
  ends <- replicate(n_sim, {
    r <- bbm_run(beta, t_max, dt = t_max / 20)
    r[[20]][, 2]
  }, simplify = FALSE)
  level <- seq(0, 2.5 * sqrt(t_max), length.out = 13)
  sim <- sapply(level, function(l) mean(vapply(ends, function(e) sum(e > l), numeric(1))))
  plot_compare(level, sim, exp(beta * t_max) * pnorm(level / sqrt(t_max), lower.tail = FALSE),
               main = "Particles above a level, on average", xlab = "level",
               ylab = "number of particles", where = "topright")
}
