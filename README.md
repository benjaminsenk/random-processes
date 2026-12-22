# Random processes

### ▶ [Open the interactive website](https://benjaminsenk.github.io/random-processes/)

Play with forty-three random processes in your browser: move the sliders and watch what happens.

Simulations of random processes in R, with one chapter for each process. There are 85 so far, in 9 families. A chapter explains the process, simulates it, and compares the simulation with the theory.

## Chapters

| | Process | Level | Time / space | What it describes |
|---|---|---|---|---|
| **1** | **[Poisson family](1-poisson-family)** | | | **Points that arrive at random** |
| 1.1 | [Poisson process](1-poisson-family/1.1-poisson) | ★☆☆ | continuous | arrivals at a fixed rate |
| 1.2 | [Random Poisson process](1-poisson-family/1.2-random-poisson) | ★★☆ | continuous | arrivals at a rate that is itself random |
| 1.3 | [Inhomogeneous Poisson process](1-poisson-family/1.3-inhomogeneous-poisson) | ★☆☆ | continuous | arrivals at a rate that changes over time |
| 1.4 | [Compound Poisson process](1-poisson-family/1.4-compound-poisson) | ★☆☆ | continuous | arrivals that each bring a random amount |
| 1.5 | [Renewal process](1-poisson-family/1.5-renewal) | ★★☆ | continuous | arrivals with any waiting time between them |
| 1.6 | [Hawkes process](1-poisson-family/1.6-hawkes) | ★★★ | continuous | arrivals that trigger more arrivals |
| 1.7 | [Fractional Poisson process](1-poisson-family/1.7-fractional-poisson) | ★★★ | continuous | arrivals with extremely long pauses |
| **2** | **[Branching family](2-branching-family)** | | | **Individuals that reproduce at random** |
| 2.1 | [Galton–Watson process](2-branching-family/2.1-galton-watson) | ★☆☆ | discrete | a population, generation by generation |
| 2.2 | [Yule process](2-branching-family/2.2-yule) | ★☆☆ | continuous | a population with births and no deaths |
| 2.3 | [Birth–death process](2-branching-family/2.3-birth-death) | ★★☆ | continuous | a population with births and deaths |
| 2.4 | [Kingman coalescent](2-branching-family/2.4-kingman-coalescent) | ★★☆ | continuous, backwards | family trees, followed back to a common ancestor |
| 2.5 | [Luria–Delbrück process](2-branching-family/2.5-luria-delbruck) | ★★☆ | continuous | the experiment that showed mutations are random |
| **3** | **[Bridges](3-bridges)** | | | **Processes that belong to several families** |
| 3.1 | [Pascal process](3-bridges/3.1-pascal) | ★★★ | continuous | both a random Poisson process and a Yule process |
| 3.2 | [Branching Brownian motion](3-bridges/3.2-branching-brownian-motion) | ★★★ | continuous | particles that multiply (Yule) and move (Brownian motion) |
| 3.3 | [Telegraph process](3-bridges/3.3-telegraph) | ★★☆ | continuous | a motion with constant speed and random turns (Poisson) |
| **4** | **[Random walks](4-random-walks)** | | | **One random step at a time** |
| 4.1 | [Simple random walk](4-random-walks/4.1-simple-random-walk) | ★☆☆ | discrete | one step up or down at a time |
| 4.2 | [Gambler's ruin](4-random-walks/4.2-gamblers-ruin) | ★☆☆ | discrete | a random walk between two absorbing walls |
| 4.3 | [Random walk in 2D and 3D](4-random-walks/4.3-random-walk-2d-3d) | ★★☆ | discrete | a drunk man and a drunk bird |
| 4.4 | [Elephant random walk](4-random-walks/4.4-elephant-walk) | ★★☆ | discrete | a walk that never forgets |
| 4.5 | [Sinai's walk](4-random-walks/4.5-sinai-walk) | ★★★ | discrete | a walk in a random landscape |
| 4.6 | [Undo walk](4-random-walks/4.6-undo-walk) | ★★☆ | discrete | a walk with an undo button |
| **5** | **[Markov chains and urns](5-markov-chains-and-urns)** | | | **Random jumps between states** |
| 5.1 | [Finite Markov chain](5-markov-chains-and-urns/5.1-markov-chain) | ★☆☆ | discrete | jumping between a few states, with no memory |
| 5.2 | [Ehrenfest urn](5-markov-chains-and-urns/5.2-ehrenfest-urn) | ★☆☆ | discrete | why gas spreads out and never comes back |
| 5.3 | [Pólya urn](5-markov-chains-and-urns/5.3-polya-urn) | ★☆☆ | discrete | the rich get richer |
| 5.4 | [Chinese restaurant process](5-markov-chains-and-urns/5.4-chinese-restaurant) | ★★☆ | discrete | random groups of random sizes |
| 5.5 | [M/M/1 queue](5-markov-chains-and-urns/5.5-queue) | ★★☆ | continuous | customers waiting in line |
| 5.6 | [SIR epidemic](5-markov-chains-and-urns/5.6-sir-epidemic) | ★★☆ | continuous | how a disease spreads and stops |
| 5.7 | [Random Fibonacci sequence](5-markov-chains-and-urns/5.7-random-fibonacci) | ★★☆ | discrete | Fibonacci numbers with a coin toss for plus or minus |
| **6** | **[Brownian family](6-brownian-family)** | | | **Continuous random motion** |
| 6.1 | [Brownian motion](6-brownian-family/6.1-brownian-motion) | ★☆☆ | continuous | a random walk in continuous time |
| 6.2 | [Brownian bridge](6-brownian-family/6.2-brownian-bridge) | ★★☆ | continuous | Brownian motion with both ends fixed |
| 6.3 | [Geometric Brownian motion](6-brownian-family/6.3-geometric-brownian-motion) | ★☆☆ | continuous | the classical model of a stock price |
| 6.4 | [Ornstein–Uhlenbeck process](6-brownian-family/6.4-ornstein-uhlenbeck) | ★★☆ | continuous | random motion on a spring |
| 6.5 | [Cox–Ingersoll–Ross process](6-brownian-family/6.5-cox-ingersoll-ross) | ★★★ | continuous | a spring that never goes below zero |
| 6.6 | [Fractional Brownian motion](6-brownian-family/6.6-fractional-brownian-motion) | ★★★ | continuous | Brownian motion with memory |
| 6.7 | [Stable Lévy process](6-brownian-family/6.7-stable-levy) | ★★★ | continuous | random motion with huge jumps |
| **7** | **[Spatial processes](7-spatial)** | | | **Randomness in the plane and in space** |
| 7.1 | [Spatial Poisson process](7-spatial/7.1-spatial-poisson) | ★☆☆ | 2D and 3D | completely random points in a plane or in space |
| 7.2 | [Thomas cluster process](7-spatial/7.2-thomas-cluster) | ★★☆ | 2D | points that come in clusters |
| 7.3 | [Percolation](7-spatial/7.3-percolation) | ★★☆ | 2D | does water get through a porous stone? |
| 7.4 | [Ising model](7-spatial/7.4-ising) | ★★★ | 2D, over time | how a magnet works |
| 7.5 | [Gaussian random field](7-spatial/7.5-gaussian-random-field) | ★★★ | 2D | random landscapes |
| 7.6 | [Parking process](7-spatial/7.6-parking) | ★☆☆ | 1D | how full does a street get? |
| 7.7 | [Abelian sandpile](7-spatial/7.7-sandpile) | ★★★ | 2D, over time | avalanches of all sizes |
| **8** | **[New processes](8-new-processes)** | | | **Our own experiments** |
| 8.1 | [Habit process](8-new-processes/8.1-habit) | ★☆☆ | continuous | looks Poisson if you only check the waiting times |
| 8.2 | [Yule process with random rate](8-new-processes/8.2-yule-random-rate) | ★★☆ | continuous | every path is finite, but the mean becomes infinite |
| 8.3 | [Echo process](8-new-processes/8.3-echo) | ★★☆ | continuous | exactly Poisson, unless you look at two time scales at once |
| 8.4 | [Evolving Galton–Watson process](8-new-processes/8.4-evolving-galton-watson) | ★★★ | discrete | a dying population saved by evolution |
| 8.5 | [Coral process](8-new-processes/8.5-coral) | ★★★ | 2D | random points that grow into a coral |
| 8.6 | [Matryoshka walk](8-new-processes/8.6-matryoshka) | ★★☆ | discrete | a walk whose every doubling repeats its own past |
| 8.7 | [Bloodhound](8-new-processes/8.7-bloodhound) | ★★☆ | discrete | a hound without a nose, and why it is exactly as fast as the fox |
| 8.8 | [Hourglass](8-new-processes/8.8-hourglass) | ★☆☆ | continuous | turned at random times, it shows every level equally often |
| 8.9 | [Moth](8-new-processes/8.9-moth) | ★★☆ | discrete | how drunk must a moth be to escape the lamp? |
| 8.10 | [Origami](8-new-processes/8.10-origami) | ★★☆ | discrete | a strip of paper, folded again and again at random |
| 8.11 | [Sunflower](8-new-processes/8.11-sunflower) | ★★★ | 2D | colours that survive because the flower grows |
| 8.12 | [Drunk planet](8-new-processes/8.12-drunk-planet) | ★★★ | 2D | a planet that staggers, and how long until the sun loses it |
| 8.13 | [Monkey with a backspace key](8-new-processes/8.13-monkey) | ★★☆ | discrete | a monkey that must not only write, but also delete |
| 8.14 | [Burning bridges](8-new-processes/8.14-burning-bridges) | ★★☆ | discrete | burn all bridges behind you, and you are safe |
| 8.15 | [Love chase](8-new-processes/8.15-love-chase) | ★☆☆ | continuous | everybody runs after somebody, and only a few matter |
| 8.16 | [Spider](8-new-processes/8.16-spider) | ★★☆ | discrete | a web that catches itself |
| 8.17 | [Drunk sailors](8-new-processes/8.17-drunk-sailors) | ★★☆ | continuous | does a larger crew make a ship safer? |
| 8.18 | [Zeno's drunk tortoise](8-new-processes/8.18-zeno) | ★★☆ | 2D | Achilles never catches a drunk tortoise, however fast he runs |
| 8.19 | [Noon gun](8-new-processes/8.19-noon-gun) | ★★☆ | discrete | a town that agrees on the time, and is wrong |
| 8.20 | [Drunk die](8-new-processes/8.20-drunk-die) | ★★☆ | 2D | a die that rolls over its edges, and half of its positions are impossible |
| 8.21 | [Worn-out Galton board](8-new-processes/8.21-worn-board) | ★★☆ | discrete | each ball is perfectly random, all together are not |
| 8.22 | [Earworm](8-new-processes/8.22-earworm) | ★★☆ | discrete | a tune that learns its habits, or did it always have them? |
| 8.23 | [Hungry fish](8-new-processes/8.23-hungry-fish) | ★☆☆ | discrete | in a pond where fish eat fish, who is left? |
| 8.24 | [Volleyball](8-new-processes/8.24-volleyball) | ★★☆ | discrete | at 24:24, the worst serve in the world still wins a third of the sets |
| 8.25 | [Fire, water, grass](8-new-processes/8.25-three-types) | ★★☆ | discrete | three types of creatures, and it is good to be few |
| 8.26 | [Ljubljana dragon](8-new-processes/8.26-ljubljana-dragon) | ★★☆ | 2D | a dragon of folded paper, and mistakes that do not matter |
| 8.27 | [River of seven names](8-new-processes/8.27-seven-names) | ★★☆ | 2D | rivers that hide under the ground, change their names, and meet all the same |
| 8.28 | [Shonen hero](8-new-processes/8.28-shonen-hero) | ★☆☆ | discrete | why every villain is stronger than the last, and nothing ever changes |
| 8.29 | [Time loop](8-new-processes/8.29-time-loop) | ★★☆ | discrete | you live the same day again and again, and you forget |
| 8.30 | [Crossing a street in Hanoi](8-new-processes/8.30-hanoi-crossing) | ★★☆ | continuous | Vietnam: whoever waits for a free street waits for ever |
| 8.31 | [Songkran](8-new-processes/8.31-songkran) | ★★☆ | 2D | Thailand: in every water fight with an odd number of people, somebody stays dry |
| 8.32 | [Amidakuji](8-new-processes/8.32-amidakuji) | ★★☆ | discrete | Japan: a lottery that is perfect and unfair |
| 8.33 | [Red envelopes](8-new-processes/8.33-red-envelopes) | ★☆☆ | discrete | China: does it matter who opens the red envelope first? |
| 8.34 | [Ikat](8-new-processes/8.34-ikat) | ★★☆ | 2D | Uzbekistan: silk threads that slip, and turn a pattern into clouds |
| 8.35 | [Archipelago](8-new-processes/8.35-archipelago) | ★★★ | 2D | Indonesia: at which sea level are there the most islands? |
| 8.36 | [Kolam](8-new-processes/8.36-kolam) | ★★☆ | 2D | India: a line around dots, and when it is only one line |
| **9** | **[Bizarre processes](9-bizarre-processes)** | | | **Strange rules, strange behaviour** |
| 9.1 | [Procrastinator](9-bizarre-processes/9.1-procrastinator) | ★★☆ | continuous | works only under pressure, and then moves the deadline |
| 9.2 | [Time traveller](9-bizarre-processes/9.2-time-traveller) | ★★☆ | discrete, more or less | a random walk that goes back and changes its own past |
| 9.3 | [Adrenaline walk](9-bizarre-processes/9.3-adrenaline-walk) | ★★☆ | discrete | a walk that gets carried away |
| 9.4 | [Snake](9-bizarre-processes/9.4-snake) | ★★☆ | discrete | the old phone game, played by chance |
| 9.5 | [Galaxy](9-bizarre-processes/9.5-galaxy) | ★★★ | 2D | echoes in the plane make spiral galaxies |
| 9.6 | [Daydream](9-bizarre-processes/9.6-daydream) | ★★★ | 2D, over time | colours that copy each other, and slowly drift |
| 9.7 | [Drunk ant](9-bizarre-processes/9.7-drunk-ant) | ★★☆ | discrete | Langton's ant, with mistakes |

**Where to start:** Level ★☆☆ needs only basic probability. Within a family, read in order. A good first tour is 1.1 → 4.1 → 2.1 → 5.1 → 6.1 → 7.1.

Chapters are grouped by **how the randomness works**, because processes with the same mechanism share formulas and code. But the families are related:

```mermaid
flowchart LR
  subgraph S1 [1 Poisson]
    P[1.1 Poisson] -->|random rate| R[1.2 Random Poisson]
    P -->|points trigger points| HK[1.6 Hawkes]
  end
  subgraph S2 [2 Branching]
    G[2.1 Galton-Watson] -->|continuous time| Y[2.2 Yule]
    Y -->|add deaths| BD[2.3 Birth-death]
  end
  subgraph S3 [3 Bridges]
    X[3.1 Pascal]
    BB[3.2 Branching Brownian motion]
  end
  subgraph S4 [4 Random walks]
    W[4.1 Simple random walk]
  end
  subgraph S5 [5 Markov chains]
    Q[5.5 Queue]
    SI[5.6 SIR epidemic]
    PU[5.3 Polya urn]
  end
  subgraph S6 [6 Brownian]
    B[6.1 Brownian motion] -->|add a spring| O[6.4 Ornstein-Uhlenbeck]
  end
  subgraph S7 [7 Spatial]
    SP[7.1 Spatial Poisson]
  end
  subgraph S8 [8 New]
    EC[8.3 Echo]
    RY[8.2 Yule, random rate]
    EV[8.4 Evolving Galton-Watson]
    MA[8.6 Matryoshka walk]
    HO[8.7 Bloodhound]
    HG[8.8 Hourglass]
    BU[8.14 Burning bridges]
    MO[8.13 Monkey]
    SA[8.17 Drunk sailors]
    PL[8.12 Drunk planet]
    ZE[8.18 Zeno's drunk tortoise]
    DI[8.20 Drunk die]
    WB[8.21 Worn-out Galton board]
    EA[8.22 Earworm]
    VB[8.24 Volleyball]
    DR[8.26 Ljubljana dragon]
    SN[8.27 River of seven names]
    HA[8.30 Hanoi]
    AM[8.32 Amidakuji]
    IK[8.34 Ikat]
  end
  subgraph S9 [9 Bizarre]
    GA[9.5 Galaxy]
    TT[9.2 Time traveller]
  end
  R --> X
  Y -->|subtract 1| X
  Y -->|number of particles| BB
  B -->|movement| BB
  W -->|many tiny steps| B
  P -->|arrivals| Q
  P -->|space for time| SP
  G -->|family trees| HK
  BD -->|early phase| SI
  P -->|points have echoes| EC
  Y -->|random rate| RY
  G -->|inherited fitness| EV
  EC -->|in the plane| GA
  W -->|time machine| TT
  W -->|steps have echoes| MA
  EC -->|as a walk| MA
  W -->|follow the trail| HO
  P -->|times of the turns| HG
  W -->|no way back| BU
  W -->|on a keyboard| MO
  O -->|a whole crew| SA
  B -->|energy of an orbit| PL
  B -->|chased by Achilles| ZE
  W -->|with a die| DI
  W -->|the winner serves| VB
  W -->|folded from paper| DR
  W -->|rivers that join| SN
  P -->|gaps in the traffic| HA
  W -->|everybody at once| AM
  W -->|threads that slip| IK
  PU -->|an urn at each peg| WB
  PU -->|an urn for each note| EA
```

## The atlas

Our first twelve invented processes (chapters 8.1 to 8.5, and 9) as a small picture book, one page each: [**An Atlas of Invented Random Processes** (PDF)](paper/atlas/atlas.pdf). It is written in LaTeX, in [`paper/atlas`](paper/atlas).

## The paper

[**Echoes of a Poisson process** (PDF)](paper/echo/echo.pdf) proves what we know about the [echo process](8-new-processes/8.3-echo) and the [galaxy](9-bizarre-processes/9.5-galaxy). The LaTeX source is in [`paper/echo`](paper/echo).

## How to run

You need [R](https://cran.r-project.org). The chapters use no extra packages.

**Change parameters in the code.** Open `random-processes.Rproj` in RStudio, open the `run.R` of a chapter, edit the block marked `PARAMETERS` at the top, and press *Source*. Without RStudio, run this from the repository folder (it saves the picture as `figure.png`):

```sh
Rscript 1-poisson-family/1.1-poisson/run.R
```

**Change parameters with sliders.** All chapters are also in one interactive app:

```r
install.packages("shiny")   # once
shiny::runApp()
```

## What is in a chapter

| File | Contents |
|---|---|
| `README.md` | the explanation |
| `run.R` | the parameters: **edit this one** |
| `simulate.R` | the simulation and plotting functions |
| `figure.png` | the picture in the explanation |

Shared plotting code is in [`R/common.R`](R/common.R). `Rscript make_figures.R` redraws all pictures, and `Rscript tests/check.R` checks the simulations against the theory.

## Adding a process

1. Choose its family by its mechanism, or start a new one (`10-…`).
2. Copy the folder of an existing chapter, give it the next free number, and edit its files.
3. Add it to the table above and to the table of its family, and add a check to `tests/check.R` and an entry to `app.R`.

Old chapters never need to be renumbered, since each family has its own count.
