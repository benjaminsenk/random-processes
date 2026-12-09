# 5.3 Pólya urn

*Discrete time · values between 0 and 1 · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Two new shops open next to each other. Each customer picks one, more likely the one that already has more customers. Which one will dominate? It is pure luck, decided early on.

## Definition

An urn contains red and blue balls. Draw one at random, look at its colour, and put it back together with $c$ more balls of the same colour. Repeat. (In the code $c$ is `add`.)

## Main properties

- **Each urn settles down.** The share of red balls converges, but to a *random* limit, which has the

```math
\mathrm{Beta}\left(\frac{\text{red}}{c},\ \frac{\text{blue}}{c}\right)
```

distribution. With one ball of each colour and $c = 1$, the limit is uniform: every final share is equally likely.

- **No draw is special.** Each single draw is red with the same probability red / (red + blue), as if the urn never changed. But the draws are not independent.
- **Hidden coin.** The draws behave exactly as if someone first picked a random $p$ from that Beta distribution and then tossed a coin with probability $p$ of red again and again (de Finetti's theorem). Compare the [random Poisson process](../../1-poisson-family/1.2-random-poisson), where a random rate is drawn once.

## How it is simulated

Draw by draw, as in the definition.

## What you see

![Pólya urn](figure.png)

- **Left:** the share of red balls in several urns. Each settles at its own level.
- **Middle:** the share at the end, over many urns.
- **Right:** the probability that draw $k$ is red is the same for every $k$.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `red` | red balls at the start |
| `blue` | blue balls at the start |
| `add` | balls added after each draw |
| `n` | number of draws |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `add <- 20`. Every draw now matters a lot. Almost every urn is soon dominated by one colour.

---
[← 5.2 Ehrenfest urn](../5.2-ehrenfest-urn) · [All chapters](../../README.md) · Next: [5.4 Chinese restaurant process →](../5.4-chinese-restaurant)
