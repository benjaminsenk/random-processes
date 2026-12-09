# 4.1 Simple random walk

*Discrete time · integer values · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Toss a coin again and again: heads, one step up; tails, one step down. The simplest of all random motions.

## Definition

Let the steps $\xi_1, \xi_2, \dots$ be independent, equal to $+1$ with probability $p$ and $-1$ with probability $1 - p$. Then

```math
S_n = \xi_1 + \xi_2 + \dots + \xi_n, \qquad S_0 = 0 .
```

## Main properties

- **Mean** $(2p - 1)n$ and **variance** $4p(1-p)n$. For a fair coin the typical distance after $n$ steps is $\sqrt{n}$, not $n$.
- **Distribution.** The number of up-steps is binomial, and $S_n$ is twice that number minus $n$. So after an even number of steps $S_n$ is even.
- **Return to 0.** The first return is at step $2k$ with probability

```math
\frac{1}{2k-1}\binom{2k}{k}\, p^k (1-p)^k ,
```

and the walk returns at all with probability $1 - |2p - 1|$. A fair walk always comes back, but the mean time until then is infinite.

- **Zoomed out** (steps of size $\sqrt{dt}$ every $dt$), the fair walk becomes [Brownian motion](../../6-brownian-family/6.1-brownian-motion).

## How it is simulated

Draw the steps and add them up.

## What you see

![Simple random walk](figure.png)

- **Left:** paths, with the band of two standard deviations.
- **Middle:** the position at the end.
- **Right:** probability of having returned to 0 by step $n$.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of steps |
| `p` | probability of a step up |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `p <- 0.55`. A small bias. The walk drifts up, and 10% of walks never return to 0.

---
[← 3.2 Branching Brownian motion](../../3-bridges/3.2-branching-brownian-motion) · [All chapters](../../README.md) · Next: [4.2 Gambler's ruin →](../4.2-gamblers-ruin)
