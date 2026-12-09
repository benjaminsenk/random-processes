# 4.4 Elephant random walk

*Discrete time · integer values · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Elephants are said to remember everything. Before each step, this one recalls a random moment of its whole life and does the same again, or the opposite.

## Definition

The first step is $+1$ or $-1$ with equal probability. For each later step, pick one of the earlier steps uniformly at random. Then

- repeat it, with probability $p$ (`memory`),
- or do the opposite, with probability $1 - p$.

## Main properties

- **No memory at** $p = 1/2$: a [simple random walk](../4.1-simple-random-walk).
- **Variance.** With $a = 2p - 1$, the variance $v_n$ of $S_n$ satisfies $v_1 = 1$ and

```math
v_{n+1} = 1 + \left(1 + \frac{2a}{n}\right) v_n .
```

- **A phase transition at** $p = 3/4$:

| | Typical distance | Limit |
|---|---|---|
| $p \lt 3/4$ | $\sqrt{n}$ | normal |
| $p = 3/4$ | $\sqrt{n \log n}$ | normal |
| $p \gt 3/4$ | $n^{2p-1}$, much farther | not normal: the first steps decide |

- **A hidden urn.** The elephant only needs to know how many of its steps went up. So the steps follow an urn, like the [Pólya urn](../../5-markov-chains-and-urns/5.3-polya-urn).

The process was introduced by Schütz and Trimper (2004).

## How it is simulated

By the hidden urn: if a share $u$ of the steps so far went up, the next one goes up with probability $pu + (1-p)(1-u)$.

## What you see

![Elephant random walk](figure.png)

- **Left:** paths. For strong memory, each one settles on a course.
- **Middle:** the typical distance on logarithmic scales, where the slope is the power of $n$.
- **Right:** the final position. Beyond $p = 3/4$ it is clearly not normal.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `memory` | probability of repeating (rather than reversing) the remembered step |
| `n` | number of steps |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `memory <- 0.1`. An elephant that regrets everything it has done. It stays close to home, but the typical distance still grows like the square root of $n$.

---
[← 4.3 Random walk in 2D and 3D](../4.3-random-walk-2d-3d) · [All chapters](../../README.md) · Next: [4.5 Sinai's walk →](../4.5-sinai-walk)
