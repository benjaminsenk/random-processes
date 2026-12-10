# 8.14 Burning bridges

*Discrete time · values in the plane · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

You walk through a city with a bridge in every street, and you burn bridges behind you. When no bridge is left where you stand, you are trapped. Who lives longer: one who burns nearly all bridges, or one who burns all of them?

## Definition

A walk on squared paper. At each step you cross one of the bridges that are still there, chosen at random. After you, the bridge **burns** with probability $p$. You are **trapped** when all four bridges around you are gone.

## Main properties

**Theorem (home).** If *every* bridge burns ($p = 1$), you can be trapped in only one place: **where you started**.

*Proof.* Think of any other place. You used a bridge each time you came and each time you left. If you stand there now, you came once more than you left, so you used an **odd** number of its bridges. But it has 4 bridges, so at least one is left. ∎

This works on every map on which each place has an even number of bridges. It is Euler's old argument about the bridges of Königsberg.

**What we see.** The walker who burns *all* bridges is trapped very rarely: after 3000 steps, about 9 in 10 are still walking. But if only 9 in 10 bridges burn, the walker is usually trapped soon, and almost never at home. A single bridge that does not burn breaks the protection. You could come back over it, and then an odd place is no longer guaranteed to have a way out.

**An open question.** Is the walker with $p = 1$ sure to be trapped in the end? We do not know.

## How new is it?

The walk with $p = 1$ is known to physicists as the *kinetic growth trail*, a model of polymers, and so is the fact that it can only end at its start. The jump between $p$ a little below 1 and $p = 1$ we did not find in the literature.

## How it is simulated

The map remembers for every bridge whether it has burnt.

## What you see

![Burning bridges](figure.png)

- **Left:** a walk with $p = 1$, from light to dark. It ends where it started, or it has not ended yet.
- **Middle:** how many of the trapped walks are trapped at home.
- **Right:** the share of the walks that are not yet trapped.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `p` | chance that a bridge burns after you cross it |
| `n_max` | longest walk |
| `n_sim` | number of walks |
| `seed` | change for a different random realisation |

**Try:** `p <- 0.95`. Where does it end now?

---
[← 8.13 Monkey with a backspace key](../8.13-monkey) · [All chapters](../../README.md) · Next: [8.15 Love chase →](../8.15-love-chase)
