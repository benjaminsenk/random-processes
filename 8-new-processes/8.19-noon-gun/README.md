# 8.19 Noon gun

*Discrete time · values on the line · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Every day at noon, a soldier fires a gun. A visitor asks him how he knows the time. "I set my watch by the clock in the watchmaker's window." The visitor goes to the watchmaker: such a fine clock, how do you keep it right? "Easy. Every day at noon, they fire a gun."

## Definition

There are $n$ people with clocks. Every day, everybody sets the clock by the clock of **one other person**, chosen at random, and makes a small error, normal with mean 0 and standard deviation $s$. In a second kind of town, one person always **knows** the right time.

## Main properties

**Theorem 1 (a town that is sure, and wrong).** If nobody knows the time, then after $t$ days

- the error of each clock has the standard deviation $s\sqrt t$, without limit;
- but the difference of two clocks stays bounded: in the long run its standard deviation is $\sqrt2 s (n-1)/\sqrt{n-2}$, for $n \gt 2$.

*Proof.* Follow the information back in time. Today I have the time from you, yesterday you had it from her. This is a chain with $t$ links, and each link adds an independent error. That is the first part. Two chains, yours and mine, are different until they reach the same person. From there back they are the same, and errors in the common part cannot be seen in the difference. On each day, two people choose the same third one with probability $(n-2)/(n-1)^2$. So the chains are separate for $(n-1)^2/(n-2)$ days on average, and each of these days adds the variance $2s^2$. ∎

**Theorem 2 (one is enough).** If **one single person** knows the time, then the errors stay bounded for ever: their standard deviation is at most

```math
s\,\sqrt{n-1} .
```

*Proof.* Now the chain ends when it reaches the person who knows. Each day this happens with probability $1/(n-1)$, so it takes $n-1$ days on average. ∎

With 20 people and errors of one minute, two clocks usually differ by about 6 minutes. That is still so after three years, but by then the whole town is wrong by half an hour. With one person who knows, everybody is right within a few minutes for ever, though most people never ask that person, and **nobody knows who it is**.

And the people cannot see what kind of town they live in. They all agree.

## How new is it?

The joke is old, and it is told about many towns. Chains of people who copy each other are known as the *voter model*, and engineers study how clocks agree. We did not find these two theorems for the town of the noon gun, but the method (follow the chains back) is standard.

## How it is simulated

Exactly as defined, day by day.

## What you see

![Noon gun](figure.png)

- **Left:** all the clocks. The band stays narrow, but it wanders off.
- **Middle:** the same town, plus one person who knows.
- **Right:** the error grows for ever (orange), the disagreement does not (blue).

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of people |
| `error` | error when setting a clock, in minutes |
| `days` | number of days |
| `n_sim` | number of towns |
| `seed` | change for a different random realisation |

**Try:** `n <- 3` or `n <- 200`. Is a large town better?

---
[← 8.18 Zeno's drunk tortoise](../8.18-zeno) · [All chapters](../../README.md) · Next: [8.20 Drunk die →](../8.20-drunk-die)
