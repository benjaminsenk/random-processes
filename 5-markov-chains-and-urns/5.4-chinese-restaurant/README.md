# 5.4 Chinese restaurant process

*Discrete time · partitions · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Customers enter a restaurant with infinitely many tables. Each one joins a table, preferring the crowded ones, or opens a new one. It is used in statistics to sort data into groups without knowing the number of groups beforehand.

## Definition

The first customer sits at the first table. Customer $i$ then

- sits at a table with $k$ people with probability

```math
\frac{k}{\theta + i - 1} ,
```

- or opens a new table with probability

```math
\frac{\theta}{\theta + i - 1} .
```

## Main properties

- **Number of tables.** Customers open tables independently of each other, so the mean is the sum of the probabilities above, about $\theta \log n$. It grows forever, but very slowly.
- **The order does not matter.** Any two customers sit together with probability $1/(1 + \theta)$, even the first and the last.
- **Rich get richer.** The customers at table 1, against all others, form a [Pólya urn](../5.3-polya-urn).
- **Link to records.** For $\theta = 1$, customer $i$ opens a table with probability $1/i$, exactly the probability that the $i$-th of random numbers is a record. So the number of tables has the same distribution as the number of records (see the [Pascal process](../../3-bridges/3.1-pascal)).

## How it is simulated

Customer $i$ opens a new table with the probability above. Otherwise he picks a random earlier customer and joins that table. This gives every table a chance proportional to its size.

## What you see

![Chinese restaurant process](figure.png)

- **Left:** one evening. Each dot is a customer, each row a table, and the numbers are the final table sizes.
- **Middle:** the number of occupied tables.
- **Right:** its distribution, against the exact one.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `theta` | how much people like new tables |
| `n` | number of customers |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `theta <- 0.5`. People love company: a few huge tables.

---
[← 5.3 Pólya urn](../5.3-polya-urn) · [All chapters](../../README.md) · Next: [5.5 M/M/1 queue →](../5.5-queue)
