# 8.10 Origami

*Discrete time · a folded strip · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Take a strip of paper. Fold it somewhere. Fold it again somewhere else, through all the layers. And again.

## Definition

The strip has length 1. Each fold is at a **uniformly random place** of what is left. The shorter part comes to lie on the longer one. Let $L_n$ be the length after $n$ folds, and $C_n$ the number of creases on the paper.

## Main properties

**Length.** A fold at the share $U$ of the strip leaves the longer part, $\max(U, 1-U)$. This is uniform between 1/2 and 1, so

```math
E(L_n) = \left(\tfrac34\right)^n, \qquad E(\log L_n) = -n\,(1 - \log 2), \qquad \mathrm{Var}(\log L_n) = n\,(1 - 2\log^2 2) .
```

$\log L_n$ is a sum of independent terms, so $L_n$ is almost log-normal. A typical fold shortens the strip to 74% of its length; folding in half would be 50%.

**Theorem (creases).**

```math
E(C_n) = \frac{(2\log 2)^n - 1}{2\log 2 - 1}
```

*Proof.* Paper is never lost: the folded strip has length $L$, so it has $1/L$ layers **on average over all its places**. A fold at a uniform place makes one new crease in every layer there, so $1/L$ new creases in the mean. And

```math
E(1/L_n) = \left(2\int_{1/2}^1 \frac{du}{u}\right)^{n} = (2\log 2)^n .
```

Add this up over all folds. ∎

So the number of creases grows by the factor $2\log 2 \approx 1.386$ per fold. After 10 folds at random, there are 65 creases on average. Folding in half 10 times gives 1023.

## How new is it?

We did not find it in the literature, which is mostly about *choosing* folds well, or about crumpled paper. The formulas are short. What the typical crease pattern looks like, for example how long the longest piece without a crease is, we do not know.

## How it is simulated

The position of each piece of paper is a zigzag line. A fold at $c$ turns the line $x$ into $|x - c|$, and puts a crease wherever it crosses $c$.

## What you see

![Origami](figure.png)

- **Left:** where each piece of paper ends up. Every orange mark is a crease.
- **Middle:** the length of the folded strip.
- **Right:** the number of creases, far fewer than for folding in half (dashed).

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of folds |
| `n_sim` | number of simulations |
| `seed` | change for a different random realisation |

**Try:** `n <- 14`.

---
[← 8.9 Moth](../8.9-moth) · [All chapters](../../README.md) · Next: [8.11 Sunflower →](../8.11-sunflower)
