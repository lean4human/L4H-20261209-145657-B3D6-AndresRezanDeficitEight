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

    Stephan Dominique Andres and Igor Režan, Counting Graphs Admitting a Strictly Matched Involution, arXiv:2611.06703v1 (2026). Problem 8.1 (p. 20), restricted to edge deficit eight. Section 1 (pp. 1–2) defines strict matching and the graph count by vertex and edge number, and Table 2 (p. 9) gives the counts through order 11.

## Definitions and assumptions

    Graphs may be disconnected. A class is counted once under ordinary graph isomorphism, regardless of the choice or number of strictly matched involutions. The edge condition is equivalent to \(n\ge 5\) and \(m=\binom{n}{2}-8\).

## Source attribution

Authors: Stephan Dominique Andres, Igor Režan

Location: arXiv:2611.06703v1, §8, Problem 8.1 (printed p. 20), restricted to graphs with eight fewer edges than a complete graph of the same order. Definitions in §1 (pp. 1–2) and existing values in Table 2 (p. 9).

Andres and Režan give the seven counts at edge deficit eight through order eleven in Table Two. The Trureturing contributors prove the exact count at every admissible order in the linked formal theorem.

Previous manuscript commit: `2fd4c5a89e8f1aecfa47c0fe9ddb200e61eea771`

## 中文题面

对非负整数 \(n,m\)，记 \(C(n,m)\) 为有 \(n\) 个顶点、\(m\) 条边且允许严格匹配对合的简单图的同构类个数。若图自同构 \(\sigma\) 满足 \(\sigma^2=\mathrm{id}\)，每个被 \(\sigma\) 移动的顶点都与其像相邻，且不动点诱导一个团，则称 \(\sigma\) 为严格匹配对合。

对所有满足 \(m+8=\binom{n}{2}\) 的数对求 \(C(n,m)\)。待证的精确取值为 \(n=5,\ldots,15\) 时依次等于
\[
1,\ 5,\ 14,\ 28,\ 45,\ 58,\ 67,\ 73,\ 76,\ 77,\ 78,
\]
且对每个 \(n\ge 16\) 都等于 \(79\)。

## 中文来源说明

Stephan Dominique Andres and Igor Režan, Counting Graphs Admitting a Strictly Matched Involution, arXiv:2611.06703v1 (2026). 问题 8.1（第 20 页）的边亏损为 8 的情形。第 1 节（第 1–2 页）定义严格匹配对合及按顶点数和边数的图计数，表 2（第 9 页）给出至 11 阶的计数。
