---
tags: [subset-sum, algorithms, exponential, space]
aliases: [Schroeppel-Shamir Algorithm]
---

# Schroeppel–Shamir: Same Time, Fourth-Root Space

Richard Schroeppel & Adi Shamir, "A $T = O(2^{n/2})$, $S = O(2^{n/4})$ algorithm for certain NP-complete problems," *SIAM J. Computing* 10(3), 1981 (FOCS 1979).

## The problem it solves

[[Meet in the Middle]] needs $O^*(2^{n/2})$ **memory** — in practice memory, not time, is what kills you first at scale. Schroeppel–Shamir keeps the $O^*(2^{n/2})$ time but cuts space to $O^*(2^{n/4})$.

## The idea: lazy sorted streams from quarters

1. Split $S$ into **four quarters** $Q_1, Q_2, Q_3, Q_4$ of $n/4$ elements.
2. The left-half sums are exactly $\{q_1 + q_2 : q_1 \in \Sigma(Q_1), q_2 \in \Sigma(Q_2)\}$ — but don't materialize them. Instead use a **min-heap** over pairs to emit the $2^{n/2}$ left sums *on demand, in increasing order*, storing only the $O(2^{n/4})$ quarter lists + heap.
3. Symmetrically emit right-half sums in *decreasing* order via a max-heap.
4. Run the standard two-pointer sweep for a pair summing to $t$ over the two lazy streams.

Only the quarter lists and heaps ever live in memory: $O^*(2^{n/4})$ space.

## Why it mattered for 40 years

This was the canonical time–space trade-off point for subset sum from 1981 until **Nederlof–Węgrzycki (STOC 2021)** broke the $2^{n/4}$ space barrier at the same $2^{n/2}$ time — see [[Space-Efficient Exponential Algorithms]]. It's also a standard tool in cryptanalysis (knapsack attacks, and the schema for dissection attacks on multiple encryption).

## Related

- [[Meet in the Middle]]
- [[Space-Efficient Exponential Algorithms]]
- [[Average-Case Exponential Algorithms - The Representation Technique]]
