# 9.3 Adrenaline walk

*Discrete time · real values · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Going on in the same direction is exciting, so the walker speeds up. Turning around is frightening, so it slows down.

## Definition

Directions are fair coin tosses. The first step has length 1. After that, a step in the same direction as the one before is $g$ times as long, and a step in the other direction is $g$ times shorter. In the code, $g$ is `gain`.

## Main properties

- **Step lengths.** "Same direction or not" is again a fair coin. So step $n$ has length $g^K$, where $K$ is a [simple random walk](../../4-random-walks/4.1-simple-random-walk) after $n - 1$ steps.
- **Typical and average have nothing in common.** The typical (median) step length stays near 1 forever. But the mean grows exponentially, since

```math
E(g^K) = \left(\frac{g + g^{-1}}{2}\right)^{n-1} .
```

- **Everything or nothing.** The longest steps have lengths of order $g^{c\sqrt n}$, and they dwarf all the others. So the walk seems to stand still for a long time, has a fit, and stands still again. Seen from far away only the last fit is visible.

## How new is it?

The rule is ours, and I did not search for it specifically. Sums of exponentials of random walks are well known (in finance and in the theory of random media), so the behaviour below is familiar to experts.

## How it is simulated

As in the definition.

## What you see

![Adrenaline walk](figure.png)

- **Left:** four walks, each scaled to its own largest distance. Flat parts are not rest: the steps are just too small to see.
- **Middle:** the length of the steps.
- **Right:** the exponent $K$ of the last step.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `gain` | factor by which steps get longer or shorter |
| `n` | number of steps |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `gain <- 1.5`. The fits are now so violent that paths look like staircases.

---
[← 9.2 Time traveller](../9.2-time-traveller) · [All chapters](../../README.md) · Next: [9.4 Snake →](../9.4-snake)
