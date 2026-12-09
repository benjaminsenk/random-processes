# 6.7 Stable Lévy process

*Continuous time · real values · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

An albatross searches a small area for food, then suddenly flies hundreds of kilometres. In Brownian motion nothing like that ever happens. Here extreme events are part of the rules.

## Definition

A symmetric stable process $X_t$, with $0 \lt \alpha \le 2$, starts at 0 and has independent increments with

```math
E\left(e^{i s (X_{t+h} - X_t)}\right) = e^{-h |s|^\alpha} .
```

There is no simple formula for the density, except for $\alpha = 2$ (normal) and $\alpha = 1$ (Cauchy).

## Main properties

- **Self-similar:** $X_{ct}$ looks like $c^{1/\alpha} X_t$. For $\alpha = 2$ this is the square root of [Brownian motion](../6.1-brownian-motion).
- **Jumps.** For $\alpha \lt 2$ the paths are made entirely of jumps: infinitely many tiny ones and a few huge ones.
- **Heavy tails.** For $\alpha \lt 2$ and large $x$,

```math
P(|X_1| > x) \approx \frac{2\,\Gamma(\alpha) \sin(\pi\alpha/2)}{\pi}\; x^{-\alpha} .
```

Because of this, the variance is infinite. For $\alpha \le 1$ not even the mean exists, so averaging more data does not help.

- **Why "stable"?** Sums of independent copies have the same distribution again, up to scale. So heavy-tailed sums lead to these processes, just as ordinary sums lead to Brownian motion.

## How it is simulated

The increments are drawn by the method of Chambers, Mallows and Stuck, which turns one uniform and one exponential number into an exact stable number. The flight in the plane is a relative rather than an exact 2D version: steps in a uniform direction, with the absolute value of a stable number as their length.

## What you see

![Stable Lévy process](figure.png)

- **Left:** paths. The line is broken at large jumps.
- **Middle:** a flight in the plane: clusters joined by long flights.
- **Right:** the probability of exceeding $x$. It follows a power law, while for a normal variable with $\alpha = 2$ (grey) it vanishes.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `alpha` | stability, between 0 and 2: smaller = wilder jumps; 2 = Brownian motion |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `alpha <- 2`. This is Brownian motion (with variance $2t$). All big jumps are gone.

---
[← 6.6 Fractional Brownian motion](../6.6-fractional-brownian-motion) · [All chapters](../../README.md) · Next: [7.1 Spatial Poisson process →](../../7-spatial/7.1-spatial-poisson)
