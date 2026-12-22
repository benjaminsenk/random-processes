# 8.23 Hungry fish

*Discrete time · the sizes of the fish · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

In a pond there are fish of different sizes. When two of them meet, one eats the other, and grows. In the end there is only one. Who?

## Definition

Two fish meet. A fish of size $a$ eats a fish of size $b$ with probability $a/(a+b)$; otherwise it is eaten. The winner then has the size $a + b$. In our simulation, the next two fish to meet are chosen at random, until only one is left.

## Main properties

**Theorem 1 (size is everything).** A fish is the last one with probability

```math
\frac{\text{its size at the start}}{\text{all sizes together}} ,
```

and it **does not matter how they meet**. Large fish may hunt small ones, or avoid each other, or wait until the others have finished: nothing changes.

*Proof.* When a fish of size $a$ meets one of size $b$, it has the size $a+b$ afterwards with probability $a/(a+b)$, and 0 otherwise. On average that is $a$, the same as before. So the mean size of each fish never changes. In the end it is either 0 or the sum $S$ of all sizes, so the probability of $S$ must be $a/S$. ∎

So a small fish has no clever plan, and it does not need one.

**Theorem 2 (the last fish has eaten little).** Start with $n$ fish of any sizes. The last fish has eaten on average only

```math
2\left(\frac12 + \frac13 + \dots + \frac1n\right) \approx 2\log n - 0.85
```

others with its own mouth.

*Proof.* Mark a random gram of fish. At each meal, let the fish win that brings the marked gram if it is in one of the two, and otherwise draw. The marked gram is in the first fish with probability $a/(a+b)$, so this is the same game. In the end, the last fish is the one that had the marked gram from the beginning. So it ate exactly when the marked gram was in one of the two that met. With $k$ fish in the pond, that has probability $2/k$. Add this up. ∎

In a pond of 100 fish there are 99 meals, and the winner has only eaten about **8 times**. All the others were already inside the fish that it ate.

## How new is it?

The rule is known: Aldous, Lanoue and Salez studied it in 2015 as the *compulsive gambler process*, with money in the place of fish. The first theorem is a classical argument with martingales. We did not find the number of meals, but the proof is short.

## How it is simulated

Exactly as defined.

## What you see

![Hungry fish](figure.png)

- **Left:** the sizes in one pond. The winner is often small for a long time.
- **Middle:** the chance of each fish, 5000 ponds.
- **Right:** the meals of the last fish.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of fish |
| `largest` | size of the largest fish; the smallest has size 1 |
| `n_sim` | number of ponds |
| `seed` | change for a different random realisation |

**Try:** `n <- 100; largest <- 1` (all fish have the same size).

---
[← 8.22 Earworm](../8.22-earworm) · [All chapters](../../README.md) · Next: [9.1 Procrastinator →](../../9-bizarre-processes/9.1-procrastinator)
