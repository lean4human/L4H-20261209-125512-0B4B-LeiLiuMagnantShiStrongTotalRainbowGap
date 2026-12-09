# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Unbounded strong total rainbow connection with bounded arc and vertex parameters (Lei–Liu–Magnant–Shi, Problem 10)

## Original statement

    Does there exist an infinite family $\mathcal D$ of finite simple strongly connected digraphs such that $\overrightarrow{\mathrm{strc}}(D)$ is unbounded on $\mathcal D$ while $\max\{\overrightarrow{\mathrm{src}}(D),\overrightarrow{\mathrm{srvc}}(D)\}$ is uniformly bounded on $\mathcal D$?
    
    Equivalently, does there exist an integer $B\ge 0$ such that for every integer $M\ge 0$ some such $D$ satisfies $\overrightarrow{\mathrm{src}}(D)\le B$, $\overrightarrow{\mathrm{srvc}}(D)\le B$, and $\overrightarrow{\mathrm{strc}}(D)>M$?

## Source or original work

    Hui Lei, Henry Liu, Colton Magnant and Yongtang Shi, Total rainbow connection of digraphs, arXiv:1701.04283v2, 3 November 2017. §2, printed and PDF p. 11, Problem 10, second question beginning “Similarly, does there exist an infinite family”. The definitions of the strong parameters are on pp. 2–3.

## Definitions and assumptions

    A digraph is finite and simple. It has no loops or repeated arcs, and may have arcs in both directions between two vertices. A directed geodesic is a shortest directed path from the first vertex to the second. Each of the three parameters minimizes the number of colours over colourings for which every ordered pair admits a directed geodesic with the indicated distinct colours.
    
    For $\overrightarrow{\mathrm{src}}(D)$ the colouring is on the arcs and the geodesic’s arcs have pairwise distinct colours. For $\overrightarrow{\mathrm{srvc}}(D)$ the colouring is on the vertices and the geodesic’s internal vertices have pairwise distinct colours. For $\overrightarrow{\mathrm{strc}}(D)$ the arcs and vertices are coloured from one palette and the geodesic’s arcs and internal vertices together have pairwise distinct colours. The first two colourings may use different geodesics for an ordered pair.
