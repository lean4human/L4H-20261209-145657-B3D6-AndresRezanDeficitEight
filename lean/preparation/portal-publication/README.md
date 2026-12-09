# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counting graphs admitting a strictly matched involution at edge deficit eight (Andres–Režan, Problem 8.1)

## Original statement

    For nonnegative integers \(n,m\), let \(C(n,m)\) be the number of isomorphism classes of simple graphs on \(n\) vertices with \(m\) edges that admit a strictly matched involution. A graph automorphism \(\sigma\) is strictly matched if \(\sigma^2=\mathrm{id}\), every vertex moved by \(\sigma\) is adjacent to its image, and the fixed vertices induce a clique.
    
    Determine \(C(n,m)\) for every pair satisfying \(m+8=\binom{n}{2}\). The claimed values for \(n=5,\ldots,15\), in order, are
    \[
    1,\ 5,\ 14,\ 28,\ 45,\ 58,\ 67,\ 73,\ 76,\ 77,\ 78.
    \]
    The claimed value is \(79\) for every \(n\ge 16\).

## Source or original work

    Stephan Dominique Andres and Igor Režan, Counting Graphs Admitting a Strictly Matched Involution, arXiv:2611.06703v1 (2026). Problem 8.1 (p. 20), restricted to edge deficit eight. Section 1 (pp. 1–2) defines strict matching and C(n,m), and Table 2 (p. 9) gives the counts through order 11.

## Definitions and assumptions

    Graphs may be disconnected. A class is counted once under ordinary graph isomorphism, regardless of the choice or number of strictly matched involutions. The edge condition is equivalent to \(n\ge 5\) and \(m=\binom{n}{2}-8\).
