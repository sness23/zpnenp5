---
tags: [subset-sum, np, proofs]
---

# Subset Sum is in NP

The easy half of NP-completeness ([[NP-Completeness]] = membership + hardness), but worth doing carefully once, because the bit-length bookkeeping here is exactly what matters later for [[Weak vs Strong NP-Completeness]].

## The certificate

For a yes-instance $(S, t)$, the certificate is the subset $S' \subseteq S$ itself (as a list of indices).

**Verifier:** given $(S, t)$ and candidate $S'$:
1. Check $S'$ is a set of valid, distinct indices into $S$ — $O(n)$.
2. Sum the selected numbers and compare to $t$.

## The polynomial-time check, carefully

Let the input size be $m = \sum_i (\text{bits of } a_i) + \text{bits of } t$. Adding $n$ numbers of at most $b$ bits each costs $O(n \cdot b) \le O(m^2)$ bit operations, and the running sum never exceeds $n \cdot 2^b$, i.e., stays within $b + \log n$ bits. Comparison with $t$ is linear. Total: polynomial in the **binary encoding length** — which is the correct measure. (Under unary encoding the problem is in P outright; see [[Weak vs Strong NP-Completeness]].)

## Why this direction is never the interesting one

Certificate + polynomial verifier is the definition of NP, and for subset sum the solution literally *is* a short certificate. Contrast with problems like "is this number composite with smallest factor $> k$" where certificates take thought. The entire difficulty of subset sum's NP-completeness lives in the hardness half: [[3SAT to Subset Sum - The Standard Reduction]] / [[Karp's Original Proof - Exact Cover to Knapsack]].

## Related

- [[Subset Sum Problem]]
- [[NP-Completeness]]
