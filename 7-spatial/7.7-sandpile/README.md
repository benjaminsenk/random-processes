# 7.7 Abelian sandpile

*2D, over time · grids of 0, 1, 2, 3 · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

Drop grains of sand one by one. Mostly nothing happens, but sometimes a single grain starts an avalanche, which may be tiny or sweep across the whole pile. The model of Bak, Tang and Wiesenfeld (1987) became famous as an explanation for earthquakes, forest fires and other disasters of all sizes.

## Definition

Every site of an $L \times L$ grid holds some grains. Drop a grain on a random site. Any site with 4 or more grains **topples**: it gives one grain to each of its 4 neighbours (grains that cross the edge are lost). This may make neighbours topple too, and so on, until all sites have at most 3. The **size** of the avalanche is the number of topplings.

## Main properties

- **The order does not matter.** Whatever unstable site topples first, the result is the same (this is why it is called *abelian*). The same holds for the order of the grains.
- **Self-organised criticality.** [Percolation](../7.3-percolation) and the [Ising model](../7.4-ising) are critical only if someone tunes them to the right value. The sandpile drives itself to a critical state, with avalanches of all sizes.
- **Mean size of an avalanche** (Dhar, 1990). In the long run, every site receives as many grains as it gives. This leads to an exact result: the mean is one quarter of the mean time that a [2D random walk](../../4-random-walks/4.3-random-walk-2d-3d) from a random site needs to leave the grid.
- **All grains on one spot.** There is randomness only in the other panels: this picture is always the same. Its fractal patterns are still not fully understood.

## How it is simulated

All unstable sites topple at the same time, again and again, until none is left. That is allowed because the order does not matter.

## What you see

![Abelian sandpile](figure.png)

- **Left:** all grains dropped on one spot.
- **Middle:** a pile after many random grains.
- **Right:** avalanche sizes on logarithmic scales. Over a wide range they lie on a straight line, a power law, up to a limit set by the grid.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `grains` | grains dropped on one spot (left panel) |
| `L` | the other panels use an L x L grid |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `grains <- 40000`. A larger and more detailed pattern (takes a little longer).

---
[← 7.6 Parking process](../7.6-parking) · [All chapters](../../README.md) · Next: [8.1 Habit process →](../../8-new-processes/8.1-habit)
