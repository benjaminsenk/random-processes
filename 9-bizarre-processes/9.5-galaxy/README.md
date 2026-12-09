# 9.5 Galaxy

*2D · sets of points · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

Take the [echo process](../../8-new-processes/8.3-echo), where what happens on day 3 happens again on day 6, 12, 24. Replace days by stars, and let every echo also turn a little.

## Definition

Original stars form a [spatial Poisson process](../../7-spatial/7.1-spatial-poisson). Each star at distance $d$ from the centre and angle $a$ has an echo at distance $rd$ and angle $a + \theta$, with probability $p$. The echo may have an echo, and so on. In the code $r$ is `ratio` and $\theta$ is `twist`.

## Main properties

- **Spiral arms.** One star and all its echoes lie on a *logarithmic spiral*, the curve of snail shells and of real galaxies.
- **It is an echo process in disguise.** Let the originals be everywhere in the plane. A disc of radius $d$ has an area proportional to $d^2$. So the *squared* distances of the originals form an ordinary Poisson process on the line, and an echo multiplies them by $r^2$. Hence the squared distances of all stars are exactly the [echo process](../../8-new-processes/8.3-echo) with ratio $r^2$.
- **Theorem (hidden galaxy).** In every ring between radius $b$ and at most $rb$, the stars form exactly a spatial Poisson process. An astronomer with a narrow telescope sees no structure at all.

*Proof.* As for the echo process: the $k$-th echoes in the ring come from originals in the same ring, shrunk by $r^k$ and turned back by $k\theta$. For different $k$ these rings do not overlap, so the contributions are independent spatial Poisson processes, and together they are one too. ∎

- **The same for other shapes:** it is true for every region that overlaps none of its own echoes.

## How new is it?

This is our [echo process](../../8-new-processes/8.3-echo), moved to the plane, so it is as new as that one. Astronomers have serious models of how random star formation makes spiral galaxies; they work quite differently.

## How it is simulated

Draw the originals, then the echoes of each. In the left panel, all originals are near the centre, and the stars are shaken a little for beauty.

## What you see

![Galaxy](figure.png)

- **Left:** originals only in the centre: a spiral galaxy.
- **Middle:** originals everywhere.
- **Right:** variance divided by mean of the number of stars in a ring, with originals everywhere. Narrow rings (left of the dashed line) give 1, as for a Poisson process.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `originals` | mean number of original stars |
| `p` | probability that a star has an echo |
| `ratio` | each echo is this many times farther from the centre |
| `twist` | angle by which each echo is turned (in radians) |
| `core` | radius of the centre that holds the originals (left panel) |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `twist <- 0; p <- 1`. No twist: the spirals become rays, like fireworks.

---
[← 9.4 Snake](../9.4-snake) · [All chapters](../../README.md) · Next: [9.6 Daydream →](../9.6-daydream)
