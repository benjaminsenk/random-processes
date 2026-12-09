# 5.6 SIR epidemic

*Continuous time · numbers of people · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

People are **S**usceptible, **I**nfected or **R**ecovered (and immune). One sick person arrives in a town. Will there be an epidemic, and how large?

## Definition

In a population of $N$ people, with $S$ susceptible and $I$ infected:

```math
(S, I) \to (S - 1,\ I + 1) \quad\text{at rate } \beta\,\frac{S\,I}{N}, \qquad\qquad (S, I) \to (S,\ I - 1) \quad\text{at rate } \gamma I .
```

## Main properties

Let $R_0 = \beta/\gamma$, the mean number of people infected by the first patient in a large town.

- **If** $R_0 \le 1$, there are only small outbreaks.
- **If** $R_0 \gt 1$, there are two possibilities and little in between. With probability about $(1/R_0)^{I_0}$ the disease dies out early, by luck. Otherwise it becomes a large epidemic.
- **Link to branching.** At the start almost everyone is susceptible, so the infected form a [birth–death process](../../2-branching-family/2.3-birth-death) with birth rate $\beta$ and death rate $\gamma$. Its extinction probability is the formula above.
- **Deterministic model.** For large numbers, the process follows the differential equations $S' = -\beta S I/N$ and $I' = \beta S I/N - \gamma I$. They know nothing about the lucky escape.

## How it is simulated

With the Gillespie algorithm, as for the [birth–death process](../../2-branching-family/2.3-birth-death). The distribution of the total is exact: the code follows the probabilities through all pairs (new infections so far, recoveries so far).

## What you see

![SIR epidemic](figure.png)

- **Left:** one fairly large epidemic.
- **Middle:** the number of infected in many epidemics. Some die out at once. The others follow the deterministic curve (orange), earlier or later.
- **Right:** the total number ever infected has two peaks: a lucky escape or a large epidemic.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `N` | population size |
| `I0` | infected at the start |
| `beta` | infection rate: contacts per infected person per unit of time |
| `gamma` | recovery rate: 1 / mean time of being ill |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `beta <- 1`. The critical case, R0 = 1. The two peaks are gone, and most outbreaks are small.

---
[← 5.5 M/M/1 queue](../5.5-queue) · [All chapters](../../README.md) · Next: [6.1 Brownian motion →](../../6-brownian-family/6.1-brownian-motion)
