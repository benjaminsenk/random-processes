# 7.2 Thomas cluster process

*2D · sets of points · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Seeds fall near the tree they come from. So plants grow in clusters, even if the trees have since disappeared.

## Definition

1. Scatter *parents* as a [spatial Poisson process](../7.1-spatial-poisson) with intensity $\kappa$.
2. Each parent gets a Poisson number of *children*, with mean $\mu$.
3. Each child is displaced from its parent by a normal amount with standard deviation $\sigma$, independently in both directions.
4. Only the children are observed.

In the code $\kappa$, $\mu$, $\sigma$ are `parents`, `children`, `spread`.

## Main properties

- **Intensity:** $\kappa\mu$.
- **Pair correlation** $g(r)$: how many times more pairs of points at distance $r$ there are than in a Poisson process of the same intensity. Here

```math
g(r) = 1 + \frac{1}{4\pi\kappa\sigma^2}\, \exp\left(-\frac{r^2}{4\sigma^2}\right) .
```

A Poisson process has $g(r) = 1$. Here $g(r) \gt 1$ at short distances, because siblings are close, and $g(r) \approx 1$ far away.

- **It is one generation of a branching process** in space. With Poisson($\mu$) children per parent, it is a [Galton–Watson](../../2-branching-family/2.1-galton-watson) step.

## How it is simulated

Exactly as in the definition. Opposite sides of the square are glued together, so that clusters at the edge are not cut.

## What you see

![Thomas cluster process](figure.png)

- **Left:** one pattern, with the invisible parents marked.
- **Middle:** distance to the nearest neighbour, much shorter than in a Poisson process of the same intensity (grey).
- **Right:** the pair correlation $g(r)$. The dashed line, 1, is the Poisson process.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `parents` | mean number of clusters |
| `children` | mean number of points per cluster |
| `spread` | size of a cluster (standard deviation) |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `spread <- 0.1`. The clusters become so wide that they melt together, and the pattern looks like a Poisson process.

---
[← 7.1 Spatial Poisson process](../7.1-spatial-poisson) · [All chapters](../../README.md) · Next: [7.3 Percolation →](../7.3-percolation)
