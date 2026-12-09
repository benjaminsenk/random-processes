# 9.7 Drunk ant

*Discrete time · an ant on a grid · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Langton's ant follows two simple rules, with no randomness at all. For about 10,000 steps it makes a mess. Then, out of nowhere, it starts to build a perfectly regular highway, and never stops. Nobody has proved why. What happens if it drinks?

## Definition

An ant stands on an endless floor of white cells. In each step,

1. on a white cell it turns right, on a black cell it turns left,
2. it repaints the cell (white becomes black, black becomes white),
3. it goes one cell forward.

A drunk ant, with probability $\varepsilon$ (`mistakes`) in each step, turns the wrong way in rule 1.

## Main properties

- **Sober** ($\varepsilon = 0$): after 9977 steps the highway begins. From then on, everything repeats every 104 steps, two cells farther along the diagonal.
- **Very drunk** ($\varepsilon = 1/2$): the colours no longer matter, and the path is a [random walk](../../4-random-walks/4.3-random-walk-2d-3d) that turns left or right in every step. Its mean square distance after $n$ steps is exactly $n$.
- **Slightly drunk:** a mistake on the highway can destroy it, and the ant falls back into chaos, until it finds another highway.
- **An observation.** A little alcohol seems to help! In our simulations with $\varepsilon = 0.001$, half of the ants found a highway (kept for at least four periods) within about 6000 steps, long before the sober one. With $\varepsilon = 0.01$ almost none did. A likely explanation is that the sober ant, starting from a perfectly white floor, is just rather unlucky. We have not proved anything.

## How new is it?

The sober ant is famous (Langton, 1986), and many variants of it have been studied. I found none with exactly this kind of mistake, but it is such an obvious idea that somebody must have tried it.

## How it is simulated

As in the definition.

## What you see

![Drunk ant](figure.png)

- **Left:** the sober ant. The cross is the start, and the orange point is the ant.
- **Middle:** a drunk ant.
- **Right:** the distance from the start.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `mistakes` | probability of turning the wrong way |
| `n` | number of steps |
| `n_paths`, `seed` | paths drawn, random seed |

**Try:** `mistakes <- 0.005`. Drunk enough to lose every highway soon after finding it.

---
[← 9.6 Daydream](../9.6-daydream) · [All chapters](../../README.md)
