# 8.16 Spider

*Discrete time · a web in the plane · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

A spider hangs a frame of threads. Then it picks two random places on its web, and joins them with a new thread. And again, and again.

## Definition

Start with the sides of a regular polygon. In each step, choose **two places at random on all the threads so far**, uniformly by length, and join them by a straight thread. The new thread is now part of the web.

## Main properties

- **It never leaves the frame:** a thread between two places of a convex shape stays inside.
- **It thickens in the middle.** Each end of a new thread lies on an old one, and the thread itself lies *between* its ends. If two independent places have variance $V$ (measured from the centre), then a random place on the thread that joins them has only $\frac23V$, as long as we choose the thread without regard to its length. So the web pulls itself together, but more and more slowly, because all the old threads stay where they are.
- **New threads get shorter,** and so the total length of the web grows more slowly than the number of threads. In our simulations it grows roughly like $n^{0.9}$.

**A rough guess.** Suppose that long and short threads behave alike. Let $L$ be the total length, and $\ell$ the mean length of a new thread. Adding $\ell$ moves the variance towards $\frac23V$, so $dV/dL = -\frac13 V/L$, and $V$ falls like $L^{-1/3}$. New threads have length $\ell \sim \sqrt V \sim L^{-1/6}$, and $dL/dn = \ell$ gives

```math
L \sim n^{6/7} \approx n^{0.857} .
```

The simulation says a little more than that. The long threads count more, and they reach farther out.

**Open questions.** What is the exact power? Does the web have a limiting shape, and does it remember whether the frame was a triangle or a circle?

## How new is it?

We did not find it in the literature. Networks in which new edges join random *corners* are well studied; here they join random *places*, so that the geometry matters.

## How it is simulated

To pick a random place, think of all the threads laid end to end.

## What you see

![Spider](figure.png)

- **Left:** a web.
- **Middle:** the total length, and the fitted power.
- **Right:** the mean length of new threads.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of threads in the picture |
| `corners` | corners of the frame |
| `n_sim` | number of webs behind the other panels |
| `seed` | change for a different random realisation |

**Try:** `corners <- 3` or `corners <- 12`, and `n <- 1500`.

---
[← 8.15 Love chase](../8.15-love-chase) · [All chapters](../../README.md) · Next: [8.17 Drunk sailors →](../8.17-drunk-sailors)
