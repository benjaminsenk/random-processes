# 8.18 Zeno's drunk tortoise

*Continuous time · a chase in the plane · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Zeno said that Achilles can never catch the tortoise: when he gets to where it was, it is somewhere else. Everybody knows that Zeno was wrong. But he was only wrong about **sober** tortoises.

## Definition

Achilles looks at the tortoise, and runs to that place in a straight line with speed $v$. There he stops, looks again, and runs to the new place. And so on: these are the *stages*. Meanwhile the tortoise is drunk. It makes a [Brownian motion](../../6-brownian-family/6.1-brownian-motion) in the plane, with standard deviation $\sigma$ in each direction per unit of time.

Let $D_n$ be the distance that he has to run in stage $n$.

## Main properties

If the tortoise walked straight on with the speed $w \lt v$, then $D_{n+1} = \frac wv D_n$. The distances shrink so fast that infinitely many stages take a finite time, and he has it. This is the usual answer to Zeno.

**Theorem 1 (Zeno was right).** Achilles never catches a drunk tortoise, however fast he is. The distance does not go to 0. It settles down to a random size,

```math
D_\infty = \frac{\sigma^2}{v}\; R_0\; R_1^{1/2}\; R_2^{1/4}\; R_3^{1/8} \cdots
```

where the $R_k$ are independent lengths of a standard normal vector in the plane.

*Proof.* Stage $n$ takes the time $D_n/v$. In this time the tortoise moves by $\sigma\sqrt{D_n/v}$ times the length $R$ of a normal vector, so

```math
D_{n+1} = \frac{\sigma}{\sqrt v}\, R\, \sqrt{D_n} .
```

The **square root** changes everything. In logarithms, $\log D_{n+1} = \frac12 \log D_n + \log\frac{\sigma}{\sqrt v} + \log R$. Each stage halves the influence of the past, and adds something new. Writing this out for all the stages gives the product. So the stages do not get shorter, and infinitely many of them take an infinite time. Could he bump into the tortoise by accident, on the way? No: a Brownian motion in the plane never hits a given moving point, if it does not start there. ∎

**Theorem 2 (how far?).** In the long run, the mean distance is

```math
E(D_\infty) = \frac{2\sigma^2}{v}\; \prod_{k=1}^\infty \Gamma\left(1 + 2^{-k}\right) \approx 1.41\, \frac{\sigma^2}{v} .
```

*Proof.* $E(R^p) = 2^{p/2} \Gamma(1 + p/2)$. Multiply this for $p = 1, \frac12, \frac14, \dots$ ∎

- **Running faster helps, but never enough.** An Achilles who is twice as fast comes twice as near.
- **The start is forgotten.** After 10 stages, the influence of the first distance is its 1024th root. It does not matter if the tortoise starts one step away or on the moon.
- **Why?** In a short time $t$, Brownian motion moves by about $\sqrt t$, which is much more than $vt$. On a small scale, the drunk is faster than any runner.

## How new is it?

There are many papers about Zeno, and many about pursuit. The two together we did not find. The recursion itself is standard: the logarithm is an *autoregressive process*, like the [Ornstein–Uhlenbeck process](../../6-brownian-family/6.4-ornstein-uhlenbeck) in discrete time.

## How it is simulated

The distances exactly, from stage to stage. For the picture, also the path of the tortoise, in small steps.

## What you see

![Zeno's drunk tortoise](figure.png)

- **Left:** a chase. Achilles (orange) runs in straight lines to places where the tortoise (blue) was.
- **Middle:** three very different starts, soon all the same. Dashed: a sober tortoise.
- **Right:** the mean distance after 40 stages.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `speed` | speed of Achilles |
| `stagger` | how much the tortoise staggers (standard deviation per unit of time) |
| `start` | distance at the start |
| `stages` | number of stages in the left panel |
| `n_sim` | number of chases |
| `seed` | change for a different random realisation |

**Try:** `speed <- 10`. Zoom in, and the picture looks the same as before.

---
[← 8.17 Drunk sailors](../8.17-drunk-sailors) · [All chapters](../../README.md) · Next: [8.19 Noon gun →](../8.19-noon-gun)
