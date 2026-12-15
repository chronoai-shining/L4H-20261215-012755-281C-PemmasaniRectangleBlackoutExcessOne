# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pemmasani’s Excess-1 conjecture for rectangle blackouts

## Original statement

    Let $\mathrm{blackout}(n,m)$ be the largest size of a valid blackout on an $n\times m$ grid of points. Prove or disprove that for every pair of integers $n,m$ with $\min(n,m)\ge 4$, $\mathrm{blackout}(n,m)=n+m$, except on the $4\times4$ and $4\times5$ grids up to interchange of the dimensions, where $\mathrm{blackout}(n,m)=n+m-1$ (respectively $7$ and $8$).

## Source or original work

    Arjun Pemmasani, Blackouts Preserving Rectangle Identifiability on Grid Points, preliminary note at commit b9567e4dc1c7cf1e5034569571a9479b1b83dc57. Section 8, Conjecture “Excess-1” (conj:excess), lines 269–272.

## Definitions and assumptions

    The grid consists of points $(i,j)$ with integer coordinates $1\le i\le m$ and $1\le j\le n$. A blackout is a subset $S$ of those points, chosen before the rectangle. The rectangle family contains every nondegenerate Euclidean rectangle with four grid points as corners, including squares and tilted rectangles. For each rectangle let $C$ be its unordered set of corners. The blackout is valid if $C\mapsto C\setminus S$ is injective on the whole family. The empty visible set is an allowed value.
