---
tags: [subset-sum, algorithms, approximation, fptas]
aliases: [Subset Sum FPTAS, Partition FPTAS]
---

# Approximation: FPTAS for Subset Sum and Partition

Weak NP-completeness ([[Weak vs Strong NP-Completeness]]) typically comes with arbitrarily good approximation, and subset sum delivers: a **fully polynomial-time approximation scheme** — $(1-\varepsilon)$-approximation in time poly($n, 1/\varepsilon$) — has existed since 1975. The 2019–2025 wave then found the *optimal* exponents.

(Optimization version: maximize a subset sum that stays $\le t$.)

## Timeline (Subset Sum / Partition)

| Year | Time | Who |
|---|---|---|
| 1975 | $O(n \log n + 1/\varepsilon^4 \log(1/\varepsilon))$ | Ibarra–Kim (the original FPTAS paper, for knapsack-type problems) |
| 1979 | $O(n \log(1/\varepsilon) + 1/\varepsilon^4)$ | Lawler |
| 2003 | $O(\min\{n/\varepsilon,\ n + \tfrac{1}{\varepsilon^2}\log\tfrac{1}{\varepsilon}\})$ | Kellerer–Mansini–Pferschy–Speranza — still the best *strong* subset sum approximation |
| 2019 | Partition: $\tilde O(n + 1/\varepsilon^{5/3})$ | Mucha–Węgrzycki–Włodarczyk (SODA) — first subquadratic scheme for an NP-hard problem |
| 2021 | Partition: $\tilde O(n + 1/\varepsilon^{3/2})$ det | Bringmann–Nakos (SODA) |
| 2022–23 | Partition: $\tilde O(n + 1/\varepsilon^{5/4})$ | Wu–Chen and Deng–Jin–Mao, independently |
| 2024 | **Partition: $\tilde O(n + 1/\varepsilon)$** | **Chen–Lian–Mao–Zhang (STOC)** — optimal under SETH |
| 2025 | same bound, **deterministic** | Chen–Lian–Mao–Zhang ([arXiv:2501.12848](https://arxiv.org/abs/2501.12848)) |

For 0/1 Knapsack the parallel story ended at $\tilde O(n + 1/\varepsilon^2)$ (two independent STOC 2024 papers: Chen–Lian–Mao–Zhang, and Xiao Mao), matching the (min,+)-convolution lower bound.

## The matching lower bounds — this story is *finished*

- **Partition:** no $(n + 1/\varepsilon)^{1-o(1)}$ scheme under SETH (Abboud–Bringmann–Hermelin–Shabtay, TALG 2022). The 2024 algorithm matches: **$\tilde\Theta(n + 1/\varepsilon)$, closed.**
- **Subset sum, strong approximation** (error relative to $t$): Bringmann–Nakos (SODA 2021) proved it **subquadratically equivalent to (min,+)-convolution** — the first approximation problem in the MinConv class. So KMPS 2003's $\sim 1/\varepsilon^2$ is optimal under the MinConv conjecture. The near-linear Partition results escape by targeting *weak* approximation (error relative to OPT).
- **Knapsack:** no $(n + 1/\varepsilon)^{2-\delta}$ FPTAS unless MinConv is subquadratic (Cygan–Mucha–Węgrzycki–Włodarczyk; Künnemann–Paturi–Schneider, both ICALP 2017). Matched 2024: **closed.**

## Conceptual takeaways

1. **Approximation ≈ rounding ≈ small numbers.** An FPTAS works by scaling numbers down to magnitude $\sim n/\varepsilon$ and running exact pseudo-polynomial machinery — the deep reason weak NP-completeness and FPTAS-existence travel together.
2. **The 2020s closed a 50-year gap** — for Partition approximation, upper and (conditional) lower bounds now meet at $\tilde\Theta(n + 1/\varepsilon)$: a complete fine-grained classification of a canonical NP-hard problem's approximability.
3. The engine behind the final improvements is the same **additive combinatorics** as [[Dense Subset Sum and Additive Combinatorics]].

## Sources

- Ibarra & Kim, JACM 1975. — Lawler, Math. OR 1979. — Kellerer–Mansini–Pferschy–Speranza, JCSS 2003.
- Mucha–Węgrzycki–Włodarczyk, SODA 2019. [arXiv:1804.02269](https://arxiv.org/abs/1804.02269)
- Bringmann–Nakos, SODA 2021. [arXiv:1912.12529](https://arxiv.org/abs/1912.12529)
- Deng–Jin–Mao, SODA 2023. [arXiv:2301.09333](https://arxiv.org/abs/2301.09333); Wu–Chen. [arXiv:2212.02883](https://arxiv.org/abs/2212.02883)
- Chen–Lian–Mao–Zhang, STOC 2024. [arXiv:2402.11426](https://arxiv.org/abs/2402.11426); deterministic note [arXiv:2501.12848](https://arxiv.org/abs/2501.12848)
- Knapsack: CLMZ [arXiv:2308.07821](https://arxiv.org/abs/2308.07821); Mao [arXiv:2308.07004](https://arxiv.org/abs/2308.07004); Jin (exact) [arXiv:2308.04093](https://arxiv.org/abs/2308.04093)

## Related

- [[Near-Linear Pseudo-Polynomial Algorithms]]
- [[SETH Lower Bounds for Subset Sum]]
