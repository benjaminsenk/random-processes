# 1.1 Poisson process

*Continuous time · values 0, 1, 2, … · [run.R](run.R) · [simulate.R](simulate.R)*

Customers entering a shop, or clicks of a Geiger counter: points that arrive one at a time, at a steady average rate, with no memory of when the last one came.

## Definition

A counting process $N_t$ is a **Poisson process with rate** $\lambda > 0$ if

1. $N_0 = 0$,
2. the numbers of points in disjoint time intervals are independent,
3. the number of points in an interval of length $s$ has the Poisson distribution with mean $\lambda s$:

```math
P(N_{t+s} - N_t = n) = e^{-\lambda s}\,\frac{(\lambda s)^n}{n!}, \qquad n = 0, 1, 2, \dots
```

## Main properties

- **Mean and variance are equal:** $E(N_t) = \mathrm{Var}(N_t) = \lambda t$.
- **Waiting times** between points are independent and exponential with mean $1/\lambda$.
- **Given** $N_t = n$, the $n$ points are scattered over $[0, t]$ independently and uniformly.

## How it is simulated

By the waiting times: draw independent $\mathrm{Exp}(\lambda)$ numbers, add them up, and stop on passing the time horizon. The running sums are the arrival times.

## What you see

![Poisson process](figure.png)

- **Left:** paths, spread around the straight line $\lambda t$.
- **Middle:** the number of points at the end, against the Poisson distribution.
- **Right:** the waiting times, against the exponential density.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `lambda` | rate: average number of points per unit of time |
| `t_max` | time horizon |
| `n_paths` | number of paths drawn |
| `n_sim` | number of simulations for the middle panel |
| `seed` | random seed |

**Try:** `lambda <- 0.3`. With few points, the distribution in the middle becomes skewed.

---
[All chapters](../../README.md) · Next: [1.2 Random Poisson process →](../1.2-random-poisson)
