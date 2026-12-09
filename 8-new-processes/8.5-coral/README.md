# 8.5 Coral process

*2D · sets of points · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

Points rain down on a square. Each one is attracted by the point that is nearest to where it lands, and jumps most of the way towards it. That is all. Why does it grow branches?

## Definition

The first point is uniform in the unit square (with opposite sides glued together). Each later point

1. lands at a uniformly random place,
2. finds the nearest earlier point,
3. jumps the share $\alpha$ (`pull`) of the way towards it, and stays there forever.

## Main properties

- **Without pull** ($\alpha = 0$) the points are independent and uniform, and newcomer $n$ lands at an average distance of about

```math
\frac{1}{2\sqrt n}
```

from the nearest one.

- **Why branches?** Most of the empty space lies beyond the tips. So newcomers are more likely to land near a tip than near any other point, and the tips grow. The same effect shapes lightning and real corals.
- **Conjecture.** For every $\alpha \lt 1$, the average distance found by newcomer $n$ still shrinks like $1/\sqrt n$.

*An argument, not a proof.* For strong pull the points form thin lines of total length $\ell$. The typical distance from a random place to the lines is $D \approx c/\ell$. Each newcomer adds a piece of length $(1 - \alpha)D$. So $\ell$ grows at rate $(1-\alpha) c/\ell$ per point, which gives

```math
\ell \approx \sqrt{2c\,(1 - \alpha)\,n} \qquad\text{and}\qquad D \approx \sqrt{\frac{c}{2(1 - \alpha)\,n}} .
```

In simulations with $\alpha$ from 0.5 to 0.98 the distance was between 0.41 and 0.44 divided by $\sqrt{(1-\alpha)n}$. The power of $n$ fits very well. The number in front changes a little with $\alpha$, so the simple formula is not the whole truth.

- **Open questions.** Prove the conjecture. How many tips are there after $n$ points? Is there a limiting shape as $\alpha \to 1$?

## How new is it?

I made this one up as "stardust", expecting round clusters. It grew corals instead. I did not find this exact rule, but it has a famous cousin: the *rapidly-exploring random tree* (RRT), an algorithm used in robotics since 1998. There, too, a random target is chosen and the tree grows from its nearest point towards it, but by a step of *fixed* length. Here the gap to the target shrinks by a fixed *share*. Nothing below is proved except the case without pull.

## How it is simulated

As in the definition. Every newcomer compares itself with all earlier points.

## What you see

![Coral process](figure.png)

- **Left:** the points, early ones light and late ones dark.
- **Middle:** the same points, each joined to the one it jumped towards.
- **Right:** the average distance found by newcomers, on logarithmic scales. The slope is that of the case without pull (grey). The dashed line is the rule of thumb $0.42/\sqrt{(1-\alpha)n}$.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `pull` | share of the way that a newcomer jumps, 0 to 1 |
| `n` | number of points |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `pull <- 0.6`. A weak pull gives small clusters instead of branches.

---
[← 8.4 Evolving Galton–Watson process](../8.4-evolving-galton-watson) · [All chapters](../../README.md) · Next: [9.1 Procrastinator →](../../9-bizarre-processes/9.1-procrastinator)
