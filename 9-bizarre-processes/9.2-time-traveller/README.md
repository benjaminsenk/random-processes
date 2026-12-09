# 9.2 Time traveller

*Discrete, more or less · integer values · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

A random walker owns a time machine. Now and then it travels to a random day of its past and lives on from there. Everything after that day never happened.

## Definition

The state is a history $S_0, S_1, \dots, S_D$, where $D$ is today's date. At first $D = 0$ and $S_0 = 0$. In each step,

- with probability $u$ (`trip`), choose a date uniformly from $0, 1, \dots, D$. It becomes today, and all later days are erased.
- otherwise, live one more day: $D$ grows by 1, and the position changes by $+1$ or $-1$ with equal probability.

## Main properties

**Theorem.** In the long run, today's date is negative binomial:

```math
P(D = d) = (d + 1)\,u^2\,(1 - u)^d, \qquad d = 0, 1, 2, \dots
```

*Proof.* Write $v = 1 - u$ and $p_d = (d+1)u^2v^d$. Date $d \ge 1$ is reached by living on from $d - 1$, or by a trip from some date $m \ge d$. So we need

```math
p_d = v\,p_{d-1} + u \sum_{m \ge d} \frac{p_m}{m + 1} .
```

The sum is $u^2(v^d + v^{d+1} + \dots) = u v^d$. So the right side is $d u^2 v^d + u^2 v^d = p_d$. For $d = 0$ only trips count, and they give $u \cdot u = u^2 = p_0$. ∎

- **Time stands still.** Although most steps go forward, the mean date stays at $2(1-u)/u$. With $u = 0.05$, it is always about day 38.
- **Position.** Trips take no notice of the positions, so $X$ is a [simple random walk](../../4-random-walks/4.1-simple-random-walk) after $D$ steps.
- **A strange coincidence.** A negative binomial with parameter 2 is the sum of two independent geometric variables. So the position is distributed like the sum of *two* independent [undo walks](../../4-random-walks/4.6-undo-walk) (with $u \gt 1/2$ chosen to match).

## How new is it?

I found no match in a short search. The closest are walks that return to a random moment of their past but *keep* their memory (the "monkey walk", studied in physics). Here history is erased, which makes everything exactly solvable. The [undo walk](../../4-random-walks/4.6-undo-walk) is the cautious version of this one.

## How it is simulated

Exactly as in the definition. The walker keeps its history in memory, and a trip cuts it off.

## What you see

![Time traveller](figure.png)

- **Left:** one life. Blue is the history as it finally stands, grey are the timelines that never happened.
- **Middle:** today's date, over many travellers.
- **Right:** their positions.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `trip` | probability of travelling back in time |
| `n` | steps in the life of the traveller (left panel) |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `trip <- 0.2`. A restless traveller, who rarely gets beyond the first few days.

---
[← 9.1 Procrastinator](../9.1-procrastinator) · [All chapters](../../README.md) · Next: [9.3 Adrenaline walk →](../9.3-adrenaline-walk)
