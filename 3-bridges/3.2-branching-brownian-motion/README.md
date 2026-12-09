# 3.2 Branching Brownian motion

*Continuous time · sets of points on a line · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

Particles move at random, and every now and then one splits in two. It is a model of an invasion: how fast does the front advance?

## Definition

Start with one particle at 0.

- Each particle moves as a [Brownian motion](../../6-brownian-family/6.1-brownian-motion), independently of the others.
- Each particle splits in two at rate $\beta$, and both halves continue from the same place.

So the *number* of particles is a [Yule process](../../2-branching-family/2.2-yule), and each single particle follows a Brownian motion.

## Main properties

- **Average number above a level** $x$: the average number of particles times the chance for one of them,

```math
E\,\#\{\text{particles above } x\} = e^{\beta t}\,P(B_t > x) .
```

- **Speed of the front.** This average stays of order 1 around $x = \sqrt{2\beta} t$, so the highest particle moves at speed $\sqrt{2\beta}$.
- **But a little behind.** Bramson showed that the highest particle is typically around

```math
\sqrt{2\beta}\,t - \frac{3}{2\sqrt{2\beta}}\,\log t ,
```

up to a random shift that does not grow with time.

## How it is simulated

In small time steps `dt`. In a step, each particle is first replaced by a geometric number of copies, the exact law of a Yule process over a time `dt`. Then every copy moves by an independent $N(0, dt)$ amount. (The copies made within one step share their starting point; that is the only approximation.)

## What you see

![Branching Brownian motion](figure.png)

- **Left:** one run, with the front lines $\pm\sqrt{2\beta} t$.
- **Middle:** the highest particle in several runs. The formula with the logarithm gives the right slope; the fixed shift of each run remains.
- **Right:** the average number of particles above each level, against the formula.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `beta` | splitting rate of each particle |
| `t_max` | time horizon; keep `beta * t_max` below about 6, the number of particles grows like exp(beta * t) |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `beta <- 0.3`. Fewer splits: the front is slow, and single paths can be seen.

---
[← 3.1 Pascal process](../3.1-pascal) · [All chapters](../../README.md) · Next: [4.1 Simple random walk →](../../4-random-walks/4.1-simple-random-walk)
