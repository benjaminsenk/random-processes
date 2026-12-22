# 8.20 Drunk die

*Discrete time · squares and positions of a die · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

A die lies on a chessboard. It tips over one of its four edges at random, onto the next square. And again. What does it show?

## Definition

At each step the die rolls over one of its **four bottom edges**, each with probability 1/4, and lands on the neighbouring square. Opposite sides add up to 7. A die has 24 positions: 6 numbers can be on top, and it can be turned in 4 ways.

## Main properties

**Theorem 1 (half is impossible).** On each square, the die can only ever be in **12 of the 24 positions**. When it comes back home, it can never be in one of the other 12.

*Proof.* The 24 positions of a cube are the 24 ways to exchange its four long diagonals. A roll is a quarter turn, which moves all four diagonals around in a circle. That is an *odd* permutation (3 swaps). To come home, the die needs an even number of rolls, and so the result is even. Only 12 permutations are even. ∎

For example, you will never find it at home with the same number on top, but turned by a quarter.

**Theorem 2 (you cannot bet on it).** Whatever has happened before, the next number is **3.5 on average**.

*Proof.* The next number is one of the four on the sides, each with probability 1/4. The sides form two pairs of opposite numbers, so their sum is 14. ∎

And yet the die is not fair at all from one roll to the next: it can never show the same number twice in a row, nor the opposite one. The number that is on top now is there again after $n$ rolls with probability

```math
\frac16 + \frac13\left(-\frac12\right)^n, \qquad n \ge 1 .
```

*Proof.* Let $q_n$ be the probability that the first number *or its opposite* is on top. If so, it cannot be after the next roll; if not, it will be with probability 1/2. So $q_{n+1} = (1 - q_n)/2$ with $q_0 = 1$, and $q_n = \frac13 + \frac23\left(-\frac12\right)^n$. After the first roll, the two opposite numbers are equally likely. ∎

After 10 rolls, the number on top is as good as fair.

**Theorem 3 (it comes back in every way).** The die comes home infinitely often, and infinitely often in each of the 12 possible positions. After many rolls, all 12 are equally likely.

*Idea of the proof.* Square and position together form a map with only 12 places above each square, so it is hardly larger than the plane, and a random walk on it returns for ever, as in the [plane](../../4-random-walks/4.3-random-walk-2d-3d). For the second part, one has to check that parity is the only thing that the die remembers. ∎

## How new is it?

That a rolling cube can only have 12 positions on each square is well known to the inventors of puzzles. The random version, and Theorems 2 and 3, we did not find.

## How it is simulated

The die is described by three numbers: on top, to the north, and to the east. The right panel is not a simulation, but calculated exactly.

## What you see

![Drunk die](figure.png)

- **Left:** the last number that the die showed on each square.
- **Middle:** the probability jumps around 1/6, and comes nearer.
- **Right:** when it is back home after 10 rolls, it is often still in its first position; after 40 rolls this is nearly forgotten. Twelve positions never appear.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `rolls` | number of rolls in the left panel |
| `n_sim` | number of dice |
| `seed` | change for a different random realisation |

**Try:** `rolls <- 2000`. Then try it with a real die.

---
[← 8.19 Noon gun](../8.19-noon-gun) · [All chapters](../../README.md) · Next: [8.21 Worn-out Galton board →](../8.21-worn-board)
