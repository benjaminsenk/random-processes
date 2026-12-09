# 8.1 Habit process

*Continuous time · values 0, 1, 2, … · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

You visit a friend after some days. Out of habit, you often come back after exactly the same number of days. Sometimes you break the habit and wait a new random time.

## Definition

The first waiting time is $\mathrm{Exp}(\lambda)$. Each later one is

- the same as the one before, with probability $h$ (`habit`),
- a new, independent $\mathrm{Exp}(\lambda)$ number otherwise.

$N_t$ counts the visits up to time $t$.

## Main properties

- **Every single waiting time is exponential,** whatever $h$ is, exactly as in a [Poisson process](../../1-poisson-family/1.1-poisson). A histogram of them cannot tell the two apart.
- **But they are correlated.** Waiting times $k$ places apart are equal with probability at least $h^k$, and otherwise independent, so their correlation is $h^k$.
- **The counts give it away.** In the long run,

```math
\frac{\mathrm{Var}(N_t)}{E(N_t)} \to \frac{1 + h}{1 - h} .
```

For a Poisson process this ratio is 1. For $h = 0.8$ it is 9.

*Why?* By the central limit theorem, the time of visit $n$ has variance about $n$ times the sum of all correlations, $1 + 2(h + h^2 + \dots) = (1+h)/(1-h)$, times the variance of one waiting time. Going from times to counts keeps this factor.

## How new is it?

Not very. Sequences that repeat their last value like this go back to Jacobs and Lewis in the 1970s. Here one of them is used as the waiting times of a counting process, as a warning: *exponential waiting times do not make a Poisson process*. They must be independent too.

## How it is simulated

Draw the waiting times one by one, and add them up.

## What you see

![Habit process](figure.png)

- **Left:** paths. The straight stretches are habits.
- **Middle:** the waiting times are perfectly exponential.
- **Right:** the number of visits is far more spread than in a Poisson process (grey).

## Parameters

| In `run.R` | Meaning |
|---|---|
| `rate` | rate of the exponential waiting times |
| `habit` | probability of repeating the previous waiting time |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `habit <- 0`. No habits: an ordinary Poisson process.

---
[← 7.7 Abelian sandpile](../../7-spatial/7.7-sandpile) · [All chapters](../../README.md) · Next: [8.2 Yule process with random rate →](../8.2-yule-random-rate)
