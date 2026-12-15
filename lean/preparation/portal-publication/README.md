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

## Source attribution

Authors: Paul Erdős, George Purdy

Location: Section 4, opening paragraph, printed page 251. Erdős restated the conjecture in 1975 on page 104.

Erdős and Purdy gave a lower bound with a logarithmic factor and a coarser upper bound. Chucheng Xiang and Skyler Niedzielski formalized those bounds in separate developments. Pach and Tardos bounded the planar isosceles-triangle count. Guth and Katz supply a sharper bound for the contribution of disjoint equal-length pairs.

Previous manuscript commit: `72dd1c810ad1826b7c23dccd69b5c9e5430ef46a`

## 中文题名

埃尔德什–珀迪平面四点集重复距离猜想

## 中文题面

在含 $n$ 个不同点的欧氏平面点集中，记具有重复距离的四元素子集数的最大值为 $f(n)$。是否对每个实数 $\varepsilon>0$，当 $n\to\infty$ 时均有 $f(n)=O(n^{3+\varepsilon})$？

## 中文假设

每个四元素子集最多计一次。如果它的六个无序点对中至少有两个点对的欧氏距离相同，就称它具有重复距离。这两个点对可以共用一个端点。四点集中允许有共线点。大 O 的常数和阈值可依赖于 $\varepsilon$。

## 中文来源说明

Paul Erdős、George Purdy，《几何中的若干极值问题》，1971 年，第 4 节第 251 页。

## Mathematical value

The formal target fixes the extremal count and the near-cubic exponent. The count includes the contribution of isosceles triples and distinguishes the conjecture from the bounds already established.

## 中文价值说明

形式化目标固定四元素子集的极值和近三次指数。计数涵盖由等腰三点组产生的四点集，并保留猜想与已有上下界之间的差距。
