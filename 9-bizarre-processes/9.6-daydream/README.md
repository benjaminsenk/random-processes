# 9.6 Daydream

*2D, over time · grids of colours · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

Every cell of a canvas has a colour. All the time, each cell copies the colour of a neighbour, but not quite correctly. The picture never comes to rest.

## Definition

Every cell of an $L \times L$ canvas has a *hue*, an angle on the colour wheel. At first all hues are random. In each sweep, all cells at the same time choose one of five cells (themselves or a neighbour), copy its hue, and add a normal error with standard deviation $\sigma$ (`drift`).

## Main properties

- **Looking backwards.** Where did a cell get its colour? From a neighbour, who got it from a neighbour, and so on. Going back in time, this ancestry is a [random walk](../../4-random-walks/4.3-random-walk-2d-3d). The ancestries of two cells walk around until they meet, and then they stay together, as in the [Kingman coalescent](../../2-branching-family/2.4-kingman-coalescent).
- **Similarity.** If the ancestries of two cells met $T$ sweeps ago, the difference of their hues is the sum of $2T$ independent errors. So

```math
E \cos(\text{difference of hues}) = E\left(e^{-\sigma^2 T}\right),
```

up to the beginning of time, where all hues were random. The code computes this exactly, sweep by sweep.

- **The trick of the wheel.** Hues have no largest value. So the canvas can drift through all colours forever, without ever reaching an end.

## How new is it?

Not really new. Without drift it is the *voter model* of the 1970s, and voter models with opinions on a circle and imperfect copying have been studied. The exact formula for the similarity is a standard argument.

## How it is simulated

As in the definition. Opposite sides of the canvas are glued together.

## What you see

![Daydream](figure.png)

- **Left:** the canvas soon after the start.
- **Middle:** the canvas at the end.
- **Right:** how similar the hues of two cells are, depending on their distance (1 = equal, 0 = unrelated).

## Parameters

| In `run.R` | Meaning |
|---|---|
| `drift` | how wrong the copies are (in radians) |
| `n` | number of sweeps |
| `L` | the canvas is L x L |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `drift <- 0`. Perfect copies. No new colours appear, and old ones slowly die out.

---
[← 9.5 Galaxy](../9.5-galaxy) · [All chapters](../../README.md) · Next: [9.7 Drunk ant →](../9.7-drunk-ant)
