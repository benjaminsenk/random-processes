# 8.26 Ljubljana dragon

*A random curve in the plane · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

The dragon is the symbol of Ljubljana, and four of them guard the Dragon Bridge. Here is how to fold one, and what happens if you are careless.

## Definition

Take a strip of paper. Fold it in half, then again, $n$ times altogether. For each fold, **toss a coin**: fold the right end over the left one, or under it. Now open all the creases to right angles, and look at the strip from the side. You see a curve of $N = 2^n$ straight pieces: a **dragon curve**.

If you always fold to the same side, it is the famous dragon of Heighway. With the coin, there are $2^n$ dragons.

In the second version you are careless: when you open the paper, each crease snaps to the **wrong side** with probability $p$, independently.

## Main properties

**Theorem 1 (all dragons are equally long).** Whatever the coin says, the distance from the tail to the head is **exactly** $\sqrt N$.

**Theorem 2 (mistakes do not matter, on average).** For **every** share of mistakes $p$, the mean of the squared distance is still **exactly** $N$.

For $p = 1/2$ nothing is left of the dragon: every turn is random. Then we have a random walk, and for that everybody knows that the mean square is $N$. So the perfect dragon and the drunk random walk have the same size, and so has everything in between. Only the *spread* changes: the perfect dragons are all equal, the careless ones are very different.

*Proof.* Write the pieces as complex numbers, and let each crease multiply the direction by $i$ (left) or $-i$ (right). With mistakes, the mean of this factor is $\pm ic$ with $c = 1 - 2p$. Let $Q_n$ be the mean of the squared distance after $n$ folds, for any fixed coins. The middle crease divides the strip into two halves, and

```math
Q_n = 2\,Q_{n-1} + 2\,\mathrm{Re}\left( L \cdot (\pm ic) \cdot R \right) .
```

Here $L$ adds up the products of the factors from each piece of the left half to the middle, and $R$ from the middle to each piece of the right half. Now the point: the two halves lay on top of each other when the paper was folded. So from the middle, the right half has the same creases as the left one, with **opposite** sides. All its factors are conjugate, and $R = \overline{L}$. Therefore $L \cdot (\pm ic) \cdot R = \pm ic |L|^2$, which is purely imaginary. The real part is 0, so $Q_n = 2 Q_{n-1}$ and $Q_n = 2^n$. Theorem 2 is proved, and Theorem 1 is the case $p = 0$. ∎

**Theorem 3 (Davis and Knuth, 1970).** A dragon never uses the same way twice, and never crosses itself. It only touches itself at corners. With mistakes, this is soon lost.

## How new is it?

Dragon curves are famous, also those with different folds. Theorem 1 is an easy exercise. Theorem 2 we did not find anywhere, and we did not expect it either: we wanted to draw how the size depends on the mistakes, and the curve was flat.

## How it is simulated

The turns come from a rule: the turns so far, then the new fold, then all turns so far backwards and with opposite sides.

## What you see

![Ljubljana dragon](figure.png)

- **Left:** a dragon with random folds. The corners are cut a little, so that you can see that it does not cross itself.
- **Middle:** the same dragon, with a few creases on the wrong side.
- **Right:** the root mean square stays at 1 for ever. The bars show where 90% of the curves are: even 1% of mistakes is enough to spread them out.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of folds |
| `wrong` | share of creases that open to the wrong side |
| `n_sim` | number of dragons |
| `seed` | change for a different random realisation |

**Try:** `n <- 14`, `wrong <- 0`, and several seeds.

---
[← 8.25 Fire, water, grass](../8.25-three-types) · [All chapters](../../README.md) · Next: [8.27 River of seven names →](../8.27-seven-names)
