# 8.24 Volleyball

*Discrete time · the score · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

In volleyball, serving is a disadvantage. The other team receives the ball, builds up its attack, and wins most of the rallies. But whoever wins the rally must serve next. So success is punished at once.

## Definition

Team A wins a rally with probability $a$ when it serves, and team B with probability $b$ when B serves. The winner of the rally gets the point and serves next. A set goes to 25 points, but you must be **two points ahead**. So at 24:24 the set goes on until one team wins two rallies in a row.

## Main properties

**Theorem 1 (the serve at 24:24).** Let the teams be equal: the server wins each rally with probability $s$. Then the team that serves at 24:24 wins the set with probability

```math
\frac{1}{3 - 2s} .
```

*Proof.* Call this probability $w$. The server wins the first rally with probability $s$, and serves again. It then wins the set with probability $s$, or loses the point; the score is equal and the other team serves, which leaves the chance $1-w$. If the server loses the first rally, the other team must serve. With probability $1-s$ that goes wrong too, the score is equal, and our team serves again. So

```math
w = s\,\bigl(s + (1-s)(1-w)\bigr) + (1-s)^2\, w ,
```

and this gives $w = 1/(3-2s)$. ∎

Look at $s$ close to 0. A team whose serve practically **never** wins a rally still wins the set with probability **1/3**, and not 0. Why? The serve fails, so the other team is one point ahead and must serve for the set. That fails too, and all begins again. Once in a very long time a serve works. If it was a serve for the set, the other team has won. If it was the serve at an equal score, the two teams have changed their roles. Both are equally likely, so $w = \frac12(1 - w)$, and that is 1/3.

**Theorem 2 (the endless set).** After 24:24, the set lasts $2/s$ more rallies on average.

*Proof.* After each equal score, one team wins a rally, and then serves for the set. It succeeds with probability $s$. So we wait for the first success, and each attempt costs two rallies. ∎

With $s = 1/3$ that is 6 rallies, and with $s = 1/10$ it is 20.

**Theorem 3 (close games).** The difference of the points is a random walk that likes to turn around. After many rallies, its variance per rally is

```math
\frac{s}{1-s} .
```

With $s = 1/3$ this is one half: the score stays closer than if you tossed a coin for each point. This is the reason why volleyball sets are so often close, and it says nothing about the teams.

*Proof.* A point goes to the same team as the last one with probability $s$. So two points that are $k$ rallies apart have the correlation $(2s-1)^k$, and $1 + 2\sum_k (2s-1)^k = s/(1-s)$. ∎

And who serves **first** in the set? It hardly matters: with $s = 1/3$, the first server wins 48% of the sets.

## How new is it?

Volleyball as a Markov chain has been studied well, by Ferrante and Fonseca (2014) for example, also with different teams. The little formula $1/(3-2s)$ and its limit 1/3 we did not see written down, but it follows from their work.

## How it is simulated

Rally by rally. The function `volley_win` calculates the exact chances for a whole set.

## What you see

![Volleyball](figure.png)

- **Left:** the difference of points in some sets. They like to stay near 0.
- **Middle:** Theorem 1. Even at the far left, the server has more than one chance in three.
- **Right:** Theorem 2.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `a` | probability that team A wins a rally when it serves |
| `b` | the same for team B |
| `n_sets` | sets in the left panel |
| `n_sim` | number of simulations |
| `seed` | change for a different random realisation |

**Try:** `a <- 0.4` (team A has a better serve), or `a <- b <- 0.1`.

---
[← 8.23 Hungry fish](../8.23-hungry-fish) · [All chapters](../../README.md) · Next: [8.25 Fire, water, grass →](../8.25-three-types)
