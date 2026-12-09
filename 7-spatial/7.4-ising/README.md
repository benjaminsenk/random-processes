# 7.4 Ising model

*2D, over time · grids of +1 and −1 · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

Iron is made of tiny magnets, each pointing up or down and preferring to agree with its neighbours. Heat disturbs them. Below a critical temperature they all line up by themselves, and the iron becomes a magnet.

## Definition

Each site $i$ of an $L \times L$ grid carries a *spin* $s_i = +1$ or $-1$. A configuration has the probability

```math
P(s) = \frac1Z \exp\left(\frac1T \sum_{i \sim j} s_i s_j\right),
```

where the sum is over all pairs of neighbours, $T$ is the temperature, and $Z$ is the constant that makes the probabilities add up to 1. Configurations in which neighbours agree are more likely, especially at low temperature.

## Main properties

- **Critical temperature** (Onsager, 1944):

```math
T_c = \frac{2}{\log(1 + \sqrt2)} \approx 2.269 .
```

- **Magnetisation.** Below $T_c$, one direction wins. The average spin of an infinite grid is then plus or minus

```math
\left(1 - \sinh(2/T)^{-4}\right)^{1/8} .
```

Above $T_c$ it is 0.

- Like [percolation](../7.3-percolation), it has a sharp phase transition, but here the sites depend on each other.

## How it is simulated

The constant $Z$ is a sum over $2^{L^2}$ configurations, so nobody can compute it directly. But a single spin, given its four neighbours, is easy:

```math
P(s_i = +1 \mid \text{neighbours}) = \frac{1}{1 + e^{-2h/T}}, \qquad h = \text{sum of the neighbours}.
```

Redraw one spin after another by this rule. The result is a [Markov chain](../../5-markov-chains-and-urns/5.1-markov-chain) whose stationary distribution is the Ising model. This idea is called *Gibbs sampling*. The code updates all the black fields of a chessboard at once, then all the white ones.

## What you see

![Ising model](figure.png)

- **Left:** the grid after the last sweep, started from random spins.
- **Middle:** its average spin, sweep by sweep.
- **Right:** average magnetisation at several temperatures, against the formula for an infinite grid. On a small grid it does not drop to exactly 0.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `temperature` | temperature; the critical one is about 2.269 |
| `L` | the grid is L x L, with L even |
| `n_sweeps` | sweeps over the grid (left and middle) |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `temperature <- 1`. Cold. Large regions form and fight. Sometimes the grid gets stuck with two regions and a straight border between them.

---
[← 7.3 Percolation](../7.3-percolation) · [All chapters](../../README.md) · Next: [7.5 Gaussian random field →](../7.5-gaussian-random-field)
