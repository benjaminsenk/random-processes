# 2.3 Birth–death process

*Continuous time · values 0, 1, 2, … · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

The [Yule process](../2.2-yule) with deaths added. A population can now shrink, and even disappear.

## Definition

Every individual independently gives birth at rate $\lambda$ and dies at rate $\mu$. The population $X_t$ jumps

```math
k \to k + 1 \quad\text{at rate } \lambda k, \qquad\qquad k \to k - 1 \quad\text{at rate } \mu k .
```

The state 0 is a trap. In the code, $\lambda$ is `birth` and $\mu$ is `death`.

## Main properties

- **Mean:** $E(X_t) = x_0 e^{(\lambda - \mu)t}$.
- **Extinction by time** $t$, starting from one individual:

```math
a(t) = \frac{\mu\,(e^{(\lambda-\mu)t} - 1)}{\lambda\,e^{(\lambda-\mu)t} - \mu}, \qquad\text{or}\quad \frac{\lambda t}{1 + \lambda t} \ \text{ if } \lambda = \mu .
```

From $x_0$ individuals it is $a(t)^{x_0}$, because families are independent.

- **Extinction ever:** certain if $\lambda \le \mu$, otherwise $(\mu/\lambda)^{x_0}$.
- **Link to Galton–Watson.** Look only at who is whose parent, not at the times. If we treat a birth as a split into two, each individual ends in a split with probability $\lambda/(\lambda+\mu)$ and in a death otherwise: the [Galton–Watson](../2.1-galton-watson) process with `"binary"` offspring.

## How it is simulated

With $k$ individuals alive, the next event comes after an $\mathrm{Exp}(k(\lambda+\mu))$ waiting time. It is a birth with probability $\lambda/(\lambda+\mu)$, otherwise a death. (This is known as the Gillespie algorithm.)

## What you see

![Birth–death process](figure.png)

- **Left:** paths; some hit 0 and stay there.
- **Middle:** probability of being extinct by time $t$.
- **Right:** the final population, against its exact distribution.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `birth` | birth rate of each individual |
| `death` | death rate of each individual |
| `x0` | population at time 0 |
| `t_max` | time horizon; keep `(birth - death) * t_max` below about 5 |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `birth <- 1; death <- 1; x0 <- 10; t_max <- 20`. The mean stays at 10, but by the end about 60% of populations are extinct.

---
[← 2.2 Yule process](../2.2-yule) · [All chapters](../../README.md) · Next: [2.4 Kingman coalescent →](../2.4-kingman-coalescent)
