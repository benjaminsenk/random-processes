# 6.4 Ornstein–Uhlenbeck process

*Continuous time · real values · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

[Brownian motion](../6.1-brownian-motion) wanders off. Tie it to a level with a spring: the farther away, the stronger it is pulled back. Used for temperatures, interest rates and the velocity of particles.

## Definition

```math
dX_t = \theta\,(m - X_t)\,dt + \sigma\,dB_t .
```

In the code, the level $m$ is `level` and the pull $\theta$ is `pull`.

## Main properties

- **Mean:** $m + (x_0 - m) e^{-\theta t}$, moving exponentially to the level.
- **Variance:**

```math
\frac{\sigma^2}{2\theta}\left(1 - e^{-2\theta t}\right) .
```

It grows at first, like Brownian motion, but then it levels off.

- **Stationary distribution:** $N(m, \sigma^2/2\theta)$.
- **Memory:** in the long run, values a time $h$ apart have correlation $e^{-\theta h}$.

## How it is simulated

Given $X_t$, the value after a step $dt$ is normal with a known mean and variance (the formulas above), so the simulation is exact. The usual shortcut, adding $\theta(m - X) dt$ and $N(0, \sigma^2 dt)$, is only approximate.

## What you see

![Ornstein–Uhlenbeck process](figure.png)

- **Left:** paths pulled from the start to the level.
- **Middle:** the value at the end.
- **Right:** the correlation between values some time apart, on one long path.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `x0` | starting value |
| `level` | the level it is pulled to |
| `pull` | strength of the pull |
| `sigma` | volatility |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `pull <- 0.1`. A weak spring. The paths take a long time to come home, and wander much farther.

---
[← 6.3 Geometric Brownian motion](../6.3-geometric-brownian-motion) · [All chapters](../../README.md) · Next: [6.5 Cox–Ingersoll–Ross process →](../6.5-cox-ingersoll-ross)
