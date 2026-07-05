---
tags: [complexity, foundations]
---

# P vs NP (as it bears on Subset Sum)

Minimal background note — just what the subset sum story needs.

- **P**: decision problems solvable in time polynomial in the input's bit-length.
- **NP**: problems whose yes-instances have polynomial-size certificates verifiable in polynomial time. Equivalently: solvable by a nondeterministic TM in polynomial time.
- **P ⊆ NP** trivially; whether the inclusion is strict is *the* open problem (one of the Clay Millennium Problems, $1M).

## What P vs NP means concretely for subset sum

Because subset sum is NP-complete ([[NP-Completeness]]):

- A polynomial-time algorithm for subset sum ⟺ P = NP. Not "would be surprising" — *equivalent*.
- Under P ≠ NP, every algorithm needs super-polynomial time on some instance family — but that says nothing about *how much* super-polynomial. The fine-grained questions (can you beat $2^{n/2}$? beat $O(n+t)$?) need stronger hypotheses like SETH — see [[SETH Lower Bounds for Subset Sum]].
- P ≠ NP would *not* mean subset sum is hard *on average* or hard for *your* instances — random instances are often easy ([[Phase Transitions and Average-Case Hardness]], [[Low-Density Attacks and LLL]]). Worst-case vs average-case is a separate axis, crucial for the cryptography notes.

## Encoding caveat (the recurring theme)

"Polynomial" is measured against **binary** input length. Subset sum with unary-encoded numbers is in P via [[Bellman's Dynamic Programming Algorithm]] — the P vs NP question only bites when numbers can be exponentially large relative to their written length. See [[Weak vs Strong NP-Completeness]].

## Related

- [[Cook-Levin Theorem]]
- [[Subset Sum Problem]]
