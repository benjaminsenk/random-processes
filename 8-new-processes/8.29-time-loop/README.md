# 8.29 Time loop

*Discrete time · what you know · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

In many anime, and in some films, somebody has to live the same day again and again. Each time they die, the day starts from the beginning. Only their memory stays. So they learn, and one day they get through. But what if the memory is not perfect?

## Definition

A day has $n$ **dangers**, one after the other. A danger that you do not know kills you with probability $q$. Then the day starts again, but now you **know** this danger, and it cannot kill you any more. In each night, you **forget** each thing that you know with probability $f$. You are free when you survive a whole day.

## Main properties

**Theorem 1 (perfect memory).** If you never forget, you are free after at most $n + 1$ days. The mean is

```math
1 + \sum_{u=1}^{n} \, \prod_{j=u}^{n} \left(1 - (1-q)^j\right) .
```

*Proof.* Each lost day teaches you one danger. If you do not know $j$ of them, you get through with probability $(1-q)^j$. The product is the probability that you still have to lose a day when only $u$ dangers are unknown. Add up over $u$. ∎

**Theorem 2 (no memory).** If you forget everything each night, you need $(1-q)^{-n}$ days on average. With 25 dangers and $q = 1/2$, this is 90,000 years, and with a perfect memory less than a month.

**Theorem 3 (you can only know so much).** Suppose that you forget a little, $f \gt 0$. However long you live, on average you never know more than

```math
\frac{1 - f}{f}
```

dangers in the morning. And on each day you get free with probability at most

```math
(1-q)^n \, \exp\left(\frac{q}{1-q} \cdot \frac{1-f}{f}\right) .
```

*Proof.* You can only die **once** a day, so you learn at most one thing a day. A thing that you learned $j$ days ago is still there with probability $(1-f)^j$, and $\sum_{j \ge 1} (1-f)^j = (1-f)/f$. For the second part, with $K$ known dangers you get free with probability at most $(1-q)^{n-K}$. $K$ is not larger than a sum of independent zeros and ones with the probabilities $(1-f)^j$. For such a sum, the mean of $x^K$ is at most $e^{(x-1)E(K)}$; take $x = 1/(1-q)$. ∎

So if you forget 5% each night, you can hold 19 dangers in your head. A day with 10 dangers is no problem. A day with 100 is practically a prison for ever. It does not help that you have endless time, because **you forget as fast as you learn**.

## How new is it?

Known relatives are the *coupon collector* and models of learning and forgetting in psychology. We did not find the time loop. The proofs are short.

## How it is simulated

Day by day, exactly as defined.

## What you see

![Time loop](figure.png)

- **Left:** every line is a day. The cross is where it ended.
- **Middle:** the time that you need. Without memory it explodes at once. With a small leak in the memory, it explodes later. (If the orange line stops, some of the runs were not free after 20,000 days.)
- **Right:** a day with 200 dangers. What you know stays near the dashed lines, for ever.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of dangers in a day |
| `q` | probability that an unknown danger kills you |
| `forget` | probability to forget a danger, each night |
| `n_sim` | number of simulations |
| `seed` | change for a different random realisation |

**Try:** `forget <- 0`, then `forget <- 0.1`.

---
[← 8.28 Shonen hero](../8.28-shonen-hero) · [All chapters](../../README.md) · Next: [9.1 Procrastinator →](../../9-bizarre-processes/9.1-procrastinator)
