# 7.6 Parking process

*1D · sets of points · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Cars park along a street at random places, with no marked spaces. Every driver picks a spot that is free, and nobody ever leaves. In the end there are gaps everywhere, all too short for one more car. How much of the street is wasted?

## Definition

Cars of length 1 arrive one after another on a street of length $L$. Each parks at a uniformly random place among those where it fits. The process stops when no gap of length 1 or more is left.

## Main properties

- **Rényi's parking constant (1958).** On a long street, the share covered by cars tends to

```math
\int_0^\infty \exp\left(-2\int_0^t \frac{1 - e^{-u}}{u}\,du\right) dt = 0.7476\ldots
```

So about a quarter of the street is wasted.

- **Expected number of cars** $M(L)$. The first car splits the street into two independent smaller ones, hence

```math
M(L) = 1 + \frac{2}{L - 1} \int_0^{L-1} M(x)\,dx \qquad (L > 1) .
```

- **Short gaps are the most common,** but all lengths below 1 occur.
- The same model describes molecules sticking to a surface.

## How it is simulated

After the first car has parked, the two remaining pieces of street have nothing to do with each other. So each piece is filled separately, in the same way.

## What you see

![Parking process](figure.png)

- **Left:** twelve streets, all full.
- **Middle:** the share of the street covered. Very short streets are special: with $L = 1$ one car fills everything, and just below 2 it wastes half.
- **Right:** the gaps between parked cars.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `length` | length of the street, in cars |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `length <- 5`. On short streets the share varies a lot from street to street.

---
[← 7.5 Gaussian random field](../7.5-gaussian-random-field) · [All chapters](../../README.md) · Next: [7.7 Abelian sandpile →](../7.7-sandpile)
