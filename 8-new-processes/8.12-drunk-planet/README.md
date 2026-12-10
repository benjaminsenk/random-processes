# 8.12 Drunk planet

*Continuous time · an orbit in the plane · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

A planet goes around the sun. But it is drunk: now and then, at a random moment, it staggers a little. How long until it flies away for ever?

## Definition

The planet moves by Newton's law around a sun that stands still. At random moments, far apart, its velocity gets a **kick**: both components change by independent normal amounts with mean 0 and standard deviation $s$. The kicks prefer no direction: they push forwards as often as backwards.

We choose the units so that the planet starts on a circle of radius 1 with speed 1. Its energy is then $-1/2$. It is **free** as soon as its energy is 0 or more.

## Main properties

**Theorem 1 (it always gains).** A kick adds $s^2$ to the energy on average, whatever the orbit.

*Proof.* A kick $\xi$ changes the energy $v^2/2 - 1/r$ by $v \cdot \xi + |\xi|^2/2$. The first term has mean 0, and $E|\xi|^2 = 2s^2$. ∎

**Theorem 2 (the life of a drunk planet).** For small $s$, the number of kicks until the planet is free is

```math
T = \frac{1}{2s^2} \cdot \frac1G, \qquad G \text{ from the gamma distribution with shape } 2 .
```

The mean is $1/(2s^2)$, the median is only 60% of that, and **the variance is infinite**.

*Proof.* Let $X$ be minus the energy. The change $v \cdot \xi$ has variance $s^2v^2$, and at a random moment of the orbit the mean of $v^2$ is exactly $2X$. (This is the *virial theorem*.) So $X$ has drift $-s^2$ and variance $2s^2X$ per kick. For small $s$, $Y = 2X/s^2$ is therefore the diffusion $dY = -2 dt + 2\sqrt{Y} dB$, a **squared Bessel process of dimension $-2$**, started at $1/s^2$. Its time to reach 0 from $y$ is known to be $y/(2G)$. ∎

- **Why so different?** A planet that happens to fall close to the sun is fast, and a fast planet feels its kicks more. Some of them dive so deep that they need an enormous time to come out again.
- **Compare with** the [Cox–Ingersoll–Ross process](../../6-brownian-family/6.5-cox-ingersoll-ross): it is the same kind of equation, with a spring.

## How new is it?

That random disturbances throw comets out of the solar system was known long ago, with formulas for their lives. There the disturbances come from the large planets, when the comet passes by. Our kicks come at any moment of the orbit, and we did not find this case. All the tools are standard.

## How it is simulated

The place at a random moment of the orbit comes from Kepler's equation.

## What you see

![Drunk planet](figure.png)

- **Left:** some of the orbits of one planet, until it is free.
- **Middle:** the number of kicks that a planet survives.
- **Right:** for small kicks the theory is exact, for strong ones a little too low.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `kick` | strength of the kicks (the planet starts with speed 1) |
| `n_sim` | number of planets |
| `seed` | change for a different random realisation |

**Try:** `kick <- 0.2`, or change `seed` to see other orbits.

---
[← 8.11 Sunflower](../8.11-sunflower) · [All chapters](../../README.md) · Next: [8.13 Monkey with a backspace key →](../8.13-monkey)
