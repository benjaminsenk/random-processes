# Chapter 5.5 - M/M/1 queue: the functions. Parameters are in run.R.

# One path. Arrivals and completed services together come at rate
# arrival + service; a service in an empty shop has no effect.
queue_path <- function(arrival, service, t_max, x0 = 0) {
  n <- rpois(1, (arrival + service) * t_max)
  move <- ifelse(runif(n) * (arrival + service) < arrival, 1, -1)
  free <- x0 + cumsum(move)                  # if it could go below 0 ...
  list(t = c(0, sort(runif(n, 0, t_max))),
       x = c(x0, free + pmax(0, -cummin(free))))   # ... push it back up
}

# Time spent in the shop (waiting + service) by successive customers.
queue_times <- function(n, arrival, service) {
  serve <- rexp(n, service)
  gap <- rexp(n, arrival)
  wait <- 0
  out <- numeric(n)
  for (i in seq_len(n)) {
    out[i] <- wait + serve[i]
    wait <- max(0, out[i] - gap[i])
  }
  out
}

# Figure: paths | length of the queue | time in the shop.
queue_draw <- function(arrival = 0.6, service = 1, t_max = 100, n_paths = 5, n_sim = 3000) {
  stable <- arrival < service
  rho <- arrival / service
  paths <- replicate(n_sim, queue_path(arrival, service, t_max), simplify = FALSE)
  plot_steps(head(paths, n_paths), t_max, main = "Customers in the shop", ylab = "customers")

  plot_distribution(steps_at(paths, t_max),
                    if (stable) function(k) pgeom(k, 1 - rho) else NULL,
                    main = paste("Customers at time", t_max), xlab = "customers",
                    theory = "long-run law")

  times <- queue_times(if (stable) 50000 else round(arrival * t_max), arrival, service)
  plot_density(times, if (stable) function(x) dexp(x, service - arrival) else NULL,
               main = "Time in the shop", xlab = "time", theory = "long-run law", trim = c(0, 0.99))
}
