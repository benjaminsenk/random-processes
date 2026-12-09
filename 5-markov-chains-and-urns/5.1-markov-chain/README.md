# 5.1 Finite Markov chain

*Discrete time · a few states · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Tomorrow's weather depends on today's, but not on yesterday's. Such processes without memory are called Markov chains.

## Definition

A Markov chain $X_0, X_1, X_2, \dots$ moves between finitely many states. From state $i$ it goes to state $j$ with probability $p_{ij}$, whatever happened before:

```math
P(X_{n+1} = j \mid X_n = i, \text{ the past}) = p_{ij} .
```

The numbers $p_{ij}$ form the **transition matrix** $P$. Each row adds up to 1. There are three examples:

| Name | What it shows |
|---|---|
| `"weather"` | forgets its start quickly |
| `"cycle"` | A → B → C → A, never settles |
| `"trap"` | healthy → sick → immune, ends in a state it cannot leave |

## Main properties

- **Distribution at step** $n$: entry $(i, j)$ of the matrix power $P^n$ is the probability of being in $j$, $n$ steps after being in $i$.
- **Stationary distribution:** a vector $\pi$ of probabilities with $\pi P = \pi$. Started from $\pi$, the chain keeps this distribution forever.
- **Long run.** If every state can be reached from every other, $\pi$ is unique, and it is the share of time spent in each state.
- **Convergence.** If the chain is also not periodic (like `"cycle"`), then $P(X_n = j) \to \pi_j$ from any start.

## How it is simulated

In state $i$, draw the next state using row $i$ of the matrix.

## What you see

![Finite Markov chain](figure.png)

- **Left:** one path.
- **Middle:** probability of each state at step $n$: simulated (points) and exact (lines).
- **Right:** share of time in each state on a long path, and the stationary distribution.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `P` | transition matrix: `"weather"`, `"cycle"`, `"trap"`, or your own |
| `start` | number of the starting state |
| `n` | number of steps |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `P <- "cycle"`. The probabilities never converge, and yet the shares of time are 1/3 each.

---
[← 4.3 Random walk in 2D and 3D](../../4-random-walks/4.3-random-walk-2d-3d) · [All chapters](../../README.md) · Next: [5.2 Ehrenfest urn →](../5.2-ehrenfest-urn)
