---
tags: [subset-sum, complexity, definition]
aliases: [SSP, SUBSET-SUM, Subset Sum]
---

# Subset Sum Problem

## Definition

**SUBSET-SUM** (decision version):

> **Input:** A multiset of positive integers $S = \{a_1, a_2, \ldots, a_n\}$ and a target integer $t$.
> **Question:** Is there a subset $S' \subseteq S$ such that $\sum_{a \in S'} a = t$?

Example: $S = \{3, 34, 4, 12, 5, 2\}$, $t = 9$. **Yes** — $\{4, 5\}$ sums to 9.

## Variants and closely related problems

- [[Partition Problem]] — the special case where $t = \frac{1}{2}\sum_i a_i$ (split $S$ into two equal-sum halves). Still NP-complete.
- **Knapsack** — items have both weights *and* values; subset sum is the special case where value = weight. Historically Karp called subset sum "KNAPSACK" in his 1972 paper (see [[Karp's 21 Problems]]).
- **Equal Subset Sum** — find two disjoint subsets with the same sum.
- **Modular Subset Sum** — sums taken mod $m$.
- **k-SUM** — exactly $k$ elements must be chosen (constant $k$ makes it polynomial, $O(n^{\lceil k/2 \rceil})$; related to the 3SUM conjecture).
- **Counting version** ($\#$SUBSET-SUM) — count the subsets hitting $t$; this is #P-complete.

## Why this problem matters

Subset sum is arguably the *simplest-looking* NP-complete problem: no graphs, no logic, no geometry — just adding numbers. That makes it:

1. A favorite **target** for teaching NP-completeness (see [[3SAT to Subset Sum - The Standard Reduction]]).
2. A favorite **source** for proving other problems hard, especially numeric/scheduling problems (see [[Reductions From Subset Sum]]).
3. The canonical example of **weak NP-completeness**: it has a pseudo-polynomial algorithm (see [[Weak vs Strong NP-Completeness]] and [[Bellman's Dynamic Programming Algorithm]]), so its hardness lives entirely in the *magnitude* of the numbers, not their count.
4. The historical basis of **knapsack cryptography** (see [[Merkle-Hellman Knapsack Cryptosystem]]).

## Complexity status at a glance

| Question | Answer | Note |
|---|---|---|
| In NP? | Yes | trivial certificate — see [[Subset Sum is in NP]] |
| NP-complete? | Yes | Karp 1972 — see [[Karp's Original Proof - Exact Cover to Knapsack]] |
| Strongly NP-complete? | **No** (unless P=NP it can't be shown) | pseudo-poly DP exists — [[Weak vs Strong NP-Completeness]] |
| Best pseudo-poly time | $O(n + t)$ randomized | Bringmann 2017 — [[Near-Linear Pseudo-Polynomial Algorithms]] |
| Best exponential time | $O^*(2^{n/2})$ | Horowitz–Sahni 1974 — [[Meet in the Middle]]; unbeaten for 50+ years |
| FPTAS? | Yes | see [[Approximation - FPTAS for Subset Sum]] |

## Navigation

Start at [[Subset Sum MOC]] for the full map of these notes.
