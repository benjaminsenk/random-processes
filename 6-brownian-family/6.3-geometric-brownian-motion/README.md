# 6.3 Geometric Brownian motion

*Continuous time · positive values · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Stock prices cannot be negative, and their changes are measured in percent. So instead of adding random amounts, multiply by random factors.

## Definition

```math
dS_t = \mu S_t\,dt + \sigma S_t\,dB_t , \qquad\text{with solution}\qquad S_t = s_0 \exp\left(\left(\mu - \tfrac{\sigma^2}{2}\right)t + \sigma B_t\right),
```

where $B_t$ is a [Brownian motion](../6.1-brownian-motion).

## Main properties

- **Lognormal:** $\log S_t$ is normal.
- **Mean:** $s_0 e^{\mu t}$, but the **median** is $s_0 e^{(\mu - \sigma^2/2)t}$, which is smaller.
- **A paradox.** If $0 \lt \mu \lt \sigma^2/2$, the mean grows to infinity, while almost every single path goes to 0. The mean is carried by a few enormous winners. To see why, gain 50% and then lose 40%, or the other way round: on average the changes are +5%, but you end with 1.5 × 0.6 = 90% of what you had.

## How it is simulated

Simulate the Brownian motion in the exponent, which is exact, and take its exponential.

## What you see

![Geometric Brownian motion](figure.png)

- **Left:** paths on a logarithmic scale, with the mean (orange) and the median (dashed).
- **Middle:** the final value. The long right tail is cut off in the picture.
- **Right:** the probability of being below the starting value.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `s0` | starting value |
| `mu` | growth rate of the mean |
| `sigma` | volatility |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `sigma <- 0.2`. With less volatility the median grows as well, and most paths gain.

---
[← 6.2 Brownian bridge](../6.2-brownian-bridge) · [All chapters](../../README.md) · Next: [6.4 Ornstein–Uhlenbeck process →](../6.4-ornstein-uhlenbeck)
