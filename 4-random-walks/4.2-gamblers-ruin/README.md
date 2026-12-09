# 4.2 Gambler's ruin

*Discrete time · values 0, 1, …, target · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

A gambler bets 1 euro per round and plays until he is broke or reaches his target. The games are almost fair. Are his chances?

## Definition

The capital is a [simple random walk](../4.1-simple-random-walk) that starts at $i$ and stops on hitting 0 (ruin) or $N$ (the target).

## Main properties

Write $r = (1-p)/p$.

- **Probability of reaching the target:**

```math
P_i = \frac{1 - r^i}{1 - r^N}, \qquad\text{or}\quad P_i = \frac{i}{N} \ \text{ if } p = \tfrac12 .
```

- **Mean number of rounds:**

```math
\frac{i - N P_i}{1 - 2p}, \qquad\text{or}\quad i(N - i) \ \text{ if } p = \tfrac12 .
```

*Why?* Look at one round: $P_i = p P_{i+1} + (1-p) P_{i-1}$ with $P_0 = 0$ and $P_N = 1$. Solving this equation gives the first formula, and the second one is found in the same way.

## How it is simulated

Play round by round until every game has ended.

## What you see

![Gambler's ruin](figure.png)

- **Left:** some games, ending in a win (blue) or ruin (grey).
- **Middle:** the probability of winning, for every starting capital.
- **Right:** the average length of a game.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `start` | starting capital (left panel) |
| `target` | the gambler stops on reaching this |
| `p` | probability of winning one round |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `p <- 18/37; start <- 25; target <- 30`. Betting on red in roulette, with 25 euros and hoping for 30. The chance of success is about 70%, instead of 83% in a fair game.

---
[← 4.1 Simple random walk](../4.1-simple-random-walk) · [All chapters](../../README.md) · Next: [4.3 Random walk in 2D and 3D →](../4.3-random-walk-2d-3d)
