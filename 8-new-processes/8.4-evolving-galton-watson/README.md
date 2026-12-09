# 8.4 Evolving Galton–Watson process

*Discrete time · values 0, 1, 2, … · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

In a [Galton–Watson process](../../2-branching-family/2.1-galton-watson) the mean number of children is the same for everyone, and below 1 the family must die out. Now let this mean be a random quantity that children *inherit*, with small changes.

## Definition

Every individual has a **fitness** $m$, and a Poisson($m$) number of children. Each child inherits

```math
m' = m \cdot e^{\sigma Z}, \qquad Z \sim N(0, 1),
```

independently of its siblings. The first individual has fitness $m_0$. In the code $m_0$ is `m` and $\sigma$ is `mutation`.

## Main properties

- **Rescue is always possible.** With $\sigma = 0$ and $m_0 \le 1$, extinction is certain. But for *any* $\sigma \gt 0$, however small, there is a positive chance of surviving forever.

*Proof.* With some probability a line of lucky mutations reaches a fitness above 2. From there on, count only children at least as fit as their parent. A child is one of these with probability 1/2, so each individual has a Poisson number of them with mean above 1. This is a supercritical Galton–Watson process, which survives with positive probability. ∎

- **Survival probability.** Let $Q_n(m)$ be the probability that the family of an individual with fitness $m$ is alive $n$ generations later. Then $Q_0 = 1$ and

```math
Q_{n+1}(m) = 1 - \exp\bigl(-m\,E\,Q_n(m e^{\sigma Z})\bigr) .
```

The code solves this numerically (orange curve).

- **The mean is absurd.** Adding up over all possible lines of descent,

```math
E(Z_n) = m_0^n\, \exp\left(\frac{\sigma^2}{12}\,(n-1)\,n\,(2n-1)\right) .
```

The exponent grows like $n^3$, so in the end it beats the decay $m_0^n$ by far. With $m_0 = 0.9$ and $\sigma = 0.1$, the mean after 50 generations is about $10^{85}$, although more than 90% of populations are long extinct.

## How new is it?

The idea that mutations rescue a dying population is well known in biology (*evolutionary rescue*), and branching processes with mutation are studied today. The ones I found use two types of individuals, or draw the fitness of a mutant afresh. In this one a child's fitness is its parent's times a random factor. It is also a special case of branching random walks, so I would call it a variant rather than a discovery.

## How it is simulated

Generation by generation, keeping the fitness of every individual. A population above 2000 is counted as rescued, since extinction is then practically impossible, and the run stops.

## What you see

![Evolving Galton–Watson process](figure.png)

- **Left:** many runs: most die out, some are rescued.
- **Middle:** the probability of being alive. Without mutation (grey) it goes to zero; with mutation it settles at the chance of rescue.
- **Right:** the average fitness in rescued runs. It crosses 1 (dashed) before the population takes off.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `m` | mean number of children of the first individual |
| `mutation` | size of mutations; 0 = ordinary Galton-Watson process |
| `n_gen` | number of generations |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `mutation <- 0.04`. Evolution is now slow, and few families live long enough to be rescued.

---
[← 8.3 Echo process](../8.3-echo) · [All chapters](../../README.md) · Next: [8.5 Coral process →](../8.5-coral)
