---
tags: [subset-sum, open-problems]
---

# Open Problems in Subset Sum

The live frontier, as of mid-2026. (Notes on partial progress are linked inline; this file gets updated as agents/papers land.)

## 1. Beat $2^{n/2}$ worst-case time

**The** open problem of exact exponential algorithms: an $O^*(2^{(0.5-\varepsilon)n})$ worst-case algorithm for any $\varepsilon > 0$. Open since Horowitz–Sahni 1974.

- Only a **polynomial factor** has been shaved (Chen–Jin–Randolph–Servedio 2023: $2^{n/2}/n^{0.5}$-ish) — [[Meet in the Middle]].
- Broken for random instances ($2^{0.283n}$, [[Average-Case Exponential Algorithms - The Representation Technique]]) and for subset-*balancing* variants (Randolph–Węgrzycki 2025), but not for plain subset sum or [[Partition Problem]].
- **No conditional lower bound explains the barrier** — SETH constrains the pseudo-polynomial axis, not this one ([[SETH Lower Bounds for Subset Sum]]). It could fall tomorrow without breaking any hypothesis.

## 2. Close the time–space frontier

Best worst-case point: $(T, S) = (2^{0.5n}, 2^{0.249999n})$ — Nederlof–Węgrzycki 2021, tied to Orthogonal Vectors subroutines ([[Space-Efficient Exponential Algorithms]]). Is $(2^{n/2}, \text{poly})$ possible? Any improvement to their OV subroutine transfers automatically.

## 3. ~~Deterministic near-linear pseudo-polynomial time~~ — RESOLVED 2026

$\tilde O(n + t)$ was randomized-only (Bringmann 2017, Jin–Wu 2019) for nearly a decade; **Chan (SODA 2026, [arXiv:2601.01390](https://arxiv.org/abs/2601.01390)) derandomized it** — deterministic $\tilde O(t)$. The remaining frontier on this axis is parameter $w$ (max item): is $\tilde O(n + w)$ possible? Best known: $\tilde O(n + \sqrt{wt})$ (Chen–Lian–Mao–Zhang, FOCS 2024). See [[Near-Linear Pseudo-Polynomial Algorithms]].

## 4. Worst-case ↔ average-case connections

Random density-1 instances are believed hard ([[Density and the Hardest Instances]]), but no worst-case-to-average-case reduction is known for subset sum (unlike lattice problems, which have one — the crown jewel they'd love to replicate here). Directly relevant to [[Subset Sum in Modern Cryptography]].

## 5. Better quantum exponents (and honest models)

Established best: heuristic $2^{0.216\text{–}0.218n}$ with QRAM; only $2^{0.43n}$ with realistic memory ([[Quantum Algorithms for Subset Sum]]). Both gaps — QRAM vs realistic, and quantum vs classical $2^{0.283n}$ — are active.

## Meta-observation

Every axis has the same shape: a clean classical bound from the 1950s–70s (Bellman, Horowitz–Sahni, Schroeppel–Shamir), a burst of 2010s–2020s progress powered by *representations, algebra, and fine-grained reductions*, and a stubborn constant that nobody can move. Subset sum is a great problem to study precisely because its remaining hardness is so sharply localized.

## Related

- [[Subset Sum Problem]]
- [[SETH Lower Bounds for Subset Sum]]
