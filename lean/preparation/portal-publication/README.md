# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős–Purdy conjecture on planar four-point sets with repeated distances

## Original statement

    Let $f(n)$ be the largest number of four-element subsets with a repeated distance in any set of $n$ distinct points in the Euclidean plane. Is it true that for every real $\varepsilon>0$, $f(n)=O(n^{3+\varepsilon})$ as $n\to\infty$?

## Source or original work

    Paul Erdős and George Purdy, Some Extremal Problems in Geometry (1971), Section 4, page 251.

## Definitions and assumptions

    Each four-element subset contributes at most once. It has a repeated distance if at least two of its six unordered point pairs have the same Euclidean distance. The two pairs may share an endpoint. A four-point set may include collinear points. The implied constant and the threshold in the bound may depend on $\varepsilon$.
