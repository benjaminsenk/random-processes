# 8.34 Ikat

*Discrete steps · a cloth · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

The silk of Margilan and Samarkand has a strange beauty: its patterns look as if you saw them in moving water. The reason is how it is made. The pattern is dyed on the **threads**, before there is a cloth. On the loom, each thread slips a little. In Uzbekistan the technique is called *abrband*, "binding clouds".

## Definition

A design has the colour $g(x, y)$ at thread $x$ and height $y$. On the loom, each thread lies a little higher or lower than the one before it, by an independent normal amount with standard deviation $\sigma$. So thread $x$ is moved by a [random walk](../../4-random-walks/4.1-simple-random-walk) $S_x$, and the cloth shows

```math
g(x,\; y + S_x) .
```

## Main properties

Neighbouring threads fit together nearly perfectly. Threads that are far apart have forgotten each other. What does this do to a pattern?

**Theorem (small things melt first).** Take a pattern of waves of the length $L$. If you put very many cloths with the same design on top of each other, their average is the same wave, but with the contrast

```math
e^{-2\pi^2\sigma^2 x / L^2}
```

at the distance $x$ from the first thread.

*Proof.* The mean of $\cos\left(\frac{2\pi}{L}(y + S_x)\right)$ is $\cos\left(\frac{2\pi}{L}y\right) \cdot E\cos\left(\frac{2\pi}{L}S_x\right)$, because $S_x$ is symmetric. $S_x$ is normal with variance $\sigma^2x$, and for a normal variable with variance $v$ we have $E\cos(aS) = e^{-a^2v/2}$. ∎

- **Twice as large lives four times as long.** The distance over which a pattern survives grows with the *square* of its size. This is why ikat has large, bold motifs, and no fine lines.
- **It is the heat equation.** Any design is a sum of waves. If each wave of length $L$ fades like this, then the average of all cloths is the design after it has spread like *heat* for the time $\sigma^2x/2$. So each single cloth is sharp and wild, and the average is soft like a cloud.
- **The same law** describes how two threads at the distance $x$ from each other agree, wherever they are in the cloth.

## How new is it?

The mathematics is the well-known connection between random walks and heat. We did not find anybody who used it for ikat. A master weaver would tell us that the threads do not slip independently: they are dyed in bundles, and the best masters know very well how to hold them.

## How it is simulated

Thread by thread.

## What you see

![Ikat](figure.png)

- **Left:** the design, as it is drawn.
- **Middle:** the cloth. The first thread is on the left.
- **Right:** the contrast of patterns of three sizes. The smallest one is gone after a few threads.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `size` | size of the pattern, in threads |
| `slip` | how much each thread slips (standard deviation) |
| `n_sim` | number of cloths behind the right panel |
| `seed` | change for a different random realisation |

**Try:** `slip <- 0.5` (a careful weaver), `slip <- 6`, and `size <- 20`.

---
[← 8.33 Red envelopes](../8.33-red-envelopes) · [All chapters](../../README.md) · Next: [8.35 Archipelago →](../8.35-archipelago)
