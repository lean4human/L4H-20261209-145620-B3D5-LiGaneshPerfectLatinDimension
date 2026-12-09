# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dimension bound for perfectly balanced Latin rectangles (Li–Ganesh, question 5)

## Original statement

    Let \(k,n\) be positive integers with \(k\le n\), and let \(L\) be a \(k\times n\) Latin rectangle on the symbols \([n]=\{1,\ldots,n\}\). For a symbol \(u\), let \(c_i(u)\) be its column in row \(i\). Define the distance and imbalance by
    \[
    d(u,v)=\sum_{i=1}^{k}|c_i(u)-c_i(v)|,\qquad
    I(L)=\sum_{1\le u<v\le n}\left|d(u,v)-\frac{k(n+1)}{3}\right|.
    \]
    The rectangle is perfectly balanced when \(I(L)=0\). Use the bijectivity of the coordinate maps \(c_i\) to show that every perfectly balanced \(L\) satisfies \(k\ge n/2\), equivalently \(n\le 2k\).

## Source or original work

    Zhengyu Li and Vijay Ganesh, How Unbalanced Must a Latin Rectangle Be?, arXiv:2611.06003v1 (2026). Section 10, open problem (5), printed p. 17. Section 2, printed p. 3, defines the Latin rectangle, distance and imbalance.

## Definitions and assumptions

    A Latin rectangle has no repeated symbol in any row or column. Each row is a permutation of \([n]\), and \(c_i\) is the inverse of that row permutation. The imbalance sums over unordered pairs of distinct symbols and is an empty sum for \(n=1\).
