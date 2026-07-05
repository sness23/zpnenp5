---
tags: [subset-sum, algorithms, exponential, average-case, cryptanalysis]
aliases: [Representation Technique, HGJ, BCJ]
---

# Average-Case Algorithms: The Representation Technique

On **random density-1 instances** (the cryptographically relevant regime — see [[Density and the Hardest Instances]]), the $2^{n/2}$ barrier of [[Meet in the Middle]] falls. These results are **heuristic average-case**, not worst-case: they assume partial sums distribute "as expected."

## The timeline of exponents

| Year | Exponent (time) | Who | Trick |
|---|---|---|---|
| 1974 | $2^{0.5n}$ | Horowitz–Sahni | split in half (worst-case too) |
| 2010 | $2^{0.337n}$ | **Howgrave-Graham & Joux** (EUROCRYPT) | representations over $\{0,1\}$ |
| 2011 | $2^{0.291n}$ | **Becker–Coron–Joux** (EUROCRYPT) | add digit $-1$: reps over $\{-1,0,1\}$ |
| 2020 | $2^{0.283n}$ | **Bonnetain–Bricout–Schrottenloher–Shen** (ASIACRYPT) | reps over $\{-1,0,1,2\}$ |
| 2025 | $2^{0.240n}$ *(unverified)* | MDPI *Information* paper | ternary reps; low-tier venue, treat with caution |

## The core idea: ambiguous representations

Meet-in-the-middle writes the solution vector $\mathbf{e} \in \{0,1\}^n$ **uniquely** as (left half, right half). The representation technique instead writes it **ambiguously** as $\mathbf{e} = \mathbf{e}_1 + \mathbf{e}_2$ where both parts are, say, weight-$n/4$ vectors spread over *all* $n$ positions. A single solution now has **exponentially many representations** ($\binom{n/2}{n/4}$ of them).

That redundancy sounds wasteful — it's the opposite. Because *any one* representation suffices, you can impose an arbitrary modular constraint (e.g., $\mathbf{e}_1 \cdot \mathbf{a} \equiv r \pmod{M}$ for a random $r$) that kills all but ~1 representation, shrinking the lists you must build and merge. Choosing $M$ to balance "representations surviving" against "list sizes" beats $2^{n/2}$.

**BCJ's refinement:** allow digits $-1$ in $\mathbf{e}_1, \mathbf{e}_2$ (a solution coordinate $1$ can be $1+0$, $0+1$, or $2-1$…; a $0$ can be $1-1$…). More cancellation patterns → more representations → tighter filtering → $2^{0.291n}$. Adding digit $2$ (BBSS 2020) → $2^{0.283n}$.

## Why cryptographers built this

These are attacks on knapsack-based cryptosystems at the hardest density ([[Merkle-Hellman Knapsack Cryptosystem]], [[Subset Sum in Modern Cryptography]]). The technique escaped subset sum and became the engine of modern **information-set decoding** (MMT, BJMM algorithms) — the state of the art against code-based post-quantum schemes. Esser–Zweydinger (EUROCRYPT 2023) gave the first practically implementable time–memory trade-offs of this family.

## Caveats to always state

- **Heuristic + average-case only.** Worst-case is untouched: still $2^{n/2}$ (see [[Open Problems in Subset Sum]]).
- Quantum versions of these algorithms go further — see [[Quantum Algorithms for Subset Sum]].

## Sources

- Howgrave-Graham & Joux, "New generic algorithms for hard knapsacks," EUROCRYPT 2010.
- Becker, Coron, Joux, "Improved Generic Algorithms for Hard Knapsacks," EUROCRYPT 2011. [ePrint 2011/474](https://eprint.iacr.org/2011/474)
- Bonnetain, Bricout, Schrottenloher, Shen, "Improved Classical and Quantum Algorithms for Subset-Sum," ASIACRYPT 2020. [arXiv:2002.05276](https://arxiv.org/abs/2002.05276)
- Esser & Zweydinger, EUROCRYPT 2023. [ePrint 2022/1329](https://eprint.iacr.org/2022/1329)
