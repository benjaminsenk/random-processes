# 4.3 Random walk in 2D and 3D

*Discrete time · points of a 2D or 3D grid · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

"A drunk man will always find his way home, but a drunk bird may get lost forever." (attributed to Kakutani)

## Definition

On the grid of integer points in $d$ dimensions, each step goes to one of the $2d$ neighbouring points, all equally likely.

## Main properties

**Pólya's theorem (1921).** The walk returns to its starting point

- with probability 1 in one and two dimensions (*recurrent*),
- with probability only about 0.3405 in three dimensions (*transient*).

*Why?* The probability of being at the start at step $2k$ is of order $k^{-d/2}$. Added up over all $k$, this gives the mean number of returns. The sum is infinite for $d = 1, 2$ and finite for $d = 3$.

In two dimensions the return is certain but slow: after 60 steps only 56% of walks have been back.

## How it is simulated

Each step picks one of the $d$ axes and a direction. The theoretical curve comes from the probabilities $u_k$ of being at the start at step $2k$. If $f_j$ is the probability of returning *for the first time* at step $2j$, then

```math
u_k = f_1 u_{k-1} + f_2 u_{k-2} + \dots + f_k u_0 ,
```

and this is solved for $f_1, f_2, \dots$ one by one.

## What you see

![Random walk in 2D and 3D](figure.png)

- **Left:** a walk in the plane, light at the start and dark at the end. The orange point is the start.
- **Middle:** the same in space.
- **Right:** probability of having returned by step $n$, in 1, 2 and 3 dimensions. The dashed line is the 3D limit.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of steps in the pictures |
| `n_return` | the right panel follows walks for this many steps |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `n <- 100000`. Seen from far away, the grid disappears and the picture looks like [Brownian motion](../../6-brownian-family/6.1-brownian-motion).

---
[← 4.2 Gambler's ruin](../4.2-gamblers-ruin) · [All chapters](../../README.md) · Next: [5.1 Finite Markov chain →](../../5-markov-chains-and-urns/5.1-markov-chain)
