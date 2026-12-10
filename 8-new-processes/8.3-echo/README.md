# 8.3 Echo process

*Continuous time · values 0, 1, 2, … · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

History repeats itself, but more and more slowly. What happened on day 3 may happen again on day 6, then on day 12, on day 24, and so on.

## Definition

Original points arrive as a [Poisson process](../../1-poisson-family/1.1-poisson) with rate $\lambda$. Fix a ratio $r \gt 1$ and a probability $p$.

- Every point at time $t$, original or echo, has an echo at time $rt$ with probability $p$, independently of everything else.

So an original at time $s$ produces points at $s, rs, r^2s, \dots$, until the first echo that does not come. $N_t$ counts all points up to time $t$.

## Main properties

Write $q = p/r$.

**Theorem 1 (it looks Poisson).** In any window $(a, b]$ with $b \le ra$, the points form *exactly* a Poisson process, with rate $\lambda/(1 - q)$.

*Proof.* The $k$-th echoes are the originals stretched by the factor $r^k$ and kept with probability $p^k$. So they form a Poisson process with rate $\lambda p^k/r^k = \lambda q^k$. Those in the window come from originals in $(a/r^k, b/r^k]$. For different $k$ these intervals do not overlap, because $b \le ra$. So the $k$-th echoes in the window, for $k = 0, 1, 2, \dots$, are independent Poisson processes. Together they form a Poisson process, and the rates add up to $\lambda(1 + q + q^2 + \dots)$. ∎

**Theorem 2 (but it is not).** The total $N_t$ has exactly the *Pólya–Aeppli distribution*: it is the sum of a Poisson($\lambda t$) number of independent sizes $K$ with

```math
P(K = k) = (1 - q)\,q^{k-1}, \qquad k = 1, 2, 3, \dots
```

Therefore

```math
E(N_t) = \frac{\lambda t}{1 - q}, \qquad \frac{\mathrm{Var}(N_t)}{E(N_t)} = \frac{1 + q}{1 - q} > 1 .
```

*Proof.* There are Poisson($\lambda t$) originals up to time $t$, at uniform places. An original at $s$ has room for $k$ echoes up to time $t$ if $r^k s \le t$, which for uniform $s$ has probability $r^{-k}$. It wants at least $k$ echoes with probability $p^k$. So it really has at least $k$ with probability $(p/r)^k = q^k$. ∎

**What it means.** Someone who watches from day 10 to day 20 (with $r = 2$) can test as much as he likes and finds a perfect Poisson process. Only someone who compares day 10 with day 20 finds out.

- **Exact dispersion.** For a window $(a, xa]$,

```math
\frac{\mathrm{Var}}{\mathrm{mean}} = 1 + \frac{2}{x - 1}\sum_{k \ge 1} q^k \max(x - r^k,\ 0) .
```

- **Even** $p = 1$ **works:** every point echoes forever, and yet the rate stays finite.

## How new is it?

I made this one up, and a short search of the literature found no match. It belongs to the well-known class of Poisson cluster processes, so the ingredients are not new. Theorem 1 holds because the points of one family are never too close together. That argument is simple and surely known to specialists, and it also works for echoes after a fixed *delay*. (An earlier version of this page wrongly said that the multiplication was essential.) What the multiplication adds is Theorem 2, and the galaxies of [chapter 9.5](../../9-bizarre-processes/9.5-galaxy). All proofs are in [our paper](../../paper/echo/echo.pdf).

## How it is simulated

Draw the originals, and for each one the number of echoes: the smaller of the number that fit and the number it wants.

## What you see

![Echo process](figure.png)

- **Left:** families. On the logarithmic time axis, the echoes are equally spaced.
- **Middle:** the total count follows the Pólya–Aeppli distribution, and not the Poisson distribution with the same mean (grey).
- **Right:** variance divided by mean in the window $(a, xa]$. Up to $x$ = ratio it is 1, as for a Poisson process. Then the secret comes out.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `rate` | rate of original points |
| `p` | probability that a point has an echo |
| `ratio` | the echo of time t comes at time ratio * t |
| `t_max` | time horizon |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `p <- 1; ratio <- 1.5`. Every point echoes forever. Short windows still look perfectly Poisson.

---
[← 8.2 Yule process with random rate](../8.2-yule-random-rate) · [All chapters](../../README.md) · Next: [8.4 Evolving Galton–Watson process →](../8.4-evolving-galton-watson)
