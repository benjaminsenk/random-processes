# 8.7 Bloodhound

*Discrete time · values in the plane · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

A fox wanders about at random and falls asleep. Later, a hound follows its scent. But the trail crosses itself, and at every crossing the hound must choose.

## Definition

- The **fox** makes a [random walk in the plane](../../4-random-walks/4.3-random-walk-2d-3d) until it first leaves a disc around the start. There it sleeps.
- The **hound** starts where the fox started. At each place it leaves the way the fox once left. If the fox left that place several times, the hound takes
  - the **freshest** trail, with probability $\nu$ (its *nose*);
  - otherwise **any** of the trails, all equally likely.
- It stops when it finds the fox.

## Main properties

**Theorem 1 (no nose).** Let $\nu = 0$, and let the fox sleep at a place it has never visited before. Then, whatever the fox's path looked like, if the fox took $n$ steps,

```math
E(\text{steps of the hound}) = n .
```

Even more: for every place, the hound's **expected number of visits equals the fox's number of visits**.

*Proof.* Draw an arrow for each step of the fox, and one more arrow, number $n + 1$, from its bed back to the start. Now every place has as many arrows going out as coming in. The hound follows a random arrow out of each place, so this is a Markov chain, and the number of visits of the fox to each place is stationary for it: a place with $v$ visits sends weight 1 along each of its $v$ outgoing arrows, and gets weight 1 from each of its $v$ incoming ones. The total weight is $n + 1$, and the bed has weight 1. So between two visits to the bed, the chain makes $n + 1$ steps on average, and visits each place as often as its weight says. One of those steps is the arrow from the bed back to the start; the rest is the hunt. ∎

The proof never uses that the fox moves at random, or in the plane. The theorem holds for **any path on any map**.

If the fox sleeps at a place where it has been before, the hound needs *less* than $n$ steps on average.

**Theorem 2 (perfect nose).** If $\nu = 1$, the hound walks exactly along the *loop erasure* of the fox's path: the path with all its loops removed.

*Proof.* At each place, the hound leaves as the fox left it for the last time. So it never sees the places of the loops that the fox closed before that. This is one of the usual definitions of the loop erasure. ∎

For a random fox this is the famous **loop-erased random walk**. In the plane, it needs about $R^{5/4}$ steps to get to distance $R$, where the fox needs about $R^2$. So a perfect nose saves a lot, and no nose at all costs nothing compared with the fox.

## How new is it?

We did not find this hunt in the literature. The tools are standard: Theorem 1 is the stationary distribution of a random walk on an Eulerian graph, and Theorem 2 connects it to loop-erased random walk. A chase like this one with $\nu$ between 0 and 1 may be worth a closer look: it connects the two.

## How it is simulated

The fox's path is kept as a list: for every place, the times at which the fox left it. The orange curve on the right solves the exact equations for the mean.

## What you see

![Bloodhound](figure.png)

- **Left:** the trail of the fox (grey), a hunt (blue), and the hunt with a perfect nose (orange). Ring: start, dot: fox.
- **Middle:** Theorem 1, place by place.
- **Right:** the mean length of the hunt for this fox. It starts at the number of steps of the fox, and falls to the length of the loop erasure.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `radius` | the fox walks until it leaves a disc of this radius |
| `nose` | 0: picks any trail, 1: always finds the freshest one |
| `n_sim` | number of hunts |
| `seed` | change for a different random realisation |

**Try:** `nose <- 0; radius <- 20`, and change `seed`. A single hunt can be much longer or shorter than the mean.

---
[← 8.6 Matryoshka walk](../8.6-matryoshka) · [All chapters](../../README.md) · Next: [8.8 Hourglass →](../8.8-hourglass)
