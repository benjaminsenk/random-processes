# 5.5 M/M/1 queue

*Continuous time · values 0, 1, 2, … · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

One cashier. Customers arrive at random, and serving one takes a random time. How long is the queue? (The name means: memoryless arrivals, memoryless service, 1 server.)

## Definition

Customers arrive as a [Poisson process](../../1-poisson-family/1.1-poisson) with rate $\lambda$. Each service takes an $\mathrm{Exp}(\mu)$ time. The number $X_t$ of customers in the shop (waiting or being served) jumps

```math
k \to k + 1 \quad\text{at rate } \lambda, \qquad\qquad k \to k - 1 \quad\text{at rate } \mu \ \text{ (if } k > 0\text{)} .
```

In the code $\lambda$ is `arrival` and $\mu$ is `service`.

## Main properties

Let $\rho = \lambda/\mu$ be the load: the share of time the cashier is busy.

- **If** $\rho \ge 1$, the queue does not settle down. For $\rho \gt 1$ it grows without limit.
- **If** $\rho \lt 1$, in the long run the number of customers is geometric:

```math
P(X = k) = (1 - \rho)\,\rho^k, \qquad E(X) = \frac{\rho}{1 - \rho} .
```

- **Time in the shop** is exponential with mean $1/(\mu - \lambda)$.
- **Little's law:** mean number of customers = arrival rate × mean time in the shop. It holds for almost any queue.

The danger zone is near $\rho = 1$. At 90% load there are 9 customers on average, at 99% there are 99.

## How it is simulated

Arrivals and service completions together come at rate $\lambda + \mu$, and each is an arrival with probability $\lambda/(\lambda+\mu)$. A completion in an empty shop has no effect. Times in the shop follow from customer to customer: my wait is the time my predecessor spent in the shop, minus the time between our arrivals (if positive).

## What you see

![M/M/1 queue](figure.png)

- **Left:** some paths.
- **Middle:** the number of customers at the end, against the long-run law.
- **Right:** the time in the shop, over one long run of customers.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `arrival` | arrival rate of customers |
| `service` | service rate; must be above `arrival` for a stable queue |
| `t_max` | time horizon |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `arrival <- 0.95`. Only 5% of the time is left over, and the queue explodes. At time 100 it has not even reached its long-run law yet.

---
[← 5.4 Chinese restaurant process](../5.4-chinese-restaurant) · [All chapters](../../README.md) · Next: [5.6 SIR epidemic →](../5.6-sir-epidemic)
