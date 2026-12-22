# 8.31 Songkran

*Discrete time · people in the plane · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

In April, Thailand celebrates its New Year, Songkran, with water. Everybody pours water over everybody, and nobody stays dry. Nobody?

## Definition

$n$ people stand at random places. At a signal, everybody pours a bucket of water over the **nearest** other person. Who has been hit is wet.

In the *tournament*, the wet people leave, and the dry ones go to new random places and start again, until at most one person is left.

## Main properties

**Theorem 1 (odd is dry).** If the number of people is **odd**, and all distances are different, then at least one person stays dry, wherever they stand.

*Proof.* The two people with the smallest distance of all pour water over each other. If somebody else also aims at one of them, then this person gets two buckets. There are only $n$ buckets, so somebody gets none. If nobody else aims at them, take both away. The others do not notice, and their number is still odd. Go on like this. If you never find someone with two buckets, only one person is left in the end, and nobody aims at them. ∎

**Theorem 2 (on a circle).** If at least 4 people stand at random on a **circle**, then each of them stays dry with probability **exactly 1/4**, gets one bucket with probability 1/2, and two with probability 1/4.

*Proof.* You are hit from the left if the gap between you and your left neighbour is smaller than the next gap to the left. By symmetry this has probability 1/2. The same holds on the right, with two other gaps. For random points, all orders of the gaps are equally likely, and the two events look at four different gaps. So they are independent. ∎

In the plane, about **28%** stay dry (we simulated it). There you can get up to 5 buckets, but not 6: two people who both aim at you see each other under an angle of more than 60°.

**The tournament.** Is there a winner, one last dry person? With 3 people, always: Theorem 1, and the closest two are wet. With 2 people, never. For large numbers the two cases come together, near one half, and we do not know if the probability has a limit. It may go up and down for ever.

## How new is it?

Theorem 1 is a famous puzzle about water pistols. If everybody aims at a *random* person instead of the nearest one, the tournament is known by the ugly name *group Russian roulette*, and there it was proved in 2015 that the probability of a winner does **not** have a limit: it goes up and down for ever, slower and slower. The tournament with the nearest person we did not find.

## How it is simulated

For the numbers in the middle and on the right, the square has no border: left and right, top and bottom are glued together.

## What you see

![Songkran](figure.png)

- **Left:** one round. Arrows show who aims at whom.
- **Middle:** the number of buckets for each person.
- **Right:** the probability that the tournament has a winner, for odd and even numbers.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `n` | number of people in the left panel |
| `n_sim` | number of simulations |
| `seed` | change for a different random realisation |

**Try:** `n <- 40` and `n <- 41`, with several seeds. Can you find an even number where all are wet?

---
[← 8.30 Crossing a street in Hanoi](../8.30-hanoi-crossing) · [All chapters](../../README.md) · Next: [8.32 Amidakuji →](../8.32-amidakuji)
