# 6.1 Brownian motion

*Continuous time · real values · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

A grain of pollen in water, pushed around by molecules. The most important process in continuous time, also called the Wiener process.

## Definition

Standard Brownian motion $B_t$ is a process with

1. $B_0 = 0$,
2. independent increments,
3. $B_t - B_s \sim N(0,\ t - s)$,
4. continuous paths.

The code simulates $X_t = \text{drift} \cdot t + \sigma B_t$. In the plane, the two coordinates are independent.

## Main properties

- **Limit of random walks.** A [random walk](../../4-random-walks/4.1-simple-random-walk) with many tiny steps looks like Brownian motion. The shape of the steps does not matter (Donsker's theorem).
- **Self-similar.** Zooming in changes nothing: $B_{ct}$ looks like $\sqrt{c} B_t$.
- **Rough.** The paths are continuous but nowhere differentiable.
- **Maximum** up to time $t$. Without drift it has the same distribution as $|B_t|$, by the *reflection principle*: once the path reaches a level $x$, it is equally likely to end above or below it, so

```math
P\left(\max_{s \le t} B_s \ge x\right) = 2\,P(B_t \ge x) .
```

## How it is simulated

On a fine time grid, by adding independent $N(0, dt)$ increments. On the grid points this is exact. The maximum would be too low, since the path also moves between the grid points. The code therefore draws the maximum in each gap from its exact distribution.

## What you see

![Brownian motion](figure.png)

- **Left:** paths, with the band of two standard deviations, $\pm 2\sigma\sqrt{t}$ around the mean.
- **Middle:** the highest point of the path.
- **Right:** a Brownian motion in the plane.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `drift` | average movement per unit of time |
| `sigma` | volatility |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `drift <- 1; t_max <- 100`. In the long run the drift, of size $t$, beats the noise, of size $\sqrt{t}$.

---
[← 5.7 Random Fibonacci sequence](../../5-markov-chains-and-urns/5.7-random-fibonacci) · [All chapters](../../README.md) · Next: [6.2 Brownian bridge →](../6.2-brownian-bridge)
