# 2.2 Yule process

*Continuous time · values 1, 2, 3, … · also called a pure birth process · [run.R](run.R) · [simulate.R](simulate.R)*

Bacteria that split, or species that branch into new species: every individual gives birth at rate $\beta$, independently of the others, and nobody dies. The more there are, the faster they grow.

## Definition

The Yule process $Y_t$ is the continuous-time Markov chain that jumps

```math
k \longrightarrow k + 1 \quad \text{at rate} \quad \beta k .
```

Usually $Y_0 = 1$. Bruss and Rogers [1] take $\beta = 1$.

## Main properties

- **Distribution.** Starting from one individual, $Y_t$ is geometric:

```math
P(Y_t = n) = e^{-\beta t}\left(1 - e^{-\beta t}\right)^{n-1}, \qquad n = 1, 2, \dots
```

Starting from $y_0$ individuals, it is the sum of $y_0$ independent copies, so $Y_t - y_0$ is negative binomial.
- **Mean:** $E(Y_t) = y_0 e^{\beta t}$.
- **Early luck lasts.** As time goes on, $e^{-\beta t} Y_t$ settles at a random level $W$, which is $\mathrm{Gamma}(y_0, 1)$ distributed. A family that gets its first births early stays ahead forever.
- **Link to Galton–Watson.** Observed only at times 0, 1, 2, …, it is a [Galton–Watson process](../2.1-galton-watson). One individual turns into a geometric number 1, 2, 3, … of individuals, with mean $e^{\beta}$.
- **Link to Pascal.** For $\beta = 1$ and $y_0 = 1$, the process $Y_t - 1$ is the standard [Pascal process](../../3-bridges/3.1-pascal).

## How it is simulated

With $k$ individuals alive, the next birth comes after an $\mathrm{Exp}(\beta k)$ waiting time. Draw these times one after another and add them up.

## What you see

![Yule process](figure.png)

- **Left:** paths on a logarithmic scale, where exponential growth is a straight line.
- **Middle:** the final population, against the negative binomial distribution.
- **Right:** eight rescaled paths $e^{-\beta t} Y_t$. Each settles at its own level $W$. The average (orange) is $y_0$.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `beta` | birth rate of one individual |
| `y0` | population at time 0 |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `y0 <- 50; t_max <- 2`. With many ancestors luck averages out, and all paths stay close to the mean.

## Reference

[1] F. T. Bruss, L. C. G. Rogers, *Pascal processes and their characterization*, Stochastic Processes and their Applications 37 (1991) 331–338. [doi:10.1016/0304-4149(91)90052-E](https://doi.org/10.1016/0304-4149%2891%2990052-E)

---
[← 2.1 Galton–Watson process](../2.1-galton-watson) · [All chapters](../../README.md) · Next: [3.1 Pascal process →](../../3-bridges/3.1-pascal)
