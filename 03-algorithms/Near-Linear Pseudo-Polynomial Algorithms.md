---
tags: [subset-sum, algorithms, pseudo-polynomial, fine-grained]
aliases: [Bringmann's Algorithm, Koiliaris-Xu]
---

# Near-Linear Pseudo-Polynomial Algorithms

How [[Bellman's Dynamic Programming Algorithm]]'s $O(nt)$ from 1957 became $\tilde O(n+t)$ — and why that's the end of the line ([[SETH Lower Bounds for Subset Sum]]).

## The main timeline

| Year | Time | Det/Rand | Who |
|---|---|---|---|
| 1957 | $O(n t)$ | det | Bellman |
| 1999 | $O(n w)$ ($w$ = max item) | det | Pisinger |
| 2017 | $\tilde O(\min\{\sqrt n\, t,\ t^{4/3},\ \sigma\})$ | det | **Koiliaris–Xu** (SODA) |
| 2017 | $\tilde O(n + t)$ | rand | **Bringmann** (SODA) |
| 2019 | $\tilde O(n + t)$, ~2 pages | rand | **Jin–Wu** (SOSA) |
| 2024 | $\tilde O(n + \sqrt{w t})$ | rand | **Chen–Lian–Mao–Zhang** (FOCS) |
| 2026 | $\tilde O(t)$ | **det** | **Chan** (SODA) — first deterministic near-linear |

## The three beautiful techniques

**Koiliaris–Xu ($\tilde O(\sqrt n\, t)$, deterministic).** Computing *all* subset sums of a set is a sequence of **sumset computations**, each doable by FFT in $\tilde O(t)$. Divide-and-conquer over the items plus a congruence-class partitioning trick balances the tree so total work is $\tilde O(\sqrt n\, t)$. ([arXiv:1507.02318](https://arxiv.org/abs/1507.02318); simplified exposition: "Subset Sum Made Simple," [arXiv:1807.08248](https://arxiv.org/abs/1807.08248))

**Bringmann ($\tilde O(n + t)$, randomized).** **Color coding**: to catch a solution using ≤ $k$ items, throw items into $\sim k^2$ random buckets — w.h.p. solution items land in distinct buckets, so it survives bucket-wise FFT merging. Layer items by size ($O(\log t)$ scales) so each layer's solutions are small, then merge layers. One-sided error, w.h.p. ([arXiv:1610.04712](https://arxiv.org/abs/1610.04712))

**Jin–Wu ($\tilde O(n + t)$, randomized, absurdly short).** Work with the generating function $\prod_i (1 + x^{a_i}) \bmod x^{t+1}$ over $\mathbb{F}_p$ for a random prime $p > t$: compute it as $\exp(\sum_i \log(1 + x^{a_i}))$ with power-series log/exp via FFT. A sum is achievable iff its coefficient is nonzero — and mod a random large prime, a nonzero count stays nonzero w.h.p. ([arXiv:1807.11597](https://arxiv.org/abs/1807.11597))

**Chan 2026 (deterministic $\tilde O(t)$).** Derandomizes Bringmann's algorithm (and the output-sensitive ones below), finally beating Koiliaris–Xu deterministically and closing the det-vs-rand gap. ([arXiv:2601.01390](https://arxiv.org/abs/2601.01390))

## Refinements on other parameters

- **Beyond $t$: the $\sqrt{wt}$ bound.** Chen–Lian–Mao–Zhang (FOCS 2024, [arXiv:2402.14493](https://arxiv.org/abs/2402.14493)): $\tilde O(n + \sqrt{w t})$, never worse than $\tilde O(n+t)$, much better for small items. The open target: $\tilde O(n + w)$.
- **Small items:** Polak–Rohwedder–Węgrzycki (ICALP 2021): $\tilde O(n + w^{5/3})$; CLMZ (SODA 2024): $\tilde O(n + w^{3/2})$.
- **Output-sensitive:** produce the set $\mathcal{S}$ of *achievable* sums in time scaling with $|\mathcal{S}|$: Bringmann–Nakos $\tilde O(|\mathcal{S}|^{4/3})$ (STOC 2020); Bringmann–Fischer–Nakos $\tilde O(|\mathcal{S}| \sqrt n)$ — "Beating Bellman's Algorithm" (SODA 2025, [arXiv:2410.21942](https://arxiv.org/abs/2410.21942)).
- **Modular subset sum** (all sums mod $m$): $\tilde O(n + m)$ randomized via **linear sketching, no FFT** (Axiotis–Backurs–Jin–Tzamos–Wu, SODA 2019); $O(m \log m \cdot \alpha(m))$ deterministic (Potępa, ESA 2021).
- **Dense inputs:** genuinely *linear* $\tilde O(n)$ when items are plentiful relative to their size — see [[Dense Subset Sum and Additive Combinatorics]].

## Why this line stopped: matching lower bounds

Under SETH there is no $t^{1-\varepsilon} \cdot 2^{o(n)}$ algorithm (Abboud–Bringmann–Hermelin–Shabtay) — so $\tilde\Theta(n + t)$ is where the pseudo-polynomial story **provably** (conditionally) ends. Details: [[SETH Lower Bounds for Subset Sum]].

## Related

- [[Bellman's Dynamic Programming Algorithm]]
- [[Approximation - FPTAS for Subset Sum]] — the same 2010s–2020s wave, approximation side
- [[Weak vs Strong NP-Completeness]]
