# 9.4 Snake

*Discrete time · snakes on a grid · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

A snake crawls over a grid at random and grows all the time. When it bites into its own body, it loses everything behind the bite.

## Definition

In each step, the head moves to a neighbouring cell: straight on with probability `straight`, otherwise left or right with equal probability. It never turns back on the spot. The tail stays where it is, so the snake grows by one cell.

If the head enters a cell of its own body, the part of the body beyond that cell falls off. What remains is the loop that it has just closed.

## Main properties

**Theorem.** Let `straight` = 1/3, so that all three ways are equally likely. In the long run, the length $L$ of the snake satisfies

```math
P(L > k) = \frac{c_k}{4 \cdot 3^{k-1}}, \qquad k \ge 1,
```

where $c_k$ is the number of *self-avoiding walks* with $k$ steps on the square grid: 4, 12, 36, 100, 284, 780, …

*Proof.* The body is always the longest stretch of the latest path that visits no cell twice. So $L \gt k$ means that the last $k + 1$ positions are all different. The last $k$ steps are equally likely to be any of the $4 \cdot 3^{k-1}$ walks that never turn back on the spot, and $c_k$ of these are self-avoiding. ∎

- **The beauty of it.** Nobody knows a formula for $c_k$. Counting self-avoiding walks is one of the famous hard problems of combinatorics. So nobody knows the exact law of this silly snake either. Turned around: playing snake is a way to estimate these numbers!
- **How fast the tail decays.** Since $c_k$ grows roughly like $2.638^k$, long snakes become rarer by a factor of about $2.638/3 = 0.88$ per cell.

## How new is it?

I found no match for the process in a short search. It is a relative of the famous *loop-erased random walk*, which throws away the loop and keeps the tail. Our snake does the opposite. The theorem is little more than a change of viewpoint, but I like it.

## How it is simulated

Draw the path of the head. Then the length is easy: it grows by one, unless the head was last in its present cell $k$ steps ago and that cell is still part of the body; then it becomes $k$.

## What you see

![Snake](figure.png)

- **Left:** the longest snake of all, light tail and dark body, with its head in orange. Light grey is the path it had crawled before.
- **Middle:** the length over time.
- **Right:** how often the snake is longer than $k$.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `straight` | probability of going straight on (otherwise left or right) |
| `n` | number of steps |
| `seed` | random seed |

**Try:** `straight <- 0.8`. A determined snake, which bites itself less often and grows much longer.

---
[← 9.3 Adrenaline walk](../9.3-adrenaline-walk) · [All chapters](../../README.md) · Next: [9.5 Galaxy →](../9.5-galaxy)
