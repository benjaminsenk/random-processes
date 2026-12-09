# 1.7 Fractional Poisson process

*Continuous time · values 0, 1, 2, … · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

Light flashing from a single tiny crystal, or someone answering emails: bursts of activity, and then a pause that can last almost any length of time.

## Definition

A [renewal process](../1.5-renewal) whose waiting times have the **Mittag-Leffler distribution**

```math
P(T > t) = E_\beta(-\lambda t^\beta), \qquad\text{where}\quad E_\beta(x) = \sum_{k=0}^\infty \frac{x^k}{\Gamma(1 + \beta k)}, \qquad 0 < \beta \le 1 .
```

For $\beta = 1$, $E_1(x) = e^x$, and this is the [Poisson process](../1.1-poisson). The name comes from its equations: they are those of the Poisson process with a *fractional* derivative, of order $\beta$, in place of the ordinary one.

## Main properties

- **Long pauses.** For $\beta \lt 1$ the waiting times have a power-law tail,

```math
P(T > t) \approx \frac{t^{-\beta}}{\lambda\,\Gamma(1 - \beta)} ,
```

so heavy that the mean waiting time is infinite.

- **It slows down.** The mean number of points is

```math
E(N_t) = \frac{\lambda t^\beta}{\Gamma(1 + \beta)} ,
```

which grows more slowly than $t$. The longer you watch, the more likely you are to be in a long pause.

- **It remembers.** After a long pause, expect the pause to go on. The Poisson process has no such memory.

## How it is simulated

By the waiting times. A Mittag-Leffler number is an exponential number (to the power $1/\beta$) times a certain function of an independent uniform number; the formula is in `fpp_waits`.

## What you see

![Fractional Poisson process](figure.png)

- **Left:** paths with bursts and long flat pieces.
- **Middle:** the chance that a waiting time exceeds $t$. It follows a power law, while an exponential one (grey) vanishes.
- **Right:** the mean number of points.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `beta` | between 0 and 1: smaller = longer pauses; 1 = Poisson process |
| `lambda` | rate parameter |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `beta <- 0.4`. Extreme pauses. Some paths do almost nothing.

---
[← 1.6 Hawkes process](../1.6-hawkes) · [All chapters](../../README.md) · Next: [2.1 Galton–Watson process →](../../2-branching-family/2.1-galton-watson)
