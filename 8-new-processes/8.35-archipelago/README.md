# 8.35 Archipelago

*A random landscape · a sea that rises · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

Indonesia has more than 17,000 islands. In the last ice age, the sea was much lower, and many of them were one large land. If the sea rises, a country breaks into islands, and then the islands drown. At which level are there the most?

## Definition

We make a random landscape: a smooth *Gaussian field*, which is a sum of very many random waves. Its height has mean 0 and standard deviation 1. The sea has the level $u$. Everything higher than $u$ is land.

- An **island** is a connected piece of land.
- A **lake** is a piece of water that is cut off from the sea.

## Main properties

There is no known formula for the number of islands. But there is one for the **islands minus the lakes**, and it is beautiful.

**Theorem (Adler, 1976 and later).** On an area $A$, on average,

```math
\text{islands} - \text{lakes} = \frac{A\,\lambda}{(2\pi)^{3/2}}\; u\, e^{-u^2/2} ,
```

where $\lambda$ is the mean square of the slope in one direction.

*Idea of the proof.* Let the sea fall slowly, from the highest mountain on. At each **peak** a new island is born: +1. At each **pass**, either two islands join (one island less), or a piece of water is cut off (one lake more): −1 in both cases. At each **pit**, a lake disappears: +1. So islands minus lakes is the number of peaks and pits above $u$, minus the number of passes above $u$. This needs only the field and its derivatives at *one* point, and there everything is normal and can be calculated. ∎

What it says:

- **At the mean level** $u = 0$, there are exactly as many islands as lakes, on average. This is clear by symmetry: turn the world upside down.
- **The most** islands, compared with lakes, are there at exactly **one standard deviation** above the mean, whatever the landscape looks like, rough or smooth. Then 84% of the area is sea.
- **The most lakes** are there at one standard deviation *below* the mean.

High up, there are hardly any lakes, so the formula nearly counts the islands themselves.

## How new is it?

Not at all: this is a famous theorem. It is used to find active regions in pictures of the brain, and to study the light of the Big Bang. We only turned it into a map, and checked it by counting. Real landscapes are not Gaussian, and real islands also come from volcanoes, of which Indonesia has many.

## How it is simulated

The waves are added with a fast Fourier transform. The map is a torus: left and right, top and bottom are glued together, so there is no border. (A piece of land that goes around the whole map needs a small correction.)

## What you see

![Archipelago](figure.png)

- **Left:** a map. Green land, blue sea.
- **Middle:** pieces of land and of water. Here we have no formula.
- **Right:** the difference, and the theorem. The dashed lines are one standard deviation above and below.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `level` | sea level; the land has mean 0 and standard deviation 1 |
| `rough` | how fine the hills are |
| `n_sim` | number of landscapes |
| `seed` | change for a different random realisation |

**Try:** `level <- 0`, `level <- 2`, and `rough <- 12`.

---
[← 8.34 Ikat](../8.34-ikat) · [All chapters](../../README.md) · Next: [8.36 Kolam →](../8.36-kolam)
