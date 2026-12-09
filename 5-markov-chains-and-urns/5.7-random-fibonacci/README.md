# 5.7 Random Fibonacci sequence

*Discrete time · integer values · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Everybody knows 1, 1, 2, 3, 5, 8, 13, … Now toss a coin before each step: heads, add the last two numbers; tails, subtract.

## Definition

```math
f_1 = f_2 = 1, \qquad f_{n+1} = f_n \pm f_{n-1},
```

with a plus with probability $p$ (`plus`) and a minus otherwise, independently each time.

## Main properties

- **It grows exponentially,** although pluses and minuses seem to cancel. Furstenberg's theory of random matrices shows that $|f_n|^{1/n}$ converges to a constant with probability 1.
- **Viswanath's constant.** For a fair coin it was found only in 1999, using fractals and a computer proof:

```math
\lim_{n\to\infty} |f_n|^{1/n} = 1.13198824\ldots
```

- **For** $p = 1$ it is the golden ratio 1.618… **For** $p = 0$ the sequence just repeats 1, 1, 0, −1, −1, 0 forever.
- **It is a Markov chain:** the pair $(f_{n-1}, f_n)$ decides about the future. Only finitely many states are missing to make it like [5.1](../5.1-markov-chain).

## How it is simulated

As in the definition, but the numbers soon become too large for the computer. So the pair is rescaled in every step, and the logarithm of the scale is kept.

## What you see

![Random Fibonacci sequence](figure.png)

- **Left:** the size of the numbers on a logarithmic scale.
- **Middle:** the growth rate, settling towards Viswanath's constant.
- **Right:** the growth rate for every probability of plus.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `plus` | probability of adding (otherwise subtract) |
| `n` | length of the sequence |
| `n_paths`, `n_sim`, `seed` | paths drawn, simulations, random seed |

**Try:** `plus <- 1`. The ordinary Fibonacci numbers.

---
[← 5.6 SIR epidemic](../5.6-sir-epidemic) · [All chapters](../../README.md) · Next: [6.1 Brownian motion →](../../6-brownian-family/6.1-brownian-motion)
