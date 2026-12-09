# 1.2 Poisson process with random rate

*Continuous time · values 0, 1, 2, … · also called a mixed Poisson process · [run.R](run.R) · [simulate.R](simulate.R)*

Drivers have accidents like a Poisson process, but careful drivers have a low rate and careless ones a high rate. Pick a driver at random: the rate is now random too. It is drawn **once** and then stays the same for the whole path.

## Definition

Let $N$ be a Poisson process with rate 1, and $V > 0$ a random variable independent of it. Let $a(t)$ be an increasing function with $a(0) = 0$, the **clock**. The process is

```math
M_t = N_{V a(t)} .
```

Given $V = v$, it is a Poisson process whose rate at time $t$ is $v a'(t)$.

The code takes $V \sim \mathrm{Gamma}(\text{shape}, \text{rate})$ and offers two clocks:

- **linear**, $a(t) = t$: an ordinary Poisson process with random rate $V$;
- **exponential**, $a(t) = e^t - 1$. With $V \sim \mathrm{Exp}(1)$, i.e. shape = rate = 1, this is the process of Bruss and Rogers [1], and the default here.

## Main properties

- **Distribution.** Averaging the Poisson distribution over $V$ gives a negative binomial distribution with size equal to the shape of $V$ and success probability

```math
p_t = \frac{\text{rate}}{\text{rate} + a(t)} .
```

- **More spread than Poisson.** Writing $\mu = E(M_t) = E(V) a(t)$, the variance is $\mu + \mu^2/\text{shape}$, always larger than the mean.
- **Increments are not independent.** Many points so far suggest a large $V$, so we expect many more.
- **Learning the rate.** The best estimate of $V$ from the path so far is

```math
E(V \mid M_s,\ s \le t) = \frac{\text{shape} + M_t}{\text{rate} + a(t)} .
```

For the Bruss–Rogers process this estimate is $(M_t + 1) e^{-t}$. Multiplying by $a'(t) = e^t$, the next point arrives at rate $M_t + 1$. That is exactly how a [Yule process](../../2-branching-family/2.2-yule) grows, and it leads to the [Pascal process](../../3-bridges/3.1-pascal).

## How it is simulated

1. Draw $V$ once.
2. Draw the number of points up to the time horizon, which is Poisson with mean $V a(t_{\max})$.
3. Scatter that many points uniformly on $[0, a(t_{\max})]$ and translate them back to real time with the inverse of $a$.

## What you see

![Random Poisson process](figure.png)

- **Left:** paths. Each has its own $V$, so they fan out.
- **Middle:** the final count follows the negative binomial. A Poisson distribution with the same mean (grey) is far too narrow.
- **Right:** three paths whose $V$ we fixed in advance (dashed). The estimate starts at $E(V)$ and moves towards the true value.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `shape`, `rate` | distribution of $V$; its mean is shape / rate |
| `clock` | `"exponential"` or `"linear"` |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `shape <- 50; rate <- 50`. Now $V$ is almost always close to 1, and the process is almost an ordinary Poisson process.

## Reference

[1] F. T. Bruss, L. C. G. Rogers, *Pascal processes and their characterization*, Stochastic Processes and their Applications 37 (1991) 331–338. [doi:10.1016/0304-4149(91)90052-E](https://doi.org/10.1016/0304-4149%2891%2990052-E)

---
[← 1.1 Poisson process](../1.1-poisson) · [All chapters](../../README.md) · Next: [2.1 Galton–Watson process →](../../2-branching-family/2.1-galton-watson)
