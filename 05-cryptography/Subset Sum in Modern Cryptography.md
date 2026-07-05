---
tags: [subset-sum, cryptography, lattices]
---

# Subset Sum in Modern Cryptography

After the knapsack cryptosystems died ([[Merkle-Hellman Knapsack Cryptosystem]]), subset sum was reborn in a different role: not as a *trapdoor*, but as a raw **average-case hardness assumption**.

## Impagliazzo–Naor 1989/96: the density dial

*"Efficient Cryptographic Schemes Provably as Secure as Subset Sum"* (FOCS 1989; J. Cryptology 1996). Consider $f_a(x) = \sum_i x_i a_i \bmod M$ for random $a$:

| Regime | Shape of $f_a$ | Primitive obtained |
|---|---|---|
| $d < 1$ ($M > 2^n$) | expanding, ~injective | **PRG** (one-wayness ⟹ pseudorandomness) |
| $d = 1$ ($M \approx 2^n$) | length-preserving | the anchor **one-way function** assumption |
| $d > 1$ ($M < 2^n$) | compressing | **universal one-way hash** → signatures |

Crucially this is a *self-referential average-case* assumption ("random subset sum is hard") — honest about what it assumes, but offering no worst-case guarantee.

## The lattice upgrade: worst-case ⟹ average-case

- **Ajtai (STOC 1996):** random instances of **SIS** (Short Integer Solution — the *vector* generalization of modular subset sum: find a short $z$ with $\sum z_i \mathbf{a}_i \equiv 0$) are as hard as **worst-case** approximate lattice problems. The guarantee Impagliazzo–Naor lacked.
- **Micciancio 2002; Micciancio–Regev 2004/07:** tightened; "compact knapsacks" over rings → Ring-SIS lineage.
- Subset sum is exactly **one-dimensional SIS** — the scalar member of the family whose vector members power modern (including post-quantum, NIST-standardized) cryptography.

## Public-key encryption from scalar subset sum

**Lyubashevsky–Palacio–Segev (TCC 2010):** IND-CPA public-key encryption **polynomial-time equivalent to random subset sum** — no lattice assumption detour. Trick: with modulus $M \approx n^n$, addition mod $M$ approximates coordinate-wise addition in $\mathbb{Z}_q^n$ (carries are rare), so LWE-style matrix structure can be read *into* a scalar subset sum. Follow-up: CCA security from subset sum (Faust–Masny–Venturi, PKC 2016).

## Direction-of-reduction honesty (verified)

- Worst-case lattice ⟹ average-case **SIS / vector knapsack / k-SUM** (Ajtai; Micciancio–Regev; Brakerski–Stephens-Davidowitz–Vaikuntanathan 2021 for k-SUM): **real**.
- "LWE ⟹ scalar density-1 subset sum": **no such published reduction.** Scalar subset sum at $d \approx 1$ remains an independent assumption — related to, but not provably equivalent to, LWE.
- Post-quantum status: quantum algorithms only shave the exponent ($\approx 2^{0.22n}$ heuristic with QRAM — [[Quantum Algorithms for Subset Sum]]), so subset-sum-style assumptions remain plausible post-quantum.

## Why this matters to the NP-completeness story

NP-completeness ([[NP-Completeness]]) is a **worst-case** statement, and Merkle–Hellman is the eternal warning about conflating it with security. The modern subset-sum crypto program is exactly the repair: state the *average-case* assumption explicitly, then (where possible) buy worst-case backing from lattices. The missing worst-case-to-average-case reduction for subset sum itself is the gap — [[Open Problems in Subset Sum]].

## Sources

- Impagliazzo & Naor, J. Cryptology 9(4):199–216, 1996.
- Ajtai, STOC 1996; Micciancio & Regev, SIAM J. Comput. 37(1), 2007. [PDF](https://cims.nyu.edu/~regev/papers/average.pdf)
- Lyubashevsky, Palacio, Segev, TCC 2010. [ePrint 2009/576](https://eprint.iacr.org/2009/576)
- Faust, Masny, Venturi, PKC 2016. [ePrint 2015/1223](https://eprint.iacr.org/2015/1223)
- Brakerski, Stephens-Davidowitz, Vaikuntanathan, RANDOM 2021. [arXiv:2010.08821](https://arxiv.org/abs/2010.08821)
- Micciancio & Mol, CRYPTO 2011. [ePrint 2011/521](https://eprint.iacr.org/2011/521.pdf)
