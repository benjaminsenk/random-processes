# 3.1 Pascal process

*Continuous time · values 0, 1, 2, … · [run.R](run.R) · [simulate.R](simulate.R)*

Most processes are defined by how they move. The Pascal process is defined by what it lets us **predict**: at any moment, the future count has a Pascal (negative binomial) distribution. Bruss and Rogers [1] showed which processes do this. They turn out to be old friends from both earlier families.

Read first: [1.2 Random Poisson process](../../1-poisson-family/1.2-random-poisson) and [2.2 Yule process](../../2-branching-family/2.2-yule).

## Definition

A counting process $\Pi_t$ with $\Pi_0 = 0$ is a **Pascal process** if for all $t \le T$, given its past $\mathcal{F}_t$ up to time $t$,

```math
P(\Pi_T = n \mid \mathcal{F}_t) = \binom{n}{\Pi_t}\, \xi_t(T)^{\Pi_t + 1}\, \bigl(1 - \xi_t(T)\bigr)^{n - \Pi_t}, \qquad n \ge \Pi_t .
```

Only the current count $\Pi_t$ and the number $\xi_t(T)$, which depends on the two times, matter. It is as if we toss a coin with success probability $\xi_t(T)$ until success number $\Pi_t + 1$. Then $\Pi_T$ is the number of tosses before that last success.

## It is all about the clock

Every Pascal process has an increasing continuous function $h$, its **clock**, such that

```math
\xi_t(T) = e^{-(h(T) - h(t))} .
```

With $h(t) = t$ it is called the **standard** Pascal process. Every other one is the standard process run on a different clock (Lemma 1 of [1]).

## Three ways to build the same process

**Theorem 1 of [1].** The following are the same process, the standard Pascal process:

- a Yule process minus one, $Y_t - 1$, with birth rate 1 and one ancestor;
- the random Poisson process $N_{V(e^t - 1)}$, with $V \sim \mathrm{Exp}(1)$.

*Why?* In the random Poisson process we do not see $V$ and have to guess it. After $k$ points our best guess makes the next point arrive at rate $k + 1$ ([details](../../1-poisson-family/1.2-random-poisson#main-properties)). A Yule process minus one, standing at $k$, has $k + 1$ individuals giving birth. So it also jumps at rate $k + 1$.

The code has both constructions and a third one, from the introduction of [1]:

| In `simulate.R` | Construction |
|---|---|
| `pascal_path_yule` | from $k$, jump to $k+1$ at rate $k+1$ |
| `pascal_path_poisson` | draw $V$ once, then run a Poisson process |
| `pascal_path_sample` | draw a geometric number of points, then scatter them independently |

To get another clock, each construction places its points on the standard clock and then translates the times with the inverse of $h$.

## A surprise: records

Pascal processes matter in problems of optimal choice ("which candidate should I hire, if I do not know how many will come?"). Suppose a candidate with a random quality arrives at each jump. An arrival is a **$j$-record** if its quality is the $j$-th best so far.

**Theorems 2 and 3 of [1].** Once there have been $k$ arrivals, the processes of 1-records, 2-records, …, $(k+1)$-records are independent Poisson processes with the same rate $h'(t)$.

*Why the rate is simple:* after $\Pi_t$ arrivals the next comes at rate $(\Pi_t + 1) h'(t)$, and it is equally likely to take any of the $\Pi_t + 1$ possible ranks. The two factors cancel.

## What you see

![Pascal process](figure.png)

- **Left:** paths, with the mean $e^{h(t)} - 1$.
- **Middle:** the three constructions, against the theory $(1 - e^{-h(t)})^n$, a straight line on this scale.
- **Right:** numbers of records in the second half of the time interval, for paths with at least two arrivals in the first half. All three kinds follow the same Poisson distribution.

The picture compares a single moment in time. [`tests/check.R`](../../tests/check.R) also checks the definition itself, the prediction of $\Pi_T$ given $\Pi_t$, for every construction and clock.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `clock` | `"standard"`, `"log"`, `"quadratic"`, or your own function with its inverse |
| `t_max` | time horizon |
| `t_record` | records are counted after this time |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `clock <- "log"; t_max <- 20; t_record <- 10`. This is $N_{Vt}$, an ordinary Poisson process with rate $V \sim \mathrm{Exp}(1)$. The expected value is now a straight line.

## Reference

[1] F. T. Bruss, L. C. G. Rogers, *Pascal processes and their characterization*, Stochastic Processes and their Applications 37 (1991) 331–338. [doi:10.1016/0304-4149(91)90052-E](https://doi.org/10.1016/0304-4149%2891%2990052-E)

A note for readers of the paper: the line after equation (1.3) has a misprint. It should read $\xi_t(T) = 1 - (1 - F(t)) q = p + qF(t)$, with a plus.

---
[← 2.5 Luria–Delbrück process](../../2-branching-family/2.5-luria-delbruck) · [All chapters](../../README.md) · Next: [3.2 Branching Brownian motion →](../3.2-branching-brownian-motion)
