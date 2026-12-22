# 8.36 Kolam

*Discrete steps · lines around dots · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

In the south of India, many women draw a *kolam* in front of the house every morning, with rice flour. First they put dots on the ground, and then they draw lines around the dots. It is an art to do this with **one single line** that comes back to its start. What if we draw at random?

## Definition

Put $w \times h$ dots in a grid. At first, each dot has its own circle around it. Now join neighbouring dots by **bridges**, in random order. The line always runs around everything that is joined. (In a real kolam the lines also cross each other. We take the simpler kind without crossings.)

- In the **careless** version, we build every bridge that comes.
- In the **careful** version, we leave a bridge out if it would cut a line into two.

## Main properties

**Theorem 1 (plus or minus one).** Each bridge changes the number of lines by exactly one. If it joins two groups of dots, two lines become one. If both dots are already in the same group, one line is cut into two. So for $b$ bridges and $c$ groups, the number of lines is

```math
2c + b - wh .
```

*Proof.* A new bridge between two groups joins the lines around them. A new bridge within a group closes a ring, and the line now has a part inside the ring and a part outside. The formula is right at the start ($c = wh$, $b = 0$), and stays right in both cases. ∎

**Theorem 2 (one line means a tree).** The kolam is one single line exactly if all dots are joined and there is no ring: if the bridges form a **tree**.

*Proof.* The line around a group and the lines in its rings are all different. So one line means one group and no ring. ∎

**Theorem 3 (the careful one always succeeds).** If you leave out every bridge that would cut a line, you **always** end with one single line, after exactly $wh - 1$ bridges, in whatever order they come.

*Proof.* As long as there are two groups, some bridge between them is still to come or has just come: we never leave out a bridge between two different groups. ∎

So you do not need a plan. You need one rule, and patience. And without the rule? A grid of 9 × 9 dots has 144 places for a bridge. There are about $8 \cdot 10^{33}$ kolams with one line (this number is exact, by the *matrix-tree theorem* of Kirchhoff). That sounds like a lot, but if you toss a coin for each bridge, you get one of them only once in 2.7 **billion** attempts.

## How new is it?

Kolams have been studied by mathematicians and computer scientists in India and elsewhere since the 1970s, also the rule that a splice joins two lines or cuts one. The careful version is a well-known method to find random trees (*Kruskal's algorithm*). We did not see it used for kolams.

## How it is simulated

The program only keeps a list of groups. As a check, it can also follow the line with a finger.

## What you see

![Kolam](figure.png)

- **Left:** as many random bridges as a tree has, but no tree.
- **Middle:** the careful version, with one single line.
- **Right:** the number of lines, while the bridges are built.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `w` | dots in a row |
| `h` | rows |
| `n_sim` | number of kolams behind the right panel |
| `seed` | change for a different random realisation |

**Try:** `w <- 15; h <- 9`, and several seeds.

---
[← 8.35 Archipelago](../8.35-archipelago) · [All chapters](../../README.md) · Next: [9.1 Procrastinator →](../../9-bizarre-processes/9.1-procrastinator)
