# 4.6 Undo walk

*Discrete time · integer values · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

A random walk with an undo button, as in a text editor. Each undo takes back the last step that has not been taken back yet.

## Definition

In every round,

- with probability $u$ (`undo`), take back the latest step that still stands (if there is none, nothing happens),
- otherwise make a new step, $+1$ or $-1$ with equal probability.

Let $X_n$ be the position after $n$ rounds, and $H_n$ the number of steps that still stand.

This is a *backoff process*, studied by Fagin and others (2001) as a model of web browsing with the "back" button, here on the integers.

## Main properties

**The key.** $H_n$ goes up with probability $1 - u$ and down with probability $u$, whatever the positions are. And the $H_n$ steps that still stand are ordinary coin tosses. So $X_n$ has the distribution of a [simple random walk](../4.1-simple-random-walk) after the random number $H_n$ of steps. In particular $\mathrm{Var}(X_n) = E(H_n)$.

This gives three regimes:

| | Steps still standing | Typical distance |
|---|---|---|
| $u \lt 1/2$ | about $(1 - 2u) n$ | $\sqrt{n}$ |
| $u = 1/2$ | about $\sqrt{n}$ | $n^{1/4}$ |
| $u \gt 1/2$ | does not grow | does not grow |

For $u \gt 1/2$, write $r = (1-u)/u$. In the long run $H_n$ is geometric with ratio $r$, and

```math
P(X = k) = \frac{1 - r}{\sqrt{1 - r^2}}\; z^{|k|}, \qquad z = \frac{1 - \sqrt{1 - r^2}}{r} .
```

**A glimpse of something deep.** At $u = 1/2$, the walk explores a random tree of histories. Its scaling limit is known as the *Brownian snake*.

## How it is simulated

Each walk keeps its list of past positions; undo moves one place back in the list.

## What you see

![Undo walk](figure.png)

- **Left:** paths.
- **Middle:** the typical distance on logarithmic scales. At $u = 1/2$ the slope is 1/4, instead of 1/2 for a walk without undo (grey).
- **Right:** the position at the end, against the exact distribution.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `undo` | probability of pressing undo |
| `n` | number of steps |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `undo <- 0.7`. Too much regret: the walk never gets anywhere.

---
[← 4.5 Sinai's walk](../4.5-sinai-walk) · [All chapters](../../README.md) · Next: [5.1 Finite Markov chain →](../../5-markov-chains-and-urns/5.1-markov-chain)
