# 8.11 Sunflower

*Discrete time · points in the plane · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

A sunflower adds its seeds one by one, always turned by the golden angle. Suppose each new seed takes the colour of a neighbour. Does one colour win?

## Definition

- Seed number $i$ sits at distance $\sqrt i$ from the centre, at the angle $i \times 137.5078°$, the **golden angle**. This is the usual model of a sunflower.
- The first seeds, the *founders*, all have different colours.
- Each later seed looks at its nearest older seeds (3 of them, say), picks one at random, and **copies its colour**.

## Main properties

**What we see:** the number of colours on the rim falls at first, but then it hardly changes any more. Several colours seem to survive forever, and they own sectors of the flower, with ragged borders.

**On a cactus, one colour wins.** If the plant does not grow in width, and every row has the same number of seeds, then the colours on the rim can only become fewer. Nothing stops this until one is left.

**Why the sunflower is different** (an argument, not a proof). A border between two colours wanders at random, about one seed to the left or right per row. After $k$ rows it has moved by about $\sqrt k$ seeds. But the rim has grown by about $k$ seeds in the same time, which is much more. Seen from the centre, a border at distance $R$ turns by an angle of about $1/R$ per row, and

```math
\sum_R \frac{1}{R^2} \lt \infty ,
```

so the total turning is finite: the borders settle down, and colours that are still there stay.

**With one parent** there is no choice, and no randomness at all except for the founders. The colours run along the famous spirals of the sunflower.

## How new is it?

The ingredients are known: the sunflower lattice, and the *voter model*, in which everybody copies a neighbour. That growth protects diversity is also known, from bacteria that spread on a dish (*radial range expansions*). We did not find the two put together on a sunflower.

## How it is simulated

One seed at a time. Only the last few rows can be near, so only these are searched.

## What you see

![Sunflower](figure.png)

- **Left:** every seed copies one of its 3 nearest older seeds.
- **Middle:** every seed copies the nearest older one. Spiral arms.
- **Right:** the number of colours on the rim, for the sunflower and for a cactus.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of seeds |
| `founders` | seeds at the start, each with its own colour |
| `parents` | a seed copies one of this many nearest older seeds |
| `mutation` | probability of a brand-new colour |
| `angle` | angle between one seed and the next, in degrees |
| `n_sim` | number of repetitions behind the right panel |
| `seed` | change for a different random realisation |

**Try:** `angle <- 137.4` or `angle <- 135` (a different flower), `mutation <- 0.01` (new colours).

---
[← 8.10 Origami](../8.10-origami) · [All chapters](../../README.md) · Next: [9.1 Procrastinator →](../../9-bizarre-processes/9.1-procrastinator)
