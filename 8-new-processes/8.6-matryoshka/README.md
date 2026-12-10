# 8.6 Matryoshka walk

*Discrete time · integer values · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Open a Russian doll and there is a smaller one inside. Look at the first half of this walk, and you see a smaller version of the whole.

## Definition

Each step is $+1$ or $-1$. The first step is a fair coin toss. For $n \ge 2$:

- with probability $p$, step $n$ **copies step** $\lfloor n/2 \rfloor$;
- otherwise it is a new fair coin toss.

So step 100 may copy step 50, which may have copied step 25, then 12, 6, 3, 1. $S_n$ is the sum of the first $n$ steps.

## Main properties

Steps form a binary tree: step $n$ has the children $2n$ and $2n+1$. Call the steps $2^k, \dots, 2^{k+1}-1$ generation $k$, and let $V_k$ be the variance of their sum.

**Theorem (phase transition at** $p = 1/\sqrt2 \approx 0.707$**).** For large $n$, the variance of $S_n$ grows like

| $p$ | $\mathrm{Var}(S_n)$ grows like | |
|---|---|---|
| below $1/\sqrt2$ | $n$ | spreads like an ordinary random walk |
| equal to $1/\sqrt2$ | $n \log n$ | the border |
| above $1/\sqrt2$ | $n^{2 + 2\log_2 p}$ | spreads faster: the first few steps decide everything |

*Proof.* Given generation $k$, with sum $B$, every step of generation $k+1$ has mean $p$ times its parent, so the sum of the new generation has mean $2pB$. Given their parents, the $2^{k+1}$ new steps are independent with variance $1 - p^2$. So

```math
V_{k+1} = 4p^2\, V_k + 2^{k+1}(1 - p^2), \qquad V_0 = 1 .
```

The first term multiplies by $4p^2$ in each generation, the second one by 2. The larger wins, and they tie when $2p^2 = 1$. The sum over all generations grows at the same speed, because $E(B_{k+1} \mid \text{the past}) = 2pB_k$ makes all the covariances positive and geometric. ∎

- **Compare with the elephant.** The [elephant walk](../../4-random-walks/4.4-elephant-walk) copies a *random* earlier step, and also has a phase transition, but at another place.
- **The exact distribution** for $n = 2^k - 1$ follows from a recursion: both halves of the tree below a step are independent copies of the same thing.

## How new is it?

The tree behind it is well known: information that is passed down a tree with errors is called *broadcasting on trees*, and $2p^2 = 1$ is its famous *Kesten–Stigum bound*. Reading the tree from left to right as a random walk is the new part; we did not find it in the literature.

## How it is simulated

One generation at a time: the parents of generation $k+1$ are all in generation $k$.

## What you see

![Matryoshka walk](figure.png)

- **Left:** paths. The dotted lines are at 128, 256, 512: each stretch between them is an inaccurate copy of the one before, twice as long.
- **Middle:** the position at the end. For large $p$ it has two humps: the walk has to take sides.
- **Right:** the variance per step. For $p = 0.5$ it levels off; for $p$ above 0.707 it grows like a power.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `p` | probability that step n copies step n/2 |
| `k` | the walk has 2^k - 1 steps |
| `n_paths` | paths in the left panel |
| `n_sim` | number of simulations behind the other panels |
| `seed` | change for a different random realisation |

**Try:** `p <- 1` (a straight line), or `p <- 0.7` (the border).

---
[← 8.5 Coral process](../8.5-coral) · [All chapters](../../README.md) · Next: [8.7 Bloodhound →](../8.7-bloodhound)
