---
tags: [subset-sum, cryptography, lattices, algorithms]
aliases: [Lagarias-Odlyzko, CJLOSS]
---

# Low-Density Attacks and LLL

How lattice reduction solves "almost all" sufficiently sparse subset sum instances in polynomial time — the generic weapon that helped kill knapsack cryptography ([[Merkle-Hellman Knapsack Cryptosystem]]).

## Density

$$d = \frac{n}{\log_2 (\max_i a_i)}$$

— items per bit of the largest weight; equivalently the "information rate" of the knapsack cipher. (Definition verbatim in Lagarias–Odlyzko 1985 and CJLOSS 1992.) See [[Density and the Hardest Instances]] for the full picture.

## The engine: LLL (1982)

Lenstra–Lenstra–Lovász, *Math. Annalen* 261: polynomial-time lattice basis reduction; first vector within $2^{(n-1)/2}$ of shortest — but in practice, in moderate dimensions, LLL behaves far better than its worst-case bound, often acting like a shortest-vector oracle. Its arrival instantly weaponized every "solution = short lattice vector" observation.

## Lagarias–Odlyzko 1985: $d < 0.6463$

*"Solving Low-Density Subset Sum Problems," J. ACM 32(1).* Build the $(n+1)$-dim lattice with rows $b_i = (0,\ldots,1,\ldots,0, -a_i)$ and $b_{n+1} = (0,\ldots,0, M)$. A solution $e \in \{0,1\}^n$ appears as the short vector $(e_1,\ldots,e_n,0)$.

**Result:** for almost all instances of density $d < 0.6463$, the solution is the *shortest* nonzero vector — so an SVP oracle (in practice: LLL + tricks) finds it. (The paper prints 0.645; the precise $0.6463\ldots = 1/1.54724\ldots$ was pinned down in CJLOSS. Rigorous LLL-only guarantee is much weaker, $d < O(1/n)$ — the theory/practice gap is a recurring theme.)

## CJLOSS 1992: $d < 0.9408$

Coster–Joux–LaMacchia–Odlyzko–Schnorr–Stern, *Computational Complexity* 2. **One-symbol change, huge gain:** replace the last row so the target vector becomes $(e_1 - \tfrac12, \ldots, e_n - \tfrac12, 0)$ — every coordinate $\pm\tfrac12$, norm exactly $\sqrt{n}/2$ **regardless of the solution's Hamming weight**. The shorter, weight-independent target survives as shortest vector up to density $0.9408\ldots = 1/1.0628\ldots$ (constant from minimizing a Jacobi-theta expression).

That frontier has now stood for **30+ years**. Joux–Węgrzycki 2024 ([arXiv:2408.16108](https://arxiv.org/abs/2408.16108)) improved the required integer *size* via modular arithmetic but not the density threshold.

## Why the attacks die at $d \approx 1$

As $d \to 1$, the number of subset sums approaches the number of subsets: collisions proliferate, many unrelated $\{0,1\}$-combinations have similar norms, and the planted solution stops being uniquely short. This is exactly why hard instances — and modern subset-sum-based crypto — live at density 1: [[Density and the Hardest Instances]], [[Subset Sum in Modern Cryptography]].

## Sources

- Lagarias & Odlyzko, JACM 1985. [PDF](https://web.stevens.edu/algebraic/Files/SubsetSum/p229-lagarias.pdf)
- Coster, Joux, LaMacchia, Odlyzko, Schnorr, Stern, *Comput. Complexity* 2:111–128, 1992.
- Lenstra, Lenstra, Lovász, *Math. Ann.* 261:515–534, 1982.
- Odlyzko, "The Rise and Fall of Knapsack Cryptosystems," 1990. [PDF](https://www-users.cse.umn.edu/~odlyzko/doc/arch/knapsack.survey.pdf)
- Surin & Cohney, lattice-attack tutorial: [ePrint 2023/032](https://eprint.iacr.org/2023/032.pdf)
