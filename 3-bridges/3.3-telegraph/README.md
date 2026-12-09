# 3.3 Telegraph process

*Continuous time · real values · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

[Brownian motion](../../6-brownian-family/6.1-brownian-motion) has a physical flaw: it can be anywhere after the shortest time, so it is infinitely fast. Here is a random motion with a speed limit.

## Definition

A particle starts at 0 in a random direction and moves at constant speed $c$. At the points of a [Poisson process](../../1-poisson-family/1.1-poisson) with rate $\lambda$ it turns around. In the code, $c$ is `speed` and $\lambda$ is `flips`.

## Main properties

- **Speed limit:** $|X_t| \le ct$. With probability $e^{-\lambda t}$ the particle has not turned at all, and then it sits exactly on the edge.
- **Variance:**

```math
\mathrm{Var}(X_t) = \frac{c^2}{\lambda}\left(t - \frac{1 - e^{-2\lambda t}}{2\lambda}\right) .
```

For short times this is about $c^2t^2$, as for a moving car. For long times it is about $c^2 t/\lambda$, as for Brownian motion.

- **Brownian limit.** If both the speed and the rate of turns grow so that $c^2/\lambda = \sigma^2$ stays fixed, the process becomes Brownian motion with volatility $\sigma$.
- **The name** (Goldstein, Kac). The density of $X_t$ solves the *telegraph equation*, which describes signals in a telegraph cable. It has waves at short times and diffuses like heat at long times.

## How it is simulated

Draw the turning points, then move at constant speed in alternating directions. This is exact.

## What you see

![Telegraph process](figure.png)

- **Left:** paths inside the cone allowed by the speed limit.
- **Middle:** the position at the end. The two tall bars at the edges are particles that never turned.
- **Right:** the variance, first curved and then straight.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `speed` | speed |
| `flips` | rate of turning around |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `speed <- 10; flips <- 100`. Very fast and very nervous: this is nearly Brownian motion.

---
[← 3.2 Branching Brownian motion](../3.2-branching-brownian-motion) · [All chapters](../../README.md) · Next: [4.1 Simple random walk →](../../4-random-walks/4.1-simple-random-walk)
