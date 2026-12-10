# 8.13 Monkey with a backspace key

*Discrete time · a text on a screen · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

A monkey that hits keys at random writes the works of Shakespeare sooner or later. But give it a backspace key, and demand that **nothing else** is on the screen. How often should it hit backspace?

## Definition

The keyboard has $k$ letters and a backspace key. The monkey hits backspace with probability $b$, and otherwise a random letter. Backspace deletes the last letter (on an empty screen it does nothing). The monkey is done when the screen shows **exactly** a given word of $m$ letters, and nothing more.

## Main properties

**Theorem (the half is magic).** For $k \ge 2$ and every word:

| share of backspaces $b$ | does it ever write the word? | mean number of keys |
|---|---|---|
| less than 1/2 | perhaps not | |
| exactly 1/2 | **certainly** | **infinite** |
| more than 1/2 | certainly | finite |

*Proof.* After a wrong letter, the monkey must delete it, and everything after it. The number of these letters is a random walk: up with probability $1-b$, down with probability $b$. It comes back to 0 with probability 1 if $b \ge 1/2$, and with probability $b/(1-b)$ otherwise. The mean time is $1/(2b-1)$ if $b \gt 1/2$, and infinite at $b = 1/2$. Between the mistakes, the number of right letters is a Markov chain on $0, \dots, m$, which reaches $m$ if no mistake lasts for ever. ∎

**How long?** Let $e_j$ be the mean number of keys to get from $j$ right letters to $j+1$. Looking at the next key,

```math
e_j = \frac{k}{1-b}\left(1 + \frac{(1-b)(k-1)}{k(2b-1)} + b\,e_{j-1}\right), \qquad e_{-1} = 0,
```

and the mean for the whole word is $e_0 + \dots + e_{m-1}$.

**The best monkey.** More backspaces cure mistakes faster, but also delete good letters. From the formula, the best share for a long word is close to

```math
b \approx \frac12 + \frac{1}{4m} .
```

For a word of 5 letters on 26 keys: 54.98% is the best, and the rule says 55%. For Shakespeare, the perfect monkey hits backspace almost exactly half of the time: as close as possible to the point where it would need for ever.

## How new is it?

The monkey is more than 100 years old. A backspace key that makes 1/2 a critical value, and the best share of backspaces, we did not find. The proof uses only the [simple random walk](../../4-random-walks/4.1-simple-random-walk), and has much in common with the [undo walk](../../4-random-walks/4.6-undo-walk).

## How it is simulated

It is enough to count two things: how many letters at the start are right, and how many letters follow them.

## What you see

![Monkey with a backspace key](figure.png)

- **Left:** the length of the text of one monkey.
- **Middle:** the probability that the word ever appears. It jumps to 1 at one half.
- **Right:** the mean number of keys. The dashed line is the best share.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `m` | length of the word |
| `k` | number of letters on the keyboard |
| `b` | share of backspaces |
| `n_sim` | number of monkeys |
| `seed` | change for a different random realisation |

**Try:** `b <- 0.5`, and several seeds. `m <- 5` is already very slow.

---
[← 8.12 Drunk planet](../8.12-drunk-planet) · [All chapters](../../README.md) · Next: [8.14 Burning bridges →](../8.14-burning-bridges)
