# 1.6 Hawkes process

*Continuous time · values 0, 1, 2, … · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

An earthquake causes aftershocks, which cause aftershocks of their own. Every point raises the rate for a while, so points come in bursts.

## Definition

The rate at time $t$ depends on all earlier points $t_1, t_2, \dots$:

```math
\lambda(t) = \mu + \sum_{t_i < t} \alpha \beta\, e^{-\beta (t - t_i)} .
```

Each point lifts the rate by $\alpha\beta$, and the lift fades at speed $\beta$.

## Main properties

- **Link to branching.** Every point has, on average, $\alpha$ children. Families are [Galton–Watson](../../2-branching-family/2.1-galton-watson) trees with Poisson($\alpha$) offspring. For $\alpha \lt 1$ every family dies out, and the process is stable.
- **Family size.** A spontaneous point brings $1 + \alpha + \alpha^2 + \dots = 1/(1 - \alpha)$ points on average, itself included.
- **Long-run rate:** $\mu / (1 - \alpha)$. The process starts without history, so it begins at $\mu$ and climbs to this level.

## How it is simulated

By thinning, as for the [inhomogeneous Poisson process](../1.3-inhomogeneous-poisson). Between points the rate can only fall, so the present rate is a safe upper bound. Draw the next candidate at that rate, and accept it with probability (true rate at that moment) / (bound).

## What you see

![Hawkes process](figure.png)

- **Left:** the rate along one path (ticks mark the points). It jumps up at each point and then decays.
- **Middle:** paths with bursts and silences.
- **Right:** the final count is far more spread than a Poisson distribution with the same mean (grey).

## Parameters

| In `run.R` | Meaning |
|---|---|
| `mu` | base rate, always present |
| `alpha` | mean number of points directly triggered by each point; below 1 |
| `beta` | how fast the excitement fades |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `alpha <- 0`. Nothing is triggered, and this is the ordinary Poisson process.

---
[← 1.5 Renewal process](../1.5-renewal) · [All chapters](../../README.md) · Next: [2.1 Galton–Watson process →](../../2-branching-family/2.1-galton-watson)
