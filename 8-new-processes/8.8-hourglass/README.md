# 8.8 Hourglass

*Continuous time · values between 0 and 1 · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Children play with an hourglass and turn it over at random moments. You come into the room. How much sand is on top?

## Definition

The sand runs at a constant speed: all of it needs the time $T$. The hourglass is turned at the points of a [Poisson process](../../1-poisson-family/1.1-poisson) with rate $r$. $X_t$ is the share of the sand on top:

- it falls with slope $-1/T$ until it is 0, and then stays there;
- at each turn, it jumps from $X$ to $1 - X$.

## Main properties

**Theorem.** In the long run,

```math
P(\text{top empty}) = \frac{1}{1 + rT},
```

and if the top is not empty, $X$ is **exactly uniform** between 0 and 1.

*Proof.* Suppose that $X$ is 0 with probability $m$, and otherwise has the constant density $f = 1 - m$. Does this stay so?

- *Between 0 and 1:* the sand moves the whole density down at the same speed, which changes nothing inside, because it is flat. A turn exchanges $x$ and $1 - x$, which changes nothing either.
- *At 0:* the running sand brings probability $f/T$ per unit of time, the turns take away $rm$.
- *At 1:* the running sand takes away $f/T$, and turns of an empty top bring $rm$.

So everything is in balance if $f/T = rm$. With $f = 1 - m$ this gives $m = 1/(1 + rT)$. And the long-run law is unique, since the process starts afresh whenever the top is empty. ∎

- **Mean:** $E(X) = \dfrac{rT}{2(1 + rT)}$, always less than one half.
- **One turn per running time** ($rT = 1$): the top is empty half of the time.
- **Very nervous children** ($r \to \infty$): the level hardly moves between the turns, and yet it wanders over all levels, uniformly.

## How new is it?

We did not find it in the literature. It belongs to the well-known class of piecewise deterministic Markov processes, like the [telegraph process](../../3-bridges/3.3-telegraph), and the proof is short. The surprise is that the answer is so simple.

## How it is simulated

Exactly, from one turn to the next.

## What you see

![Hourglass](figure.png)

- **Left:** the sand on top. Each triangle is a turn.
- **Middle:** in the long run, the dark bar is the probability that the top is empty. The rest is flat.
- **Right:** how often the top is empty.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `rate` | turns per unit of time |
| `full` | time that all the sand needs to run through |
| `t_max` | time horizon of the left panel |
| `n_sim` | number of simulations |
| `seed` | change for a different random realisation |

**Try:** `rate <- 10`. Does the middle panel still look flat?

---
[← 8.7 Bloodhound](../8.7-bloodhound) · [All chapters](../../README.md) · Next: [8.9 Moth →](../8.9-moth)
