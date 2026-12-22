# 8.21 Worn-out Galton board

*Discrete time · a board with pegs · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

On a Galton board, balls fall through rows of pegs, left or right at each one, and make a bell curve. But this board is made of soft wood. Every ball leaves a mark, and the next one slides more easily the same way.

## Definition

The board has $m$ rows of pegs. If a peg has sent $L$ balls to the left and $R$ to the right, then the next ball goes left with probability

```math
\frac{a + L}{2a + L + R} .
```

The number $a \gt 0$ is the **hardness** of the pegs. A new peg is fair. For small $a$, the first ball decides nearly everything.

## Main properties

**Theorem 1 (each ball is perfect).** Every single ball, the first as well as the millionth, has **exactly** the same binomial distribution as on a normal board.

**Theorem 2 (together they are not).** The balls do not make a bell curve. Each board gets its own shape, and it keeps this shape for ever.

*Proof.* Each peg is a [Pólya urn](../../5-markov-chains-and-urns/5.3-polya-urn). By a famous fact, an urn looks exactly as if a hidden number $B$ had been drawn at the start, from the Beta $(a, a)$ distribution, and then each ball went left with probability $B$, independently. A ball meets every peg at most once, and different pegs have independent hidden numbers. So for one ball alone, each turn is left with probability $E(B) = 1/2$, independently of the others. This is Theorem 1. But all balls share the *same* hidden numbers, and in the long run the shares in the bins are the ones that belong to these numbers. This is Theorem 2. ∎

So you can test one ball on each of a million boards, and find nothing wrong. You can only see the wear if you look at **two balls on the same board**.

**Two balls.** If two balls meet at a peg, they part with probability $a/(2a+1)$ only, and not 1/2. So they take exactly the same way through the whole board with probability

```math
\left(\frac{a+1}{2a+1}\right)^m .
```

## How new is it?

With the hidden numbers, the board is a *random walk in a Beta random environment*. Barraquand and Corwin showed in 2017 that this model can be solved exactly, and that its fastest walkers fluctuate as in the theory of growing surfaces. So the board leads to deep mathematics. The wooden board with its two theorems is our way to look at it; all the tools are known.

## How it is simulated

One ball after the other. Each peg counts its balls.

## What you see

![Worn-out Galton board](figure.png)

- **Left:** the paths of all balls. Thick lines carry many of them.
- **Middle:** the bins of this board, and the distribution of every single ball.
- **Right:** the probability that two balls end in the same bin.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `rows` | rows of pegs |
| `a` | hardness of the pegs; a small number wears out fast |
| `balls` | number of balls |
| `n_sim` | number of boards behind the right panel |
| `seed` | change for a different random realisation |

**Try:** `a <- 0.05`, `a <- 100`, and change `seed`: each board is different.

---
[← 8.20 Drunk die](../8.20-drunk-die) · [All chapters](../../README.md) · Next: [8.22 Earworm →](../8.22-earworm)
