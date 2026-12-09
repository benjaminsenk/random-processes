# 6.5 Cox–Ingersoll–Ross process

*Continuous time · values ≥ 0 · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

Interest rates are pulled towards a typical level, as in the [Ornstein–Uhlenbeck process](../6.4-ornstein-uhlenbeck), but should not become negative. The trick is to make the noise smaller near zero.

## Definition

```math
dX_t = \theta\,(m - X_t)\,dt + \sigma \sqrt{X_t}\,dB_t .
```

In the code, the level $m$ is `level` and the pull $\theta$ is `pull`.

## Main properties

- **Mean:** $m + (x_0 - m) e^{-\theta t}$, as for Ornstein–Uhlenbeck.
- **Distribution:** a multiple of a noncentral chi-squared variable. In the long run it is Gamma, with shape $2\theta m/\sigma^2$ and rate $2\theta/\sigma^2$.
- **Does it reach zero?** Never, if $2\theta m \ge \sigma^2$ (the *Feller condition*). Otherwise it touches zero and bounces back.
- **Link to branching.** Take a [Galton–Watson process](../../2-branching-family/2.1-galton-watson) with huge numbers of individuals and mean offspring close to 1. Each one adds independent noise, so the noise of the population is proportional to the *square root* of its size. This is where $\sqrt{X}$ comes from. Immigration produces the term $\theta m$.

## How it is simulated

Exactly, using the noncentral chi-squared distribution for each step. The usual step-by-step approximation can produce negative values, and then the square root fails.

## What you see

![Cox–Ingersoll–Ross process](figure.png)

- **Left:** paths.
- **Middle:** the distribution soon after the start.
- **Right:** the values along one long path, against the Gamma distribution.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `x0` | starting value |
| `level` | the level it is pulled to |
| `pull` | strength of the pull |
| `sigma` | volatility |
| `t_max` | time horizon |
| `t_early` | time shown in the middle panel |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `sigma <- 2`. The Feller condition fails. Paths now keep coming back to zero, and the density in the right panel shoots up there.

---
[← 6.4 Ornstein–Uhlenbeck process](../6.4-ornstein-uhlenbeck) · [All chapters](../../README.md) · Next: [6.6 Fractional Brownian motion →](../6.6-fractional-brownian-motion)
