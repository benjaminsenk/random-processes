# 8.2 Yule process with random rate

*Continuous time · values 1, 2, 3, … · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Bacteria of an unknown species: some species grow fast, others slowly. Pick one at random. How many will there be on average at time $t$?

## Definition

Draw a birth rate $B \sim \mathrm{Gamma}(a, b)$ once (`shape` and `rate`). Then run a [Yule process](../../2-branching-family/2.2-yule) $Y_t$ with this birth rate, from one individual.

## Main properties

- **The mean explodes.** Given the rate, the mean is $e^{Bt}$, and averaging over $B$ gives

```math
E(Y_t) = \left(1 - \frac tb\right)^{-a} \quad\text{for } t < b, \qquad E(Y_t) = \infty \quad\text{for } t \ge b .
```

Every single path is finite at all times, but from time $b$ on, the mean is infinite. Before it, already at time $b/2$, the variance became infinite, and at $b/3$ the third moment.

- **Yule–Simon.** If $B$ is exponential ($a = 1$), then $Y_t$ has exactly the *Yule–Simon distribution* with parameter $\rho = b/t$:

```math
P(Y_t = n) = \rho\,\frac{\Gamma(n)\,\Gamma(\rho + 1)}{\Gamma(n + \rho + 1)}, \qquad P(Y_t > n) \approx \Gamma(\rho + 1)\, n^{-\rho} .
```

*Proof.* Given $B$, $Y_t$ is geometric with success probability $U = e^{-Bt}$. Since $P(U \le x) = P(B \ge -\log(x)/t) = x^{b/t}$, the expected value of $U(1-U)^{n-1}$ is a Beta integral.

So this is a process whose tail gets heavier and heavier as time goes on: the power is $b/t$.

- **It accelerates.** If you do not know $B$ and have seen the path so far, the next birth comes at rate

```math
Y_t \cdot \frac{a + Y_t - 1}{b + \int_0^t Y_s\,ds} .
```

The fraction is the current best guess for $B$. (Compare the proof about the [Pascal process](../../3-bridges/3.1-pascal).)

## How new is it?

A new combination of old ideas. It does to the [Yule process](../../2-branching-family/2.2-yule) what the [random Poisson process](../../1-poisson-family/1.2-random-poisson) does to the Poisson process. The Yule–Simon distribution below is classical, but Yule (1925) got it the other way round, from a fixed rate and a random *time*. Yule processes with random rates have been studied too. I did not find this exact presentation, but any expert could derive it.

## How it is simulated

Draw the rate, then a Yule process. For the panels with many worlds, the population at one time is drawn directly: it is geometric, given the rate.

## What you see

![Yule process with random rate](figure.png)

- **Left:** paths, each with its own rate. The mean (orange) explodes, although no path does.
- **Middle:** the tail of $Y_t$ at half the explosion time, at the explosion time, and after it.
- **Right:** the average over more and more worlds. Before the explosion it settles down. After it, it never does: again and again, one enormous world drags it up.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `shape` | the birth rate is Gamma(shape, rate) distributed; shape = 1 is exponential |
| `rate` | rate parameter of the Gamma distribution; also the time at which the mean explodes |
| `horizon` | time horizon, in multiples of the explosion time |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `shape <- 5; rate <- 5`. The rates are now closer together, around 1, and the explosion comes later.

---
[← 8.1 Habit process](../8.1-habit) · [All chapters](../../README.md) · Next: [8.3 Echo process →](../8.3-echo)
