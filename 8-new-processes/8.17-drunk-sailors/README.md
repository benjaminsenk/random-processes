# 8.17 Drunk sailors

*Continuous time · a ship full of people · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Drunk sailors stagger about on the deck of a ship. When more of them are on the left, the ship leans to the left, and all of them slide to the left, and the ship leans more.

## Definition

There are $n$ sailors, sailor $i$ at the place $x_i$, with 0 in the middle. The tilt $M$ of the ship is the average of all places. Each sailor

- staggers, like a [Brownian motion](../../6-brownian-family/6.1-brownian-motion) with standard deviation $\sigma$;
- is pulled back to the middle, with strength 1 (this much they still know);
- slides downhill, with strength $h \cdot M$. The number $h$ says how **top-heavy** the ship is.

```math
dx_i = (-x_i + hM)\,dt + \sigma\,dB_i
```

The ship **capsizes** when the tilt reaches $\pm 1$.

## Main properties

**Theorem (does a larger crew help?).** The mean time until the ship capsizes grows with the crew

| top-heaviness | like | |
|---|---|---|
| $h \lt 1$ | $e^{cn}$, times a power of $n$ | more sailors make the ship extremely safe |
| $h = 1$ | $n/\sigma^2$, exactly | twice the crew, twice the time |
| $h \gt 1$ | $\dfrac{\log n}{2(h-1)}$ | more sailors hardly help at all |

with $c = (1-h)/\sigma^2$.

*Proof.* Take the average over all sailors. The noises average to a Brownian motion with standard deviation $\sigma/\sqrt n$, so

```math
dM = (h-1)M\,dt + \frac{\sigma}{\sqrt n}\,dB .
```

The tilt alone is a diffusion, and $n$ only makes its noise smaller. For $h \lt 1$ it is an [Ornstein–Uhlenbeck process](../../6-brownian-family/6.4-ornstein-uhlenbeck), which has to climb a hill, and the time for that is exponential in $n$. For $h = 1$ it is a Brownian motion, which needs the time $1/(\sigma^2/n)$ on average to reach $\pm1$. For $h \gt 1$ any tilt grows by itself like $e^{(h-1)t}$. It starts at about $1/\sqrt n$ and has to reach 1. ∎

So there is no such thing as "a large crew is safer". It depends on one number, and **at** $h = 1$ **the answer changes completely**. And on an unstable ship, nobody can know which way it will fall: both sides are equally likely, however large the crew.

## How new is it?

The mathematics is textbook: people who all feel the average of the others are called a *mean-field model*. How ships capsize in random *waves* is a field of its own. We did not find the drunk crew.

## How it is simulated

In the pictures, every sailor. For the times, the tilt alone, which is exact by the proof.

## What you see

![Drunk sailors](figure.png)

- **Left:** one ship, with all its sailors (blue) and its tilt (orange).
- **Middle:** ten sailors on different ships.
- **Right:** the three regimes. The lines are exact, the squares simulated.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of sailors |
| `heavy` | how top-heavy the ship is; above 1 it is unstable |
| `stagger` | how much the sailors stagger |
| `n_sim` | number of ships |
| `seed` | change for a different random realisation |

**Try:** `heavy <- 0.8`, then `heavy <- 2`.

---
[← 8.16 Spider](../8.16-spider) · [All chapters](../../README.md) · Next: [9.1 Procrastinator →](../../9-bizarre-processes/9.1-procrastinator)
