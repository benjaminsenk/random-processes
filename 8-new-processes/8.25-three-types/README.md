# 8.25 Fire, water, grass

*Discrete time · numbers of creatures · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

Everybody who has played Pokémon knows the triangle: **fire** burns **grass**, **grass** drinks **water**, **water** puts out **fire**. What if thousands of such creatures live on a meadow, and whoever loses changes sides?

## Definition

There are $F$ fire, $W$ water and $G$ grass creatures, $n$ together. Two random ones meet. If they have different types, one of them wins, by the triangle, and the loser **takes the type of the winner**. This goes on until only one type is left.

## Main properties

The three numbers run around in a circle. Much fire means that grass dies out, then water has no enemy, then fire is put out, and so on. The circles get larger by chance, until one type is gone. Then it is decided at once: if grass is gone, water beats fire.

**Theorem (the product melts).** After $t$ meetings, the mean of the product of the three numbers is **exactly**

```math
E(F_t\, W_t\, G_t) = F_0\, W_0\, G_0 \left(1 - \frac{6}{n(n-1)}\right)^t .
```

*Proof.* A meeting of fire and grass has probability proportional to $FG$, and changes the product from $FWG$ to $(F+1)W(G-1)$. That is a change of $W(G - F - 1)$. Multiply by $FG$, and do the same for the other two kinds of meetings:

```math
FWG\,\bigl[(G - F - 1) + (F - W - 1) + (W - G - 1)\bigr] = -3\,FWG .
```

Everything cancels, only the three ones remain. There are $n(n-1)/2$ pairs, so each meeting takes away the share $6/(n(n-1))$ on average. ∎

So whatever the numbers are, the peace of the three types has the same clock. It is over after about $n^2$ meetings, which is a few times $n$ for each creature.

**It is good to be few.** Two fire creatures stand against 10 water and 10 grass. Who wins? We calculated the exact probabilities:

| at the start | fire wins | water wins | grass wins |
|---|---|---|---|
| 10, 10, 10 | 33% | 33% | 33% |
| **2**, 10, 10 | **49%** | 23% | 28% |

The two are the favourites! Water can hardly find them, and meanwhile it is drunk by grass. And when water is gone, all the grass belongs to the fire.

## How new is it?

This is the *rock–paper–scissors* model of biology, which has been studied a lot, for bacteria and for lizards. That the product $FWG$ stays the same in very large populations is well known, and that it slowly gets smaller by chance too. We did not find the exact formula with $6/(n(n-1))$, but we would not be surprised if it is somewhere. For types that are weak instead of few, biologists speak of the *law of the weakest*.

## How it is simulated

Meeting by meeting. The probabilities in the right panel are exact, from a system of linear equations.

## What you see

![Fire, water, grass](figure.png)

- **Left:** one battle. The three curves follow each other.
- **Middle:** the theorem.
- **Right:** fire creatures against 10 and 10. The fewer, the better, as long as there are two.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `fire` | fire creatures at the start |
| `water` | water creatures |
| `grass` | grass creatures |
| `n_sim` | number of battles behind the middle panel |
| `seed` | change for a different random realisation |

**Try:** `fire <- 2`, with several seeds.

---
[← 8.24 Volleyball](../8.24-volleyball) · [All chapters](../../README.md) · Next: [8.26 Ljubljana dragon →](../8.26-ljubljana-dragon)
