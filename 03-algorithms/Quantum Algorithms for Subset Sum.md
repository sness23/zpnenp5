---
tags: [subset-sum, algorithms, quantum]
---

# Quantum Algorithms for Subset Sum

All sub-Grover results here are **heuristic average-case** (random density-1 instances) and depend heavily on the assumed **memory model** — always state whether QRAM is assumed.

## Baseline: Grover

Grover search over $2^n$ subsets: $\tilde O(2^{n/2})$ time, $O(n)$ qubits. Note this only *matches* the classical [[Meet in the Middle]] exponent — so real quantum advantage for subset sum requires structure, not plain search.

## The QRAM-model results (quantum walks)

| Year | Exponent | Who | Built on |
|---|---|---|---|
| 2013 | $2^{0.241n}$ | Bernstein–Jeffery–Lange–Meurer (PQCrypto) | quantum walk on Johnson graph over HGJ |
| 2018 | $2^{0.226n}$ | Helm–May (TQC) — "Subset Sum Quantumly in $1.17^n$" | quantum walk over BCJ structure |
| 2020 | $2^{0.236n}$ | Bonnetain–Bricout–Schrottenloher–Shen (ASIACRYPT) | quantum *search* + HGJ (classical memory w/ quantum access) |
| 2020 | $2^{0.218n}$ | same paper | quantum walk, **standard heuristics only** |
| 2020 | $2^{0.216n}$ | same paper | quantum walk, needs the extra Helm–May walk-update heuristic |
| 2025 | $2^{0.184n}$ *(unverified)* | MDPI *Information* paper | ternary reps in quantum walk — low-tier venue, unconfirmed |

**Best established: ≈ $2^{0.216\text{–}0.218n}$** (Bonnetain et al. 2020).

## The realistic-hardware model

Helm–May, "The Power of Few Qubits and Collisions" (PQCrypto 2020): with only **polynomially many qubits and no QRAM**, they still beat Grover — $\tilde O(2^{0.48n})$, improved to $\tilde O(2^{0.43n})$ via Schroeppel–Shamir-style list generation. The large gap between $0.43$ (realistic) and $0.216$ (QRAM) is a recurring honesty check for "quantum breaks X" claims.

## Takeaways for the NP-completeness story

- Quantum computers do **not** make NP-complete problems easy: exponents shrink, the exponential stays. (BBBV oracle lower bound: unstructured search needs $\Omega(2^{n/2})$ queries — brute force is quadratically, not exponentially, improvable.)
- Subset sum's quantum status matters for [[Subset Sum in Modern Cryptography]]: subset-sum/knapsack-style assumptions are still considered plausible post-quantum hardness assumptions at appropriate parameters.

## Sources

- Bernstein, Jeffery, Lange, Meurer, PQCrypto 2013. [ePrint 2013/199](https://eprint.iacr.org/2013/199)
- Helm & May, TQC 2018. [LIPIcs](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.TQC.2018.5)
- Helm & May, PQCrypto 2020.
- Bonnetain, Bricout, Schrottenloher, Shen, ASIACRYPT 2020. [arXiv:2002.05276](https://arxiv.org/abs/2002.05276)

## Related

- [[Average-Case Exponential Algorithms - The Representation Technique]] — the classical substrate these quantize
- [[Open Problems in Subset Sum]]
