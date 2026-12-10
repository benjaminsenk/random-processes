# 8.15 Love chase

*Continuous time · points in the plane · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Everybody in a village is in love with somebody, usually not with somebody who loves them back. One morning they all start to run after their beloved. Where do they end?

## Definition

$n$ people stand at random places. Each loves **one other person**, chosen at random, and runs towards them, with a speed equal to the distance between them:

```math
\frac{dx_i}{dt} = x_{f(i)} - x_i, \qquad f(i) = \text{the beloved of } i .
```

## Main properties

Follow the arrows of love from any person: sooner or later you run in a **loop**, such as A loves B loves C loves A. Every person leads to exactly one loop, and so the village falls apart into groups, one for each loop.

**Theorem 1 (only the loops matter).** Everybody in a group ends at the same place: the **centre of the loop** at the start, the average of its members' places. Those who are not in a loop have no influence at all.

*Proof.* Within a loop, each person's place pulls exactly one other, so the sum of all speeds is 0 and the centre stays. The differences shrink: for a loop of length $k$, they are a sum of waves that decay at the rates $1 - \cos(2\pi j/k) \gt 0$. So the loop meets in its centre. Whoever loves one of them follows a point that comes to rest, and ends there too; and so on, along the arrows. ∎

**Theorem 2 (how many?).** The mean number of loops, so of meeting points, and the mean number of people in loops are

```math
\sum_{k=2}^{n} \frac1k\,\frac{n(n-1)\cdots(n-k+1)}{(n-1)^k}, \qquad \sum_{k=2}^{n} \frac{n(n-1)\cdots(n-k+1)}{(n-1)^k} .
```

*Proof.* A given chain of $k$ different people is a loop with probability $(n-1)^{-k}$. There are $n(n-1)\cdots(n-k+1)$ chains, and each loop can be read from $k$ starting points. ∎

In a village of 100, there are only about **2 meeting points**, and only about **12 people** decide where they are. The other 88 run for nothing. The number of people who matter grows like $\sqrt{\pi n/2}$.

**If hearts change** from time to time, the groups mix, and in the end everybody meets in one place.

## How new is it?

A classical mixture: *random mappings* (who loves whom), and *cyclic pursuit*, which has a long history and is used to steer robots. Engineers know that the branches have no influence on the cycle. Choosing the arrows at random may be new; the two theorems just put known facts together.

## How it is simulated

Small time steps. The loops are found by removing again and again everybody whom nobody loves.

## What you see

![Love chase](figure.png)

- **Left:** the chase. The orange people are in a loop, and their centre is the cross.
- **Middle:** the number of meeting points hardly grows.
- **Right:** how many people matter.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of people |
| `t_max` | duration of the chase |
| `n_sim` | number of simulations |
| `seed` | change for a different random realisation |

**Try:** `n <- 3` or `n <- 300`.

---
[← 8.14 Burning bridges](../8.14-burning-bridges) · [All chapters](../../README.md) · Next: [8.16 Spider →](../8.16-spider)
