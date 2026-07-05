---
tags: [subset-sum, algorithms, exponential, space]
---

# Space-Efficient Algorithms for Subset Sum

Two separate space stories — different axes, don't conflate them:

## Axis B: polynomial space at pseudo-polynomial time

**Lokshtanov & Nederlof, "Saving space by algebraization," STOC 2010.** [[Bellman's Dynamic Programming Algorithm]] needs $O(t)$ space for its table. Lokshtanov–Nederlof achieve $O^*(t)$ **time with only polynomial space**: view the DP as an arithmetic circuit of convolutions, move to the **Fourier/DFT domain** where convolution becomes pointwise product, and evaluate the answer entry-by-entry instead of storing tables. The same algebraization framework gives poly-space algorithms for TSP, Steiner Tree, Set Cover.

Follow-up low-space/pseudo-poly trade-offs: Jin–Vyas–Williams, "Fast Low-Space Algorithms for Subset Sum," SODA 2021 ([arXiv:2011.03819](https://arxiv.org/abs/2011.03819)).

## Axis A: breaking the Schroeppel–Shamir barrier

**Nederlof & Węgrzycki, STOC 2021** ([arXiv:2010.08576](https://arxiv.org/abs/2010.08576)): the first improvement in 40 years over [[Schroeppel-Shamir]]'s $(T, S) = (2^{n/2}, 2^{n/4})$ point — a randomized **worst-case** algorithm with

$$T = O^*(2^{0.5n}), \qquad S = O^*(2^{0.249999n})$$

That exponent is not a typo: the improvement over $0.25$ is deliberately tiny but conceptually loud. The method routes subset sum through a **space-efficient reduction to Orthogonal Vectors (OV)**, combined with the representation technique ([[Average-Case Exponential Algorithms - The Representation Technique]]). They prove the connection is tight in a useful sense: any improvement to their OV subroutine automatically improves the subset sum time–space trade-off — chaining subset sum's fate to a central problem of fine-grained complexity (see [[SETH Lower Bounds for Subset Sum]] for the OV/SETH landscape).

Further improvement: Belova et al., "Improved Space Bounds for Subset Sum," ESA 2024 ([arXiv:2402.13170](https://arxiv.org/abs/2402.13170)).

## Why space results matter here

The $2^{n/2}$ *time* exponent hasn't moved since 1974 ([[Open Problems in Subset Sum]]). Space is where worst-case progress has actually happened — and the OV connection suggests the next time breakthrough, if it comes, may come from the same direction.

## Related

- [[Meet in the Middle]]
- [[Schroeppel-Shamir]]
