# 9.1 Procrastinator

*Continuous time · positive values · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

You have a deadline. The closer it gets, the more likely you are to finally do some work. And every time you do, you ask for an extension, and get it.

## Definition

Let $X_t$ be the time left until the deadline.

- It falls at speed 1, as time does.
- Work is done at rate $c / X_t$: the less time is left, the sooner.
- Whenever work is done, the deadline is moved by an exponential time with mean $\mu$.

In the code $c$ is `eagerness` and $\mu$ is `delay`.

## Main properties

- **The deadline is never missed.** If the procrastinator did nothing, the rate $c/X_t$ would grow so fast that its integral is infinite. So work is always done just in time.
- **Theorem.** In the long run, the time left when work is done is Gamma distributed with shape $c$ and mean $c\mu$. Right after the extension it is Gamma with shape $c + 1$, and so it is at a random moment.

*Proof.* From $x$, the chance to survive idle until $y \lt x$ is left is $\exp(-\int_y^x c/s ds) = (y/x)^c$. So when work is done, $xU^{1/c}$ is left, with $U$ uniform. It is a classical fact that a Gamma($c+1$) variable times $U^{1/c}$ is Gamma($c$). Adding an exponential extension with the same scale gives Gamma($c+1$) again. So one round turns Gamma($c$) into Gamma($c$). The density at a random moment is proportional to the one when work is done, times $x/c$ (dividing by the rate), and $x$ times a Gamma($c$) density is a Gamma($c + 1$) density. ∎

- **Effort is pointless.** Work is done $1/\mu$ times per unit of time, whatever the eagerness. Deadlines must move on at speed 1, after all.

## How new is it?

The rule is ours, but it belongs to a well-studied class: processes that fall at a constant speed and jump up at random (*piecewise deterministic Markov processes*). The theorem rests on a classical fact about Gamma variables. An expert would not be surprised.

## How it is simulated

Exactly, piece of work by piece of work, with the formula $xU^{1/c}$.

## What you see

![Procrastinator](figure.png)

- **Left:** the time left. Orange: work is done.
- **Middle:** the time left at a random moment.
- **Right:** the time left when work is done.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `eagerness` | how strongly the pressure works |
| `delay` | mean time by which the deadline is moved |
| `t_max` | time shown in the left panel |
| `n_sim`, `seed` | simulations, random seed |

**Try:** `eagerness <- 0.3`. A serious case: most work is done at the very last moment.

---
[← 8.17 Drunk sailors](../../8-new-processes/8.17-drunk-sailors) · [All chapters](../../README.md) · Next: [9.2 Time traveller →](../9.2-time-traveller)
