# 8.28 Shonen hero

*Discrete time · the power of hero and villain · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

You know this kind of anime. The hero loses against a villain, trains, comes back stronger, and wins. Then a new villain appears, stronger than all before. After 500 episodes the hero can destroy planets, and every fight is as close as in the first one.

## Definition

The hero has the power $H$, the villain $V$. In each episode they fight, and the hero wins with probability $H/(H+V)$.

- If the hero **wins**, the next villain comes, $A$ times as strong as this one.
- If the hero **loses**, there is a training, and the hero is $B$ times as strong.

## Main properties

**Theorem (nothing ever changes).** In the long run, the hero wins the share

```math
w = \frac{\log B}{\log A + \log B}
```

of all fights. It does **not** depend on how strong the hero is born, and not even on how the fights are decided, as long as the stronger side has better chances: near 1 if it is much stronger, and near 0 if it is much weaker.

*Proof.* Look at $D = \log H - \log V$. A victory changes it by $-\log A$, a defeat by $+\log B$. If $D$ is large, the hero nearly always wins, and $D$ falls. If it is very negative, the hero nearly always loses, and $D$ grows. So $D$ stays near 0, and $D/n \to 0$. But after $n$ episodes with $v$ victories, $D$ has changed by $(n-v)\log B - v\log A$. So this must be small compared with $n$, which means $(1-w)\log B = w\log A$. ∎

- **With** $A = B$ the hero wins exactly half of the fights, for ever.
- **Better training** does lead to more victories. For $A = 1.5$ and $B = 2$ it is 63%. For 90%, one training must be worth as much as nine villains.
- **The power explodes.** Each episode adds on average $\frac{ab}{a+b}$ zeros to the power, where $a = \log_{10} A$ and $b = \log_{10} B$. With 1.5 and 2, the hero has a power of about $10^{55}$ after 500 episodes. This is called *power creep*.

The power is a number that only grows, and it means nothing. Only the *ratio* matters, and it goes nowhere.

## How new is it?

The balance in the proof is known, and useful: since 1991, psychologists have used it to measure how well people hear and see (Kaernbach's *weighted up–down method*). The test gets harder after a right answer and easier after a wrong one. So a hearing test and an anime are the same process, only that in the anime both sides go up. That view we did not find anywhere.

## How it is simulated

Episode by episode, with logarithms, because the powers get too large for the computer.

## What you see

![Shonen hero](figure.png)

- **Left:** one story. The crosses are defeats.
- **Middle:** heroes that are born a million times stronger or weaker than the first villain. In the end nobody sees the difference.
- **Right:** the growth of the power.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `worse` | each new villain is this many times as strong as the last |
| `training` | after a defeat, the hero is this many times as strong |
| `episodes` | episodes in the left panel |
| `n_sim` | number of stories |
| `seed` | change for a different random realisation |

**Try:** `training <- 1.1` (a lazy hero), or `worse <- 10`.

---
[← 8.27 River of seven names](../8.27-seven-names) · [All chapters](../../README.md) · Next: [8.29 Time loop →](../8.29-time-loop)
