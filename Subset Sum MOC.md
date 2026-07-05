---
tags: [subset-sum, moc]
aliases: [Subset Sum Map of Content, Home]
---

# Subset Sum — Map of Content

A research vault on the **subset sum problem and its NP-completeness**: the proofs that exist, why there's no "direct" proof, the modern algorithmic frontier, and a **Lean 4 formalization** of the classic reduction (in this same repository, `SubsetSum/`).

> **The original question:** *"I think we only have the 3SAT reducibility proof, and not a direct proof?"*
> **The answer:** correct, and necessarily so — start at [[Why There Is No Direct Proof - Reductions All the Way Down]]. There are actually *several* different reductions (Karp's Exact Cover route, Sipser/CLRS's 3SAT route, the Vertex Cover route, Garey–Johnson's 3DM route) — but every one is a reduction chain rooted at Cook–Levin, and that is the structure of NP-completeness itself, not a gap.

## 1 · Foundations

- [[Subset Sum Problem]] — definition, variants, status table
- [[P vs NP]] · [[NP-Completeness]] · [[Polynomial-Time Reduction]]
- [[Cook-Levin Theorem]] — the one "direct" proof in all of complexity theory
- [[Karp's 21 Problems]] — the 1972 catalog where subset sum (as KNAPSACK) was born
- [[Weak vs Strong NP-Completeness]] — ⭐ the key nuance: NP-complete *yet* pseudo-poly solvable
- [[Partition Problem]] — the minimal sibling

## 2 · The NP-Completeness Proofs

- [[Why There Is No Direct Proof - Reductions All the Way Down]] — ⭐ the answer to the founding question
- [[3SAT to Subset Sum - The Standard Reduction]] — the Sipser/CLRS proof, in full
- [[Worked Example - 3SAT to Subset Sum]] — a complete hand-checkable instance
- [[Karp's Original Proof - Exact Cover to Knapsack]] — the 1972 original (base m+1, all-ones target)
- [[Vertex Cover to Subset Sum]] — the base-4 route (CLR 1st ed., Erickson)
- [[3-Dimensional Matching to Partition]] — Garey & Johnson's route
- [[Subset Sum is in NP]] — the easy half, done carefully
- [[Subset Sum to Partition]] · [[Reductions From Subset Sum]] — subset sum as hardness *source*
- [[Survey - Which Reduction Does Each Textbook Use]] — ⭐ the proofs that are "out there," compared

## 3 · Algorithms

- [[Bellman's Dynamic Programming Algorithm]] — O(nt), 1957
- [[Near-Linear Pseudo-Polynomial Algorithms]] — Koiliaris–Xu, Bringmann Õ(n+t), …, Chan's 2026 deterministic Õ(t)
- [[Dense Subset Sum and Additive Combinatorics]] — Õ(n) when structure kicks in
- [[Approximation - FPTAS for Subset Sum]] — 1975 → the closed Θ̃(n + 1/ε) story (2024–25)
- [[Meet in the Middle]] — O*(2^{n/2}), unbeaten since 1974
- [[Schroeppel-Shamir]] · [[Space-Efficient Exponential Algorithms]] — the space frontier
- [[Average-Case Exponential Algorithms - The Representation Technique]] — 2^{0.283n} on random instances
- [[Quantum Algorithms for Subset Sum]] — ≈2^{0.22n} heuristic (QRAM)

## 4 · Lower Bounds

- [[SETH Lower Bounds for Subset Sum]] — ⭐ why Õ(n+t) is the end of the line (conditionally)

## 5 · Cryptography & Average Case

- [[Merkle-Hellman Knapsack Cryptosystem]] — rise and fall; the eternal cautionary tale
- [[Low-Density Attacks and LLL]] — d < 0.9408 falls to lattices
- [[Density and the Hardest Instances]] — ⭐ the one-parameter map of practical hardness
- [[Subset Sum in Modern Cryptography]] — reborn as an average-case assumption; SIS/LWE
- [[Phase Transitions and Average-Case Hardness]] — "the easiest hard problem"

## 6 · Formalizations

- [[Formalized Proofs of NP-Completeness]] — Isabelle ✅ (Karp's route), Coq ⏸ (stops at SAT), Lean ❌…
- [[Lean Formalization of the Reduction]] — ⭐ …until now: this repo's sorry-free Lean 4 proof
- [[Roadmap - Full NP-Completeness in Lean]] — ⭐ the plan: poly-time framework → `NPComplete subsetSum`

## 7 · Open Problems

- [[Open Problems in Subset Sum]] — beat 2^{n/2}; close the space frontier; worst↔average case

## 99 · Sources

- [[Bibliography]] — every citation, grouped by theme

---

## The one-paragraph synthesis

Subset sum is NP-complete (Karp 1972, via Exact Cover; textbooks since via 3SAT/VC/3DM — all descendants of one idea: *characteristic vectors as digits in a carry-free base*), but only **weakly**: its hardness lives entirely in the bit-length of the numbers. One parameter — density $n/\log_2 \max a_i$ — organizes everything: below 0.94 lattices win, far above 1 dynamic programming wins, and at density ≈ 1 sit the phase transition, the cryptographic assumptions, and the two great open problems (beating $2^{n/2}$, and any worst-case-to-average-case bridge). The pseudo-polynomial and approximation stories were *closed* in 2017–2026 at $\tilde\Theta(n+t)$ and $\tilde\Theta(n + 1/\varepsilon)$ under SETH — a rare complete chapter — while the exponential frontier hasn't moved since Nixon was president.

*Vault built 2026-07-01 from a five-agent verified research sweep; Lean library in `SubsetSum/` compiles sorry-free on Lean 4.28 / mathlib v4.28.0.*
