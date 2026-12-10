# Chapter 8.16 - Spider: the functions. Parameters are in run.R.

# The spider starts with a polygon of threads. Then it adds n threads: each joins
# two places, chosen at random (uniformly by length) on all the threads so far.
# Returns the ends of all threads and their lengths.
spider_web <- function(n, corners = 5) {
  a <- 2 * pi * seq_len(corners) / corners + pi / 2
  total <- n + corners
  A <- B <- matrix(0, total, 2)
  A[1:corners, ] <- cbind(cos(a), sin(a))
  B[1:corners, ] <- A[c(2:corners, 1), ]
  len <- numeric(total)
  len[1:corners] <- sqrt(rowSums((A - B)[1:corners, , drop = FALSE]^2))
  sum_len <- cumsum(len)
  for (i in (corners + 1):total) {
    if (n == 0) break
    place <- function() {                        # a random place on the web
      u <- runif(1) * sum_len[i - 1]
      j <- findInterval(u, sum_len[1:(i - 1)]) + 1
      s <- (sum_len[j] - u) / len[j]
      A[j, ] + s * (B[j, ] - A[j, ])
    }
    A[i, ] <- place()
    B[i, ] <- place()
    len[i] <- sqrt(sum((A[i, ] - B[i, ])^2))
    sum_len[i] <- sum_len[i - 1] + len[i]
  }
  list(A = A, B = B, length = len, corners = corners)
}

# Figure: a web | how much thread? | where are the new threads?
spider_draw <- function(n = 400, corners = 5, n_sim = 10) {
  w <- spider_web(n, corners)
  empty_map(c(-1, 1), c(-1, 1.05), paste("A web of", n, "threads"))
  segments(w$A[, 1], w$A[, 2], w$B[, 1], w$B[, 2], col = fade(BLUE, 0.45), lwd = c(rep(2, corners), rep(0.8, n)))

  big <- 3000
  webs <- lapply(seq_len(n_sim), function(i) spider_web(big, corners)$length)
  at <- unique(round(exp(seq(log(1), log(big), length.out = 16))))
  total <- rowMeans(vapply(webs, function(l) cumsum(l)[corners + at], numeric(length(at))))
  slope <- coef(lm(log(total[at > 100]) ~ log(at[at > 100])))
  plot(at, total, log = "xy", pch = 15, col = fade(BLUE, 0.7), main = "All the thread together",
       xlab = "threads (log scale)", ylab = "length (log scale)")
  lines(at, exp(slope[1]) * at^slope[2], col = GREY, lwd = 2, lty = 2)
  key("topleft", c("simulated", sprintf("fitted: n to the power %.2f", slope[2])), c(fade(BLUE, 0.7), GREY), pch = c(15, NA),
      lwd = c(NA, 2), lty = c(NA, 2))

  edges <- unique(round(exp(seq(log(1), log(big), length.out = 12))))
  m <- rowMeans(vapply(webs, function(l) tapply(l[-seq_len(corners)], cut(seq_len(big), c(0, edges), labels = FALSE), mean),
                       numeric(length(edges))))
  plot(edges, m, log = "x", type = "o", pch = 15, col = BLUE, ylim = c(0, 1.2 * max(m)), main = "New threads get shorter",
       xlab = "number of the thread (log scale)", ylab = "mean length")
}
