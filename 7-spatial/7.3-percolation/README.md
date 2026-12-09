# 7.3 Percolation

*2D · coloured grids · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

A stone is full of tiny holes. Pour water on top: will it come out at the bottom? The answer flips from "surely not" to "surely yes" at one sharp value.

## Definition

Each site of an $L \times L$ grid is *open* with probability $p$, independently of the others. Open sites that are neighbours (up, down, left, right) belong to the same **cluster**. Water gets through if some cluster touches both the top and the bottom.

## Main properties

- **Phase transition.** On an infinite grid there is a critical value

```math
p_c \approx 0.5927 .
```

Below it all clusters are finite. Above it there is exactly one infinite cluster. Nobody knows an exact formula for this number.

- **On a finite grid** the transition is smooth, but it gets sharper as $L$ grows.
- **At the critical point** clusters of all sizes appear, with a fractal shape.
- **Link to Galton–Watson.** On an infinite tree instead of a grid, the cluster of the root is a [Galton–Watson process](../../2-branching-family/2.1-galton-watson), and the critical point is where the mean number of open children is 1.

## How it is simulated

With a trick of Newman and Ziff. Give every site a uniform random number $u$, and call it open at level $p$ if $u \le p$. Now open the sites in order of $u$, joining clusters along the way. One sweep covers all values of $p$ at once. The clusters are stored as trees ("union–find"): every site points to another one in the same cluster, up to a common root.

## What you see

![Percolation](figure.png)

- **Left:** one grid.
- **Middle:** probability that there is a way from top to bottom.
- **Right:** share of all sites in the largest cluster.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `p` | probability that a site is open |
| `L` | the grid is L x L |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `p <- 0.55`. Just a little below the critical point, there is (almost always) no way through.

---
[← 7.2 Thomas cluster process](../7.2-thomas-cluster) · [All chapters](../../README.md) · Next: [7.4 Ising model →](../7.4-ising)
