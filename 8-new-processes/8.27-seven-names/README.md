# 8.27 River of seven names

*Discrete time · rivers on a map · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

The Ljubljanica is called the river of seven names. It flows through the karst: again and again it sinks into the ground, and comes up somewhere else. People did not know that it was the same river, and gave it a new name each time: Trbuhovica, Obrh, Stržen, Rak, Pivka, Unica, Ljubljanica.

## Definition

There are springs at the top of the map, one at every second place. Each river flows down, and in each step it turns left or right by a coin toss. When two rivers meet, they **join**.

But this is karst. In each step, a river on the surface **sinks** with probability $s$. A river below the ground **comes up** again with probability $r$, and gets a new name. If two rivers cross and one of them is below the ground, they do not notice each other.

## Main properties

**Theorem 1 (the seventh name).** Follow the water of one spring. After $m$ steps it has had on average

```math
1 + \frac{rs}{r+s}\left(m - \frac{1 - (1-r-s)^m}{r+s}\right)
```

names. So the seventh name comes after about $6(1/r + 1/s)$ steps.

*Proof.* Joining does not matter: the water flows on by the same rules. It is below the ground at time $t$ with probability $\frac{s}{r+s}\left(1 - (1-r-s)^t\right)$, a [Markov chain](../../5-markov-chains-and-urns/5.1-markov-chain) with two states. Multiply by $r$, the probability to come up, and add up over all $t \lt m$. ∎

**Theorem 2 (they all meet).** Two rivers always join in the end, with probability 1, however much they hide.

*Proof.* The distance of two rivers is a random walk on a line, so it comes back to 0 infinitely often. Each time, both are on the surface with a probability that does not go to 0. So they cannot miss each other for ever. ∎

**What we see: hiding is useless.** Without karst, after $m$ steps there are about $1/\sqrt{\pi m}$ rivers left for each place on the map. With karst there are many more at first. But far away from the springs, the number comes back to the **same** curve, slowly. The reason: when only few rivers are left, they are far apart, and most of the time goes by until two of them come near each other. Then they cross so often that they cannot help meeting. This is an argument, and not a proof.

## How new is it?

Rivers as random walks that join were studied by Scheidegger in 1967, and there is a beautiful theory about them, the *Brownian web*. Physicists also know particles that do not always react when they meet. We did not find rivers that hide and have names.

## How it is simulated

Row by row. The map is a cylinder: a river that leaves on the left comes back on the right.

## What you see

![River of seven names](figure.png)

- **Left:** a map. Blue rivers get thicker when they join. Orange: below the ground.
- **Middle:** Theorem 1. The dashed line is seven names.
- **Right:** the number of rivers with and without karst.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `width` | width of the map; there are width / 2 springs |
| `rows` | way from the springs to the sea |
| `sink` | probability that a river sinks into the ground, per step |
| `rise` | probability that it comes up again |
| `n_sim` | more is slower and more precise |
| `seed` | change for a different random realisation |

**Try:** `sink <- 0.3; rise <- 0.05` (rivers that are nearly always below).

---
[← 8.26 Ljubljana dragon](../8.26-ljubljana-dragon) · [All chapters](../../README.md) · Next: [8.28 Shonen hero →](../8.28-shonen-hero)
