# 4.5 Sinai's walk

*Discrete time · integer values · ★★★ · [run.R](run.R) · [simulate.R](simulate.R)*

What if the *world* is random, and not only the steps? At every place there is a small random push to the left or to the right, drawn once and then fixed forever.

## Definition

First draw the environment: for each site $x$ a probability $p_x$ of stepping right, independent and as likely to favour left as right. Then walk: from $x$, go right with probability $p_x$, otherwise left.

In the code $\log(p_x/(1 - p_x))$ is normal with mean 0 and standard deviation `strength`.

## Main properties

- **The landscape.** The pushes add up to a potential

```math
V(x) = \sum_{i \le x} \log\frac{1 - p_i}{p_i} ,
```

which is a random walk in *space*. The walker rolls downhill and gets trapped in valleys. To climb out of a valley of depth $h$ it needs a time of order $e^h$.

- **Extremely slow.** In time $n$ it can only climb heights of about $\log n$, and a random landscape reaches this height at a distance of about $(\log n)^2$. So Sinai (1982) found that the typical distance is $(\log n)^2$ instead of $\sqrt n$.
- **Predictable.** Two walkers in the same landscape end up in the same valley, close to each other.
- **Exact formula.** The probability of reaching site $b$ before site $a$ is a ratio of sums of $e^{V}$; see `sinai_reach_right`.

## How it is simulated

Draw the environment, then walk in it. The slowdown takes very long to show fully: the valleys must be deep.

## What you see

![Sinai's walk](figure.png)

- **Left:** one landscape, and the share of time that the walks spend at each place.
- **Middle:** several walks in this landscape, compared with simple random walks.
- **Right:** the average distance over many landscapes, falling behind the simple random walk.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `strength` | roughness of the landscape; 0 = simple random walk |
| `n` | number of steps |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `strength <- 2`. A rugged landscape. The walks are trapped almost at once.

---
[← 4.4 Elephant random walk](../4.4-elephant-walk) · [All chapters](../../README.md) · Next: [4.6 Undo walk →](../4.6-undo-walk)
