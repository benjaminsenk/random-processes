# 8.30 Crossing a street in Hanoi

*Continuous time · a street with many lanes · ★★☆ · [run.R](run.R) · [simulate.R](simulate.R)*

In Hanoi, the river of motorbikes never stops. Tourists stand at the edge of the street and wait until it is free. The people who live there step into the traffic and walk on, slowly and steadily, and the bikes flow around them. Who is right?

## Definition

The street has $m$ lanes. In each lane, motorbikes pass you at the points of a [Poisson process](../../1-poisson-family/1.1-poisson) with rate $\lambda$, independently. You need the time $\tau$ for each lane. There are three ways to cross:

- **Wait for a free street.** You start only when your whole way will be free.
- **Lane by lane.** You wait only until the next lane is free, cross it, and stand on the line between the lanes.
- **Just walk.** The bikes avoid you.

## Main properties

**Theorem.** The mean times until you are on the other side are

| | mean time | grows with the number of lanes |
|---|---|---|
| wait for a free street | $\dfrac{e^{m\lambda\tau} - 1}{m\lambda} - \tau + m\tau$ | **exponentially** |
| lane by lane | $m \dfrac{e^{\lambda\tau} - 1}{\lambda}$ | in proportion |
| just walk | $m\tau$ | in proportion |

*Proof.* First one lane. You wait for a gap of length $\tau$ in a Poisson process. Let $w$ be the mean waiting time. The next bike comes after an exponential time $T$. If $T \gt \tau$, you go at once. If not, you have lost the time $T$ and start again, so $w = E(T;  T \le \tau) + (1 - e^{-\lambda\tau}) w$. This gives $w = (e^{\lambda\tau}-1)/\lambda - \tau$. Add $\tau$ for the crossing, and do it $m$ times: this is the second line.

Now the free street. Lane $j$ must be free from $(j-1)\tau$ to $j\tau$ after you start. Move all the bikes in lane $j$ back by the time $(j-1)\tau$. They are still Poisson processes, and now all lanes must be free during the *same* time $\tau$. Together they are one Poisson process with the rate $m\lambda$. So it is the first case again, with $m\lambda$ in the place of $\lambda$. ∎

With 10 lanes and one bike per second in each, the tourist needs 37 **minutes** on average, and lane by lane it takes 17 **seconds**. The traffic is the same. The tourist only asks for too much at once.

**Please do not learn this from us.** It is a model, and it assumes that everybody sees you.

## How new is it?

How long a pedestrian waits for a gap is a classical question: the formula for one lane goes back to the 1930s to 1950s. Traffic engineers call the second way a *rolling gap*. The formula for the whole street with its trick of moving the lanes we did not see written down, but it is a small step.

## How it is simulated

The bikes of all lanes are drawn once, and all three people cross the same street.

## What you see

![Crossing a street in Hanoi](figure.png)

- **Left:** time goes to the right. Grey lines are bikes. The orange one waits long and then walks through. The blue one makes small stops.
- **Middle:** more lanes. Only the orange curve grows exponentially (the scale is logarithmic).
- **Right:** more traffic.

## Parameters

| In `run.R` | Meaning |
|---|---|
| `lanes` | number of lanes |
| `rate` | motorbikes per second in each lane |
| `step` | seconds that you need for one lane |
| `n_sim` | number of crossings |
| `seed` | change for a different random realisation |

**Try:** `rate <- 1.5`. If the orange line does not start within the picture, that is the point.

---
[← 8.29 Time loop](../8.29-time-loop) · [All chapters](../../README.md) · Next: [8.31 Songkran →](../8.31-songkran)
