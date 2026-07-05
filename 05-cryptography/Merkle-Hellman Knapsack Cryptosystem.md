---
tags: [subset-sum, cryptography, history]
aliases: [Merkle-Hellman, Knapsack Cryptosystem]
---

# Merkle–Hellman Knapsack Cryptosystem — Rise and Fall

**Merkle & Hellman, "Hiding Information and Signatures in Trapdoor Knapsacks," IEEE Trans. Information Theory 24(5), 1978.** One of the first public-key systems (right after Diffie–Hellman, contemporaneous with RSA) — and the origin of subset sum's cryptographic career.

## The scheme

1. **Private key:** a **superincreasing** sequence $w_1, \ldots, w_n$ (each $w_k > \sum_{i<k} w_i$). Subset sum over superincreasing weights is solvable *greedily* in linear time — take the largest $w \le$ remaining target, subtract, repeat.
2. **Disguise:** pick modulus $q > \sum w_i$ and $r$ coprime to $q$; publish $b_i = r \cdot w_i \bmod q$. The public $b_i$ look like a general, hard knapsack.
3. **Encrypt** bits $m_1 \ldots m_n$ as $c = \sum m_i b_i$. **Decrypt:** $c \cdot r^{-1} \bmod q = \sum m_i w_i$ (exact, since $q$ exceeds all sums), then solve greedily.

Appeal: encryption is just additions — far faster than RSA's exponentiations. Security argument: subset sum is NP-complete.

## Why the security argument was wrong (the enduring lesson)

**NP-completeness is a worst-case notion; a trapdoor forces the published instance into a special easy class.** The disguise (one modular multiplication) turned out to be strippable:

- **Shamir 1982/84** (FOCS 1982; IEEE IT 1984): broke basic Merkle–Hellman in polynomial time. Key insight: *any* pair $(u, m)$ making $u \cdot b_i \bmod m$ superincreasing decrypts everything — and finding one reduces to fixed-dimension integer programming (Lenstra's algorithm) via simultaneous Diophantine approximation.
- **Adleman 1983**: lattice reformulation, broke the Graham–Shamir variant.
- **Brickell 1984** ("Breaking Iterated Knapsacks," CRYPTO '84): killed the *iterated* multi-disguise variants via lattice basis reduction.
- **Generic low-density attacks** (Brickell; Lagarias–Odlyzko 1985; CJLOSS 1992) don't even bother with the trapdoor — they solve the underlying subset sum instance directly whenever density < 0.94. MH-style parameters sit near density 0.5: inside the kill zone. See [[Low-Density Attacks and LLL]].

By ~1990 essentially every proposed knapsack encryption scheme was dead (Odlyzko's survey "The Rise and Fall of Knapsack Cryptosystems," 1990 — [PDF](https://www-users.cse.umn.edu/~odlyzko/doc/arch/knapsack.survey.pdf)). The longest survivor, **Chor–Rivest** (1988, finite-field construction, deliberately high density), fell to Vaudenay's algebraic attack at CRYPTO '98.

## The takeaways that outlived the schemes

1. **"Based on an NP-complete problem" ≠ secure.** The canonical cautionary tale, cited in every cryptography course since.
2. Worst-case vs **average-case** hardness became a first-class distinction — leading to [[Density and the Hardest Instances]] and eventually to lattice cryptography's worst-case-to-average-case reductions ([[Subset Sum in Modern Cryptography]]).
3. The *attacks* seeded two research programs that outgrew cryptography: LLL-based cryptanalysis, and (later) the representation technique ([[Average-Case Exponential Algorithms - The Representation Technique]]).

## Related

- [[Subset Sum Problem]]
- [[Low-Density Attacks and LLL]]
- [[Subset Sum in Modern Cryptography]]
