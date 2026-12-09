# 6.2 Brownian bridge

*Continuous time · real values · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

We know where the process is today and where it will be at the end. What can happen in between?

## Definition

A Brownian bridge is a [Brownian motion](../6.1-brownian-motion) from $a$ at time 0, conditioned to be at $b$ at time $T$. It can be built from a Brownian motion $W$ by removing a straight line:

```math
X_t = a + W_t - \frac tT\,(W_T - b + a), \qquad 0 \le t \le T .
```

## Main properties

- **Mean:** the straight line from $a$ to $b$.
- **Variance:** $\sigma^2 t(T - t)/T$. It is zero at both ends and largest in the middle.
- **Maximum:** for a level $x$ above both ends,

```math
P(\max X \ge x) = \exp\left(-\frac{2(x - a)(x - b)}{\sigma^2 T}\right) .
```

- **In statistics.** Compare the empirical distribution function of a sample with the true one. For large samples the difference behaves like a Brownian bridge. This is the basis of the Kolmogorov–Smirnov test, which the checks of this repository use.

## How it is simulated

By the formula in the definition: simulate a Brownian motion, then pull its end to the right place.

## What you see

![Brownian bridge](figure.png)

- **Left:** paths, pinned at both ends.
- **Middle:** the standard deviation, a half-ellipse.
- **Right:** the highest point.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `a` | value at time 0 |
| `b` | value at time `t_max` |
| `sigma` | volatility |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `b <- 2`. The bridge now climbs, but the standard deviation in the middle panel is the same.

---
[← 6.1 Brownian motion](../6.1-brownian-motion) · [All chapters](../../README.md) · Next: [6.3 Geometric Brownian motion →](../6.3-geometric-brownian-motion)
