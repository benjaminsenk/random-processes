# 1.3 Inhomogeneous Poisson process

*Continuous time · values 0, 1, 2, … · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

A shop has rush hours and quiet hours. Customers still arrive independently of each other, but the rate depends on the time of day.

## Definition

Given a rate $\lambda(t) \ge 0$, the process $N_t$ starts at 0, has independent increments, and

```math
N_t - N_s \sim \mathrm{Poisson}\left(\int_s^t \lambda(u)\,du\right).
```

The code uses a wave, $\lambda(t) = \text{base} \cdot (1 + \text{swing} \cdot \sin(2\pi t / \text{period}))$. To use your own rate, replace the three short functions at the top of `simulate.R`.

## Main properties

- **Mean and variance are equal:** both are $\Lambda(t) = \int_0^t \lambda(u) du$.
- **It is a [Poisson process](../1.1-poisson) on a different clock.** If $N$ has rate 1, then $N_{\Lambda(t)}$ has rate $\lambda(t)$.
- **Where the points fall.** Given their number, the points are independent, each with density proportional to $\lambda$.

## How it is simulated

By **thinning**. Simulate a Poisson process at the highest rate, $\lambda_{\max}$. Keep each point at time $t$ with probability $\lambda(t)/\lambda_{\max}$ and throw the others away.

## What you see

![Inhomogeneous Poisson process](figure.png)

- **Left:** thinning at work. Each candidate gets a random height, and those under the curve are kept.
- **Middle:** paths, steep in rush hours and flat in quiet ones.
- **Right:** the final count is still Poisson.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `base` | average rate |
| `swing` | how far the rate swings, from 0 (not at all) to 1 |
| `period` | length of one cycle |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `swing <- 0`. The rate is constant and this is the ordinary Poisson process.

---
[← 1.2 Random Poisson process](../1.2-random-poisson) · [All chapters](../../README.md) · Next: [1.4 Compound Poisson process →](../1.4-compound-poisson)
