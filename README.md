# Random processes

Simulations of random processes in R, with one chapter for each process. A chapter explains the process, simulates it, and compares the simulation with the theory.

## Chapters

| | Process | Time | What it describes |
|---|---|---|---|
| **1** | **[Poisson family](1-poisson-family)** | | **Points that arrive at random** |
| 1.1 | [Poisson process](1-poisson-family/1.1-poisson) | continuous | arrivals at a fixed rate |
| 1.2 | [Random Poisson process](1-poisson-family/1.2-random-poisson) | continuous | arrivals at a rate that is itself random |
| **2** | **[Branching family](2-branching-family)** | | **Individuals that reproduce at random** |
| 2.1 | [Galton–Watson process](2-branching-family/2.1-galton-watson) | discrete | a population, generation by generation |
| 2.2 | [Yule process](2-branching-family/2.2-yule) | continuous | a population with births and no deaths |
| **3** | **[Bridges](3-bridges)** | | **Processes that belong to several families** |
| 3.1 | [Pascal process](3-bridges/3.1-pascal) | continuous | both a random Poisson process and a Yule process |

Chapters are grouped by **how the randomness works**, because processes with the same mechanism share formulas and code. The links between them:

```mermaid
flowchart LR
  subgraph S1 [1 Poisson family]
    P[1.1 Poisson] -->|make the rate random| R[1.2 Random Poisson]
  end
  subgraph S2 [2 Branching family]
    G[2.1 Galton-Watson] -->|continuous time, births only| Y[2.2 Yule]
  end
  subgraph S3 [3 Bridges]
    X[3.1 Pascal]
  end
  R -->|exponential rate| X
  Y -->|subtract 1| X
```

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

1. Choose its family by its mechanism, or start a new one (`4-random-walks`, `5-spatial`, …).
2. Copy the folder of an existing chapter, give it the next free number, and edit its files.
3. Add a row to the table above, a check to `tests/check.R`, and an entry to `chapters` in `app.R`.

Old chapters never need to be renumbered, since each family has its own count.
