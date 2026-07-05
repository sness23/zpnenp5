---
tags: [subset-sum, lower-bounds, fine-grained, seth]
aliases: [ABHS, Fine-Grained Subset Sum]
---

# SETH Lower Bounds for Subset Sum

NP-completeness says "no poly($n, \log t$) algorithm unless P=NP" — but says nothing about whether $O(nt)$ can become $O(n + t^{0.5})$. **Fine-grained complexity** fills that gap with conditional lower bounds from stronger hypotheses.

## The hypotheses

- **ETH** (Impagliazzo–Paturi 1999): 3-SAT requires $2^{\Omega(n)}$ time.
- **SETH**: for every $\varepsilon > 0$ there's a $k$ with $k$-SAT not solvable in $O(2^{(1-\varepsilon)n})$ — brute force for SAT is essentially optimal as $k \to \infty$.
- **Set Cover Conjecture (SeCoCo)** (Cygan et al. 2012): $k$-Set-Cover needs $2^{(1-o(1))n}$. Not known to follow from SETH.

## The main theorem: Bellman is optimal

**Abboud–Bringmann–Hermelin–Shabtay**, "SETH-Based Lower Bounds for Subset Sum and Bicriteria Path" (SODA 2019; ACM TALG 2022; [arXiv:1704.04546](https://arxiv.org/abs/1704.04546)):

> Assuming SETH, for any $\varepsilon > 0$ there exists $\delta > 0$ such that subset sum has no $O(T^{1-\varepsilon} \cdot 2^{\delta n})$ algorithm.

I.e., you cannot improve the target-dependence to $T^{0.99}$ *even allowing* an extra subexponential $2^{o(n)}$ factor. Combined with the $\tilde O(n + T)$ upper bounds ([[Near-Linear Pseudo-Polynomial Algorithms]]), the pseudo-polynomial complexity of subset sum is **settled at $\tilde\Theta(n + T)$ under SETH**.

Their reduction is a *direct* $k$-SAT → subset sum construction — historically notable because basing subset sum's fine-grained hardness on SAT was a long-open problem; the paper calls it one of the strongest connections between core fine-grained problems. (Earlier, Cygan et al. 2012 got the weaker "no $T^{1-\varepsilon} \cdot \text{poly}(n)$" under the less-standard SeCoCo.)

**Spin-off tool:** the "Direct-OR" theorem — deciding whether *any* of $N$ subset sum instances is a yes-instance needs $(NT)^{1-o(1)}$ under SETH. Useful for transferring hardness to scheduling-type problems (e.g., Bicriteria Path).

The journal version also gives the approximation counterpart: no $(n + 1/\varepsilon)^{1-o(1)}$ approximation scheme for Partition — matched in 2024, see [[Approximation - FPTAS for Subset Sum]].

## What SETH does *not* explain

**The $2^{n/2}$ barrier of [[Meet in the Middle]] is untouched by all of this.** SETH-based lower bounds constrain the $(n, T)$ trade-off; no known reduction rules out $O^*(2^{0.49n})$. NP-hardness itself only gives $2^{o(\sqrt n)}$-style obstructions under ETH (because the reduction from 3SAT inflates instance size). The barrier is an open algorithmic mystery, not an explained hardness — see [[Open Problems in Subset Sum]].

## The wider fine-grained neighborhood

- **k-SUM**: subset sum restricted to exactly $k$ chosen elements; solvable in $O(n^{\lceil k/2 \rceil})$, conjectured optimal; ETH ⟹ $n^{\Omega(k)}$ (Pătrașcu–Williams 2010). The **3SUM conjecture** (no $O(n^{2-\varepsilon})$; Gajentaan–Overmars 1995) anchors hardness across computational geometry.
- **Orthogonal Vectors**: the standard SETH hub for problems *in* P (edit distance, LCS). Subset sum's hardness enters the SETH pillar directly, not via OV — but OV reappears on the *space* frontier ([[Space-Efficient Exponential Algorithms]]).
- **(min,+)-convolution conjecture**: governs *approximation* hardness — strong subset sum approximation is subquadratically **equivalent** to MinConv (Bringmann–Nakos, SODA 2021).
- **Dense-regime dichotomy**: the exact threshold where near-linear algorithms stop is tight under SETH + Strong k-SUM (Bringmann–Wellnitz) — see [[Dense Subset Sum and Additive Combinatorics]].

## The layered picture (worth memorizing)

| Layer | Hypothesis | What it rules out for subset sum |
|---|---|---|
| Classical | P ≠ NP | poly($n, \log t$) algorithms |
| Fine-grained | SETH | $T^{1-\varepsilon} \cdot 2^{o(n)}$ |
| Fine-grained | MinConv | beating $1/\varepsilon^2$ strong approximation |
| *(nothing)* | — | $O^*(2^{(0.5-\varepsilon)n})$ — genuinely open |

## Sources

- Abboud, Bringmann, Hermelin, Shabtay, SODA 2019 / TALG 2022. [arXiv:1704.04546](https://arxiv.org/abs/1704.04546)
- Cygan, Dell, Lokshtanov, Marx, Nederlof, Okamoto, Paturi, Saurabh, Wahlström, "On Problems as Hard as CNF-SAT," CCC 2012 / TALG 2016. [arXiv:1112.2275](https://arxiv.org/abs/1112.2275)
- Impagliazzo & Paturi, "On the Complexity of k-SAT," JCSS 2001.
- Vassilevska Williams, "On some fine-grained questions in algorithms and complexity," ICM 2018. [PDF](https://people.csail.mit.edu/virgi/eccentri.pdf)
