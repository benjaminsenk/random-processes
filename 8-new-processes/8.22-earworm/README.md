# 8.22 Earworm

*Discrete time · notes · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

You hum a tune that you make up as you go along. When you come to a note that you have sung before, you tend to go on as you did then. After a while the tune is stuck in your head.

You can listen to it on the [website](https://benjaminsenk.github.io/random-processes/#earworm).

## Definition

There are $k$ notes, at least 3. If the present note is $i$, then the next one is another note $j$, with a probability proportional to

```math
a + (\text{how often } j \text{ has followed } i \text{ so far}) .
```

The number $a \gt 0$ is the **curiosity**. For small $a$ the tune soon runs in a loop.

## Main properties

**Theorem 1 (the tune was there before you).** Before the first note, choose for each note $i$ a random list of probabilities $P_{ij}$ for the $k-1$ other notes, from the Dirichlet distribution with parameters $a, \dots, a$. Then sing a tune that goes from $i$ to $j$ with probability $P_{ij}$ and learns nothing. This gives **exactly the same random tunes**.

*Proof.* Look only at the notes that come after note $i$. They form a [Pólya urn](../../5-markov-chains-and-urns/5.3-polya-urn) with $k-1$ colours. Such an urn looks exactly as if its probabilities had been drawn from the Dirichlet distribution at the start. The urns of different notes are independent. ∎

So nobody who listens can say whether you are *forming* a habit or *following* one that you always had. There is no experiment that tells the difference.

**Theorem 2 (does it go on as before?).** The first time that a note comes again, the tune goes on as it did after the first time with probability

```math
\frac{a + 1}{(k-1)a + 1} .
```

*Proof.* One follower has been counted once, so its weight is $a + 1$, and all the weights add up to $(k-1)a + 1$. ∎

With 8 notes and $a = 0.1$ this is 65%, and without memory it would be 14%.

- **Habits settle down.** The share of each follower goes to a limit, but the limit is random. A second tune with the same curiosity will have other habits.
- **Old habits do not die.** After a thousand times, one new idea hardly changes anything.

## How new is it?

The mathematics is known: it is a *reinforced random walk* on the notes, and the first theorem is a famous fact about it, which goes back to Diaconis and de Finetti. Composers have used Markov chains since the 1950s. What we add is only the tune.

## How it is simulated

Exactly as defined, with a table that counts what followed what.

## What you see

![Earworm](figure.png)

- **Left:** an earworm, and a tune with the same notes without memory.
- **Middle:** what follows the most frequent note. The shares settle down.
- **Right:** Theorem 2.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `notes` | number of different notes |
| `a` | curiosity: a small number repeats itself a lot |
| `n` | length of the tunes in the left panel |
| `n_sim` | number of tunes behind the right panel |
| `seed` | change for a different random realisation |

**Try:** `a <- 0.02`, or `a <- 1`, and several seeds.

---
[← 8.21 Worn-out Galton board](../8.21-worn-board) · [All chapters](../../README.md) · Next: [8.23 Hungry fish →](../8.23-hungry-fish)
