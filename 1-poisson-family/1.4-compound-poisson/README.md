# 1.4 Compound Poisson process

*Continuous time · real values · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

An insurance company receives claims at random moments, and every claim is for a random amount. How much has it paid by time $t$?

## Definition

Let $N_t$ be a [Poisson process](../1.1-poisson) with rate $\lambda$, and $J_1, J_2, \dots$ independent jumps with the same distribution, independent of $N$. Then

```math
X_t = J_1 + J_2 + \dots + J_{N_t} .
```

## Main properties

- **Mean:** $E(X_t) = \lambda t E(J)$.
- **Variance:** $\mathrm{Var}(X_t) = \lambda t E(J^2)$. Note the second moment of the jump, not its variance: the number of jumps is random too.
- **Independent increments**, like the Poisson process. All jumps equal to 1 give the Poisson process back.

## How it is simulated

Draw the number of jumps, scatter their times uniformly over the interval, and add up independent jump sizes.

## What you see

![Compound Poisson process](figure.png)

- **Left:** paths: steps of random height.
- **Middle:** the total at the end, against its exact density (an average over the number of jumps).
- **Right:** the variance, against $\lambda t E(J^2)$.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `lambda` | rate of jumps |
| `jump` | kind of jumps: `"exponential"` (always positive) or `"normal"` |
| `size` | mean jump; normal jumps have the same standard deviation |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `jump <- "normal"; lambda <- 0.1`. Jumps can now be negative, and paths move both ways. With so few jumps, over a third of the paths have not moved at all: the tall bar at 0 in the middle panel.

---
[← 1.3 Inhomogeneous Poisson process](../1.3-inhomogeneous-poisson) · [All chapters](../../README.md) · Next: [1.5 Renewal process →](../1.5-renewal)
