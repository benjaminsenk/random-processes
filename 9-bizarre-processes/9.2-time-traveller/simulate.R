# Chapter 9.2 - Time traveller: the functions. Parameters are in run.R.

# Many travellers at once. past[, d + 1] is the position on date d of the present
# timeline. In each step: a trip to a random date of the past (which becomes the
# present), or an ordinary day with a step up or down.
travel_run <- function(n_walks, n, trip) {
  past <- matrix(0, n_walks, n + 1)
  date <- numeric(n_walks)
  w <- seq_len(n_walks)
  for (s in seq_len(n)) {
    go <- runif(n_walks) < trip
    date[go] <- floor(runif(sum(go)) * (date[go] + 1))
    stay <- which(!go)
    here <- past[cbind(stay, date[stay] + 1)]
    date[stay] <- date[stay] + 1
    past[cbind(stay, date[stay] + 1)] <- here + sample(c(-1, 1), length(stay), replace = TRUE)
  }
  list(date = date, position = past[cbind(w, date + 1)])
}

# One traveller, with all the abandoned timelines. Columns: date and position
# before and after each ordinary day, and whether the day is still part of history.
travel_history <- function(n, trip) {
  past <- numeric(n + 1)
  owner <- numeric(n + 1)            # which step wrote this date
  date <- 0
  out <- matrix(NA, n, 3)
  for (s in seq_len(n)) {
    if (runif(1) < trip) {
      date <- floor(runif(1) * (date + 1))
    } else {
      out[s, 1:2] <- c(date, past[date + 1])
      date <- date + 1
      past[date + 1] <- past[date] + sample(c(-1, 1), 1)
      out[s, 3] <- past[date + 1]
      owner[date + 1] <- s
    }
  }
  real <- if (date > 0) owner[2:(date + 1)] else integer(0)
  list(days = out, real = real)
}

# In the long run: P(position <= x). The date is negative binomial, and the
# position is that of a simple random walk of that many steps.
travel_cdf <- function(x, trip) {
  d <- 0:qnbinom(1 - 1e-10, 2, trip)
  w <- dnbinom(d, 2, trip)
  vapply(x, function(v) sum(w * pbinom(floor((v + d) / 2), d, 0.5)), numeric(1))
}

# Figure: all timelines | today's date | position.
travel_draw <- function(trip = 0.05, n = 400, n_sim = 4000) {
  h <- travel_history(n, trip)
  d <- h$days
  ok <- !is.na(d[, 1])
  plot(NULL, xlim = c(0, max(d[ok, 1]) + 1), ylim = range(d[ok, 2:3]) * c(1, 1.25) + c(0, 1),
       main = paste("All timelines of one traveller"), xlab = "date", ylab = "position")
  segments(d[ok, 1], d[ok, 2], d[ok, 1] + 1, d[ok, 3], col = fade(GREY, 0.5), lwd = 1.2)
  r <- h$real
  segments(d[r, 1], d[r, 2], d[r, 1] + 1, d[r, 3], col = BLUE, lwd = 2.5)
  key("topleft", c("what really happened", "undone by time travel"), c(BLUE, GREY), lwd = c(2.5, 1.2))

  long <- travel_run(n_sim, max(n, ceiling(10 / trip)), trip)
  plot_distribution(long$date, function(x) pnbinom(x, 2, trip), main = "Today's date, in the long run",
                    xlab = "date", theory = "negative binomial")
  plot_distribution(long$position, function(x) travel_cdf(x, trip), main = "Position, in the long run", xlab = "position")
}
