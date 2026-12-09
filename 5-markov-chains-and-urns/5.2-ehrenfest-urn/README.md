# 5.2 Ehrenfest urn

*Discrete time · values 0, 1, …, N · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Two connected boxes contain gas, all of it on the left. The molecules move at random, yet the gas always spreads evenly and never returns. How can random motion have a direction of time? Paul and Tatiana Ehrenfest invented this toy model as an answer.

## Definition

There are $N$ balls in two urns. In each step pick a ball at random and move it to the other urn. Let $X_n$ be the number of balls on the left. From $x$ it goes

```math
x \to x - 1 \ \text{ with probability } \frac{x}{N}, \qquad x \to x + 1 \ \text{ with probability } \frac{N - x}{N} .
```

## Main properties

- **Mean.** The distance from one half shrinks by the factor $1 - 2/N$ in each step:

```math
E(X_n) = \frac N2 + \left(x_0 - \frac N2\right)\left(1 - \frac 2N\right)^n .
```

- **Stationary distribution:** Binomial($N$, 1/2), as if every ball had tossed a coin to choose its urn.
- **The way back.** The chain does return to every state, but the mean time between visits to $x$ is one divided by its stationary probability. For "all balls on the left" that is $2^N$ steps. With 30 balls, at a million steps per second, this is 18 minutes. With 100 balls, it is much longer than the age of the universe.

## How it is simulated

Step by step, as in the definition.

## What you see

![Ehrenfest urn](figure.png)

- **Left:** paths that start with all balls on the left.
- **Middle:** share of time in each state over a long run.
- **Right:** mean time to return to a state. The scale is logarithmic. Rare states are missing, because the simulation never visits them often enough.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `N` | number of balls |
| `x0` | balls in the left urn at the start |
| `n` | steps drawn in the left panel |
| `n_paths`, `seed` | paths drawn, random seed |

**Try:** `N <- 6; x0 <- 6`. With few balls there is no arrow of time: the starting state comes back all the time.

---
[← 5.1 Finite Markov chain](../5.1-markov-chain) · [All chapters](../../README.md) · Next: [5.3 Pólya urn →](../5.3-polya-urn)
