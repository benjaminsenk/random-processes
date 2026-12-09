# 6.6 Fractional Brownian motion

*Continuous time · real values · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

The level of the Nile has long runs of good and bad years. The hydrologist Hurst found that it remembers more than [Brownian motion](../6.1-brownian-motion) does. This process has one dial for such memory.

## Definition

The process $X_t$ is Gaussian (all its values are jointly normal), with mean 0 and covariance

```math
E(X_s X_t) = \tfrac12\left(s^{2H} + t^{2H} - |t - s|^{2H}\right) .
```

The number $0 \lt H \lt 1$ is called the **Hurst parameter**.

## Main properties

- **Spread:** $X_t$ has standard deviation $t^H$.
- **Memory.**

| | Next step | Paths |
|---|---|---|
| $H \gt 1/2$ | tends to go the same way | smoother, with trends |
| $H = 1/2$ | independent | Brownian motion |
| $H \lt 1/2$ | tends to turn back | very jagged |

- **Correlation** between two steps that are $k$ apart:

```math
\tfrac12\left((k+1)^{2H} - 2k^{2H} + (k-1)^{2H}\right), \qquad k \ge 1 .
```

For $H \gt 1/2$ it decays so slowly that the sum over all $k$ is infinite (*long memory*).

- **Not Markov.** For $H \ne 1/2$, the future depends on the whole past and not only on the present.

## How it is simulated

With no Markov property, step by step does not work. The code builds the covariance matrix of all 300 time points and takes its "square root" $L$ (Cholesky decomposition, $L L^{\mathsf T}$ = covariance). Multiplying $L$ by independent normal numbers gives numbers with the right covariance.

## What you see

![Fractional Brownian motion](figure.png)

- **Left:** paths for your $H$.
- **Middle:** three values of $H$, built from the same random numbers.
- **Right:** correlation between steps.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `H` | hurst parameter, between 0 and 1: 1/2 is Brownian motion |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `H <- 0.2`. Jagged paths. The correlation of neighbouring steps is negative.

---
[← 6.5 Cox–Ingersoll–Ross process](../6.5-cox-ingersoll-ross) · [All chapters](../../README.md) · Next: [6.7 Stable Lévy process →](../6.7-stable-levy)
