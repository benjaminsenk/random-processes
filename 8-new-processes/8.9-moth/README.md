# 8.9 Moth

*Discrete time · values in the plane · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

To fly straight at night, a moth keeps the moon at a constant angle. But a street lamp is not the moon. A moth that keeps a *lamp* at a constant angle flies in a spiral. Into the lamp?

## Definition

The lamp is at 0, the moth at a place $Z_n$ in the complex plane. In each step it flies a share $h$ of its distance to the lamp, in a direction that makes the angle $\Theta$ with the direction to the lamp:

```math
Z_{n+1} = Z_n\left(1 - h\,e^{i\Theta}\right), \qquad \Theta = \alpha + \text{normal error with standard deviation } \sigma .
```

The errors are independent. $\alpha = 0$ means "straight at the lamp", and $\alpha = 180°$ "straight away".

## Main properties

The log of the distance to the lamp is a random walk, because each step multiplies the distance by an independent factor. So its drift $d$ decides: **if** $d \lt 0$ **the moth is caught, if** $d \gt 0$ **it escapes.**

**Theorem.** For $0 \lt h \lt 1$,

```math
d = -\sum_{k=1}^{\infty} \frac{h^k}{k}\, \cos(k\alpha)\, e^{-k^2\sigma^2/2} .
```

*Proof.* $\log|1 - he^{i\theta}|$ is the real part of $\log(1 - he^{i\theta}) = -\sum h^k e^{ik\theta}/k$. Now take the mean, with $E\cos(k\Theta) = \cos(k\alpha)\,e^{-k^2\sigma^2/2}$ for a normal angle. ∎

- **The safe angle is just below 90°.** With $h = 0.1$: 87.1° for a sober moth, 88.6° for $\sigma = 40°$.
- **Being drunk saves nobody, but it takes longer.** More error brings $d$ closer to 0, and hardly changes its sign.
- **A totally drunk moth** (all directions equally likely) has $d = 0$ exactly. This is the mean value property of harmonic functions. Its log-distance is a random walk without drift, so it comes as close to the lamp as you like, and gets as far away as you like, again and again. It is never caught and never free.

## How new is it?

The moth and its spiral are an old story, and products of random numbers are well studied. The noisy moth and its formula we did not find, but a specialist would not be surprised by it.

## How it is simulated

One multiplication of complex numbers per step.

## What you see

![Moth](figure.png)

- **Left:** a moth, light blue at first and dark in the end.
- **Middle:** distances on a logarithmic scale: random walks with a drift.
- **Right:** the drift for every angle. Where it crosses 0, the moth is just safe.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `angle` | angle to the lamp in degrees, 0 = straight at it |
| `noise` | standard deviation of the error in degrees |
| `hop` | step length, as a share of the distance to the lamp |
| `n` | number of steps |
| `n_paths` | moths in the middle panel |
| `seed` | change for a different random realisation |

**Try:** `angle <- 88.6; n <- 5000`: will it be caught? And `noise <- 1000`, the totally drunk moth.

---
[← 8.8 Hourglass](../8.8-hourglass) · [All chapters](../../README.md) · Next: [8.10 Origami →](../8.10-origami)
