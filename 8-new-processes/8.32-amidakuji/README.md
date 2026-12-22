# 8.32 Amidakuji

*Discrete time · a lottery with lines and rungs · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

In Japan, when something must be shared out by chance, people draw an *amidakuji*. Each person gets a vertical line, and somebody draws rungs between neighbouring lines. Then everybody goes down their line, and at each rung they must cross to the other side. At the bottom are the prizes.

## Definition

There are $n$ lines and $k$ rungs. Each rung is put at a random height between two random neighbouring lines, all $n-1$ gaps being equally likely.

## Main properties

**Theorem 1 (it always works).** Two people never end at the same prize, whatever the rungs are.

*Proof.* A rung only makes two neighbours change places. ∎

This is why it is so popular. But is it fair?

**Theorem 2 (how unfair).** Whoever starts at line $i$ ends at line $j$ with probability

```math
\frac1n + \frac2n \sum_{m=1}^{n-1} \left(1 - \frac{2}{n-1}\left(1 - \cos\frac{\pi m}{n}\right)\right)^{k} \cos\frac{\pi m (i - \frac12)}{n} \,\cos\frac{\pi m (j - \frac12)}{n} .
```

*Proof.* Each person makes a lazy random walk on the $n$ lines, and stops for a moment when a wall is there. The waves $\cos(\pi m(i-\frac12)/n)$ are not changed by a step, except for a factor, which is the bracket. Write the start as a sum of these waves. ∎

People usually draw two or three rungs for each person. For 8 people and 24 rungs, the first one ends

- straight below with probability **30%**, instead of 12.5%;
- at the other end with probability **0.8%**.

So if you know where the best prize is, choose the line above it.

**How many rungs are enough?** The slowest wave has the factor $1 - \pi^2/n^3$, about. So you need rather more than $n^3/\pi^2$ rungs. For 8 people about 150 are quite good. For 30 people, it would be thousands.

- **The trick of the Japanese:** they cover the rungs, or let everybody add some, *after* everyone has chosen a line. Then no line is better than another, and one rung more or less does not matter.

## How new is it?

Mathematicians like the amidakuji. They have studied which lotteries give which result, and how fast it mixes: rungs are *random adjacent transpositions*, a famous way to shuffle cards badly. The formula is a standard calculation.

## How it is simulated

Rung by rung, from the top to the bottom.

## What you see

![Amidakuji](figure.png)

- **Left:** a lottery, with the ways of the first and the last person.
- **Middle:** the first person mostly ends near the first line.
- **Right:** exact probabilities. The dotted line marks the lottery on the left.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of people |
| `rungs` | number of rungs |
| `n_sim` | number of lotteries |
| `seed` | change for a different random realisation |

**Try:** `rungs <- 200` (fair at last), or `n <- 20`.

---
[← 8.31 Songkran](../8.31-songkran) · [All chapters](../../README.md) · Next: [8.33 Red envelopes →](../8.33-red-envelopes)
