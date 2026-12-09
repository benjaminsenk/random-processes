# 2.5 Luria–Delbrück process

*Continuous time · values 0, 1, 2, … · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Bacteria grow in many separate tubes, and then a virus is added that kills all except resistant mutants. Did the virus *cause* the resistance, or was it there before by chance? In 1943 Luria and Delbrück answered this by simply counting survivors. It was part of the work for their Nobel Prize.

## Definition

- A population grows exponentially (at rate 1) for a long time, from very few to very many.
- Every individual has the same tiny chance of mutating, so the number of mutations is Poisson with mean $m$. Most happen near the end, when there are many individuals.
- Each mutation founds a clone that grows as a [Yule process](../2.2-yule). We count all mutants at the end.

## Main properties

- **Jackpots.** One early mutation has a huge number of descendants. So most tubes have few mutants and some have hundreds. If the virus had caused the mutations, the counts would be Poisson, all rather similar. Luria and Delbrück saw jackpots.
- **No mutants at all:** $P(X = 0) = e^{-m}$. This is how the mutation rate is estimated in the laboratory.
- **Distribution.** With $p_n = P(X = n)$,

```math
p_0 = e^{-m}, \qquad p_n = \frac mn \sum_{k=0}^{n-1} \frac{p_k}{n - k + 1} .
```

- **Heavy tail:** $P(X \gt n) \approx m/n$, so the mean is infinite (for a population that grew forever).
- **Size of one clone:** $P(\text{size} = k) = 1/(k(k+1))$. A clone is a Yule process stopped at an exponential random time. Compare [8.2](../../8-new-processes/8.2-yule-random-rate), where the *rate* is random instead.

## How it is simulated

Looking back from the end, the age of a mutation is an Exp(1) number: the population was $e^{-t}$ times smaller a time $t$ ago. A clone of age $t$ has a geometric size, as in the [Yule process](../2.2-yule).

## What you see

![Luria–Delbrück process](figure.png)

- **Left:** one experiment. Most cultures are near the median, and a few hit the jackpot.
- **Middle:** the number of mutants, against the theory. Grey: what we would see if resistance were not inherited (a Poisson distribution with the same median).
- **Right:** the history of some cultures. The dots mark first mutations; the early ones win.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `m` | mean number of mutations in a culture |
| `n_cultures` | cultures in the left panel |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `m <- 0.3`. Most cultures have no mutants at all, and yet there are still jackpots.

---
[← 2.4 Kingman coalescent](../2.4-kingman-coalescent) · [All chapters](../../README.md) · Next: [3.1 Pascal process →](../../3-bridges/3.1-pascal)
