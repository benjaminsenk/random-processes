# 8.33 Red envelopes

*Discrete time · money · ★☆☆ · [run.R](run.R) · [simulate.R](simulate.R)*

At the Chinese New Year, people give each other red envelopes with money. Today many of them are sent by phone, to a whole group: a sum of money is divided by chance, and whoever opens the envelope sooner gets a share sooner. Is it better to be fast?

## Definition

The envelope contains the sum $S$ for $n$ people. They open it one after the other. If there are still $m$ people and the sum $R$ is left, the next one gets a **uniformly random amount between 0 and** $2R/m$, twice the average of what is left. The last person gets the rest.

## Main properties

**Theorem 1 (fair on average).** Everybody gets $S/n$ on average, first or last.

*Proof.* The next person gets $R/m$ on average. So the average for each of the others, $R/m$, stays the same on average. ∎

**Theorem 2 (but not equally exciting).** The variance **grows** from person to person, and only the last two are alike. The mean square of the $j$-th amount, with $m_j = n - j + 1$ people left, is

```math
\frac{4S^2}{3m_j^2}\, \prod_{i=1}^{j-1} \left(1 - \frac{2}{m_i} + \frac{4}{3m_i^2}\right) \qquad (j \lt n) .
```

*Proof.* The amount is $2UR/m$ with a uniform $U$, and $E(4U^2) = 4/3$. The rest is $R(1 - 2U/m)$, and the mean of the square of the bracket is $1 - 2/m + 4/(3m^2)$. For the second statement: from one person to the next, the factor in front changes from $1/m^2$ to $1/(m-1)^2$, and the product gets the factor $1 - 2/m + 4/(3m^2)$, which is larger than $(m-1)^2/m^2 = 1 - 2/m + 1/m^2$. So the mean square grows. When two people are left, the first of them gets a uniform part of the rest, and so the other one gets a uniform part, too. ∎

So what should you do?

- **You want a safe amount:** open it first. You never get more than $2S/n$.
- **You want to be the luckiest:** open it last. With 10 people, the last one has the largest amount in 12% of the envelopes, and the ones in the middle in 9%.
- **You are afraid of being the unluckiest:** then do not be last either. The last ones have the smallest amount more often, too.

## How new is it?

Not new. This rule is known in China as the *double average method*, and researchers who studied millions of red envelopes have described it, together with the growing variance. We calculated the formula ourselves. Whether the apps really use this rule today, we do not know.

## How it is simulated

Exactly as defined. We ignore that there is a smallest coin.

## What you see

![Red envelopes](figure.png)

- **Left:** twelve envelopes. The first person is at the bottom, light blue. The luckiest one has an orange frame.
- **Middle:** the mean is the same for all, the spread is not.
- **Right:** who gets the most, and who the least.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of people |
| `money` | money in the envelope |
| `n_sim` | number of envelopes |
| `seed` | change for a different random realisation |

**Try:** `n <- 3` or `n <- 50`.

---
[← 8.32 Amidakuji](../8.32-amidakuji) · [All chapters](../../README.md) · Next: [8.34 Ikat →](../8.34-ikat)
