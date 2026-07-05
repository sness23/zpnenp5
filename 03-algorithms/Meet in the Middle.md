---
tags: [subset-sum, algorithms, exponential]
aliases: [Horowitz-Sahni, MITM]
---

# Meet in the Middle

Horowitz & Sahni, 1974: subset sum in $O^*(2^{n/2})$ time — the best known **worst-case** exponential bound, unbeaten for over fifty years. (The $O^*$ suppresses polynomial factors.)

## The algorithm

1. Split $S$ into halves $L$ and $R$ ($n/2$ elements each).
2. Enumerate all $2^{n/2}$ subset sums of $L$ into list $\Sigma_L$; likewise $\Sigma_R$.
3. Sort $\Sigma_R$. For each $\sigma \in \Sigma_L$, binary-search $\Sigma_R$ for $t - \sigma$.

A solution exists iff some pair matches, since any solution splits uniquely across the halves. Time $O(2^{n/2} \cdot n)$, space $O(2^{n/2})$.

(Slicker: sort both lists, walk two pointers in opposite directions — the classic 2-SUM merge.)

## Why it's important beyond the speedup

- It shows brute force is not optimal — search spaces with **sum structure** can be split and recombined. The same idea underlies baby-step giant-step in group theory and MITM attacks on double encryption (2DES).
- Its square-root pattern reappears everywhere in the subset sum literature: [[Schroeppel-Shamir]] gets the same time in $O^*(2^{n/4})$ space; the representation technique ([[Average-Case Exponential Algorithms - The Representation Technique]]) beats $2^{n/2}$ *on random instances*; quantum walks push further ([[Quantum Algorithms for Subset Sum]]).

## The $2^{n/2}$ barrier

**Open problem (50+ years):** is there an $O^*(2^{(0.5 - \varepsilon)n})$ *worst-case* algorithm for any $\varepsilon > 0$?

- No conditional lower bound rules it out — this is not known to be SETH-hard territory in that direction ([[SETH Lower Bounds for Subset Sum]] constrains the $(n, t)$ trade-off instead). The barrier is a genuinely algorithmic mystery, not an explained hardness.
- The only worst-case *time* progress ever: Chen–Jin–Randolph–Servedio (RANDOM 2023, [arXiv:2301.07134](https://arxiv.org/abs/2301.07134)) shaved a **polynomial factor** — $O(2^{n/2} \cdot n^{-\gamma})$ for $\gamma > 0.5023$ — via representations + bit-packing. The exponent $1/2$ itself still stands.
- Randolph–Węgrzycki (2025, [arXiv:2511.10823](https://arxiv.org/abs/2511.10823)) beat MITM for *subset-balancing* generalizations (coefficients beyond $\{0,1\}$), but plain subset sum and Partition remain open.
- Progress on the **space** axis: Nederlof & Węgrzycki (STOC 2021) achieved $O^*(2^{n/2})$ time with $O^*(2^{0.249999n})$ space, breaking the Schroeppel–Shamir space barrier — see [[Space-Efficient Exponential Algorithms]].
- On **random/average-case** instances, $2^{n/2}$ falls: $2^{0.337n}$ (Howgrave-Graham–Joux 2010), $2^{0.291n}$ (Becker–Coron–Joux 2011), and successors — see [[Average-Case Exponential Algorithms - The Representation Technique]].

This barrier is one of the cleanest open problems in exact exponential algorithms — see [[Open Problems in Subset Sum]].

## Related

- [[Bellman's Dynamic Programming Algorithm]] — the complementary regime (time in $t$, not $2^n$)
- [[Subset Sum Problem]]
