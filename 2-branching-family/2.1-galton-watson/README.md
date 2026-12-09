# 2.1 Galton–Watson process

*Discrete time · values 0, 1, 2, … · [run.R](run.R) · [simulate.R](simulate.R)*

Galton and Watson asked how likely it is that a family name dies out. Every individual has a random number of children, then leaves the population. Will there always be a next generation?

## Definition

Let $Z_n$ be the size of generation $n$, starting from $Z_0 = z_0$ ancestors. Then

```math
Z_{n+1} = \xi_1 + \xi_2 + \dots + \xi_{Z_n},
```

where $\xi_i$ is the number of children of individual $i$. All these numbers are independent with the same **offspring distribution**. Write $m = E(\xi)$ for its mean and $f(s) = E(s^{\xi})$ for its generating function.

## Main properties

- **Mean:** $E(Z_n) = z_0 m^n$.
- **Extinction.** A family with one ancestor is extinct by generation $n+1$ exactly when the family of each child is extinct within $n$ generations. So

```math
q_0 = 0, \qquad q_{n+1} = f(q_n), \qquad q = \lim_{n\to\infty} q_n,
```

and the probability of eventual extinction, $q$, is the smallest solution of $q = f(q)$ in $[0, 1]$. With $z_0$ ancestors it is $q^{z_0}$.

- **Three regimes** (if the number of children is not always exactly 1):

| | | Extinction |
|---|---|---|
| $m \lt 1$ | subcritical | certain, and fast |
| $m = 1$ | critical | certain, although the mean stays constant |
| $m \gt 1$ | supercritical | with probability $q \lt 1$; otherwise the population grows without limit |

## How it is simulated

One generation at a time. Drawing every child separately would be slow for large populations, so the code draws the generation total in one go. For example, the sum of $z$ independent Poisson($m$) numbers is Poisson($mz$).

## What you see

![Galton–Watson process](figure.png)

- **Left:** paths. Many go extinct early (grey), and those that survive take off.
- **Middle:** probability of being extinct by generation $n$, rising towards $q$ (dashed).
- **Right:** one family tree, the longest-lived of 50 attempts, so that there is something to see.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `m` | mean number of children |
| `offspring` | `"poisson"`, `"geometric"` (on 0, 1, 2, …) or `"binary"` (0 or 2 children, needs `m <= 2`) |
| `z0` | number of ancestors |
| `n_gen` | number of generations |
| `tree_depth` | generations shown in the tree |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `m <- 1; n_gen <- 100`. The expected size stays at 1 forever, and yet almost every family is gone.

---
[← 1.7 Fractional Poisson process](../../1-poisson-family/1.7-fractional-poisson) · [All chapters](../../README.md) · Next: [2.2 Yule process →](../2.2-yule)
