# 7.1 Spatial Poisson process

*2D and 3D · sets of points · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Stars in the sky, raisins in a cake, trees in a forest: points scattered with no pattern at all. This is the [Poisson process](../../1-poisson-family/1.1-poisson) with space in place of time.

## Definition

A random set of points in the plane or in space is a Poisson process with **intensity** $\lambda$ if

1. the numbers of points in regions that do not overlap are independent,
2. the number of points in a region $A$ is Poisson distributed with mean $\lambda \cdot |A|$, where $|A|$ is its area or volume.

## Main properties

- **Given the number** of points in a region, they are independent and uniform.
- **Nearest neighbour.** In the plane, the distance from a point to the nearest other point exceeds $r$ if a disc of radius $r$ is empty:

```math
P(D > r) = e^{-\lambda \pi r^2} .
```

- **Randomness is not evenness.** The picture has clumps and holes, although no point knows about any other. Points spread evenly would be a sign of repulsion.

## How it is simulated

Draw a Poisson number of points, then place each uniformly. For the distances, opposite sides of the square are glued together, so that points near the edge have neighbours too.

## What you see

![Spatial Poisson process](figure.png)

- **Left:** points in the unit square.
- **Middle:** points in the unit cube. Near points are larger and darker.
- **Right:** distance to the nearest neighbour in the plane.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `intensity` | mean number of points |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `intensity <- 20`. With few points it is even easier to see patterns that are not there.

---
[← 6.7 Stable Lévy process](../../6-brownian-family/6.7-stable-levy) · [All chapters](../../README.md) · Next: [7.2 Thomas cluster process →](../7.2-thomas-cluster)
