# 1.5 Renewal process

*Continuous time · values 0, 1, 2, … · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

A light bulb burns out and is replaced at once, again and again. In a Poisson process the waiting times must be exponential. Here they can have any distribution.

## Definition

Let $T_1, T_2, \dots$ be independent positive waiting times with the same distribution and mean $\mu$. The process counts renewals:

```math
N_t = \max\{n : T_1 + T_2 + \dots + T_n \le t\}.
```

The code uses Gamma waiting times. With shape 1 they are exponential, and this is the [Poisson process](../1.1-poisson).

## Main properties

- **Long run:** $N_t / t \to 1/\mu$.
- **Distribution:** $N_t \ge n$ means that renewal $n$ comes by time $t$, so $P(N_t \ge n) = P(T_1 + \dots + T_n \le t)$.
- **Inspection paradox.** Arrive at some moment and measure the interval you landed in. It is longer than average, since long intervals cover more time. If a waiting time has density $f(x)$, the interval you land in has (in the long run) density

```math
\frac{x f(x)}{\mu} .
```

That is why the bus you wait for always seems late.

## How it is simulated

Draw waiting times one after another and add them up, until passing the time horizon.

## What you see

![Renewal process](figure.png)

- **Left:** paths, with the exact expected value.
- **Middle:** the final count. Regular waiting times make it much less spread than a Poisson process with the same mean waiting time (grey).
- **Right:** the length of the interval containing the last moment `t_max`. It follows the length-biased density, not the ordinary one (grey).

## Parameters

| In `run.R` | Meaning |
|---|---|
| `shape` | regularity of the waiting times: 1 = Poisson process, larger = more regular, smaller = more clumped |
| `mean` | mean waiting time |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `shape <- 0.5`. Waiting times are now clumped: many short ones and a few very long ones. The inspection paradox becomes extreme.

---
[← 1.4 Compound Poisson process](../1.4-compound-poisson) · [All chapters](../../README.md) · Next: [1.6 Hawkes process →](../1.6-hawkes)
