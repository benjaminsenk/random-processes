# 2.4 Kingman coalescent

*Continuous, backwards · trees · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Branching processes look forwards: who will descend from us? The coalescent looks backwards: take $n$ people today and trace their ancestors. Lines merge whenever two people share an ancestor, until a single common ancestor is left.

## Definition

Start with $n$ lineages. Going back in time, every pair merges at rate 1, independently. With $k$ lineages there are $k(k-1)/2$ pairs, so

```math
k \to k - 1 \quad \text{after an} \quad \mathrm{Exp}\left(\frac{k(k-1)}{2}\right) \text{ waiting time.}
```

One unit of time is about $N$ generations, where $N$ is the (large) population size in the Wright–Fisher model.

## Main properties

- **Mean age of the common ancestor:** $2 (1 - 1/n)$. Even for huge $n$ it is below 2.
- **Half of it is the last merger.** The final two lineages take time 1 on average; all the others together also less than 1.
- **Adding people hardly helps.** With $n$ people, the sample contains the ancestor of the whole population with probability $(n-1)/(n+1)$, already 90% for $n = 19$.
- **Link to the [Chinese restaurant](../../5-markov-chains-and-urns/5.4-chinese-restaurant).** Drop mutations on the tree at random. The groups of individuals with the same genes are distributed like the tables of the restaurant (Ewens' formula).

## How it is simulated

Draw the waiting times. At each one, pick two of the remaining lineages at random and merge them.

## What you see

![Kingman coalescent](figure.png)

- **Left:** one tree. Most mergers happen near the bottom, and the last ones take very long.
- **Middle:** the number of lineages left. The orange points show the mean time $2(1/k - 1/n)$ at which $k$ are left.
- **Right:** the age of the common ancestor.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of individuals today |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `n <- 40`. Twice as many people, but the age of the ancestor hardly changes.

---
[← 2.3 Birth–death process](../2.3-birth-death) · [All chapters](../../README.md) · Next: [2.5 Luria–Delbrück process →](../2.5-luria-delbruck)
