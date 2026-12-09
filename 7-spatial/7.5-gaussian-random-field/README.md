# 7.5 Gaussian random field

*2D · surfaces · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

Temperature on a map, ore in the ground, hills in a computer game: a random value at every point, with nearby points having similar values.

## Definition

A random height $Z(x)$ at every point $x$ of the plane, such that any collection of heights is jointly normal, with mean 0 and

```math
\mathrm{Cov}\bigl(Z(x), Z(y)\bigr) = \sigma^2 \exp\left(-\frac{|x - y|^2}{2\ell^2}\right) .
```

In the code the reach $\ell$ is `reach` and $\sigma$ is `sd`.

## Main properties

- **Same everywhere, in all directions.** The covariance depends only on the distance.
- **Reach.** At distance $\ell$ the correlation is 0.61, at $2\ell$ it is 0.14, and at $3\ell$ only 0.01.
- **Smooth.** This covariance gives very smooth hills. Others give rougher landscapes. [Fractional Brownian motion](../../6-brownian-family/6.6-fractional-brownian-motion) is a rough relative on a line.

## How it is simulated

The grid has 80 × 80 = 6400 points, so the covariance matrix has 41 million entries. Its square root, as used for [fractional Brownian motion](../../6-brownian-family/6.6-fractional-brownian-motion), would be very slow. But if opposite sides of the square are glued together, the covariance is the same seen from every point, and the fast Fourier transform (FFT) computes the square root in an instant: transform independent noise, multiply by the square root of the transformed covariance, and transform back.

## What you see

![Gaussian random field](figure.png)

- **Left:** the field as a map.
- **Middle:** the same field as a landscape.
- **Right:** the covariance at different distances.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `reach` | how far the dependence reaches (the size of the hills) |
| `sd` | standard deviation of the heights |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `reach <- 0.03`. Many small hills.

---
[← 7.4 Ising model](../7.4-ising) · [All chapters](../../README.md) · Next: [7.6 Parking process →](../7.6-parking)
