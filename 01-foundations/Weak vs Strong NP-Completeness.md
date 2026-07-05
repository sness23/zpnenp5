---
tags: [complexity, subset-sum, pseudo-polynomial, key-insight]
aliases: [Weak NP-Completeness, Strong NP-Completeness, Pseudo-Polynomial Time]
---

# Weak vs Strong NP-Completeness

The single most important nuance about subset sum's hardness: **it is NP-complete, yet solvable in polynomial time when the numbers are small.** These coexist without contradiction.

## Pseudo-polynomial time

[[Bellman's Dynamic Programming Algorithm]] solves subset sum in $O(n \cdot t)$ time. Why isn't that polynomial? Because the input encodes $t$ in **binary** using $\log_2 t$ bits: an instance of total size $m$ can have $t \approx 2^m$, making $O(n \cdot t)$ **exponential in the input size**. An algorithm polynomial in $n$ and the *magnitudes* (rather than bit-lengths) is called **pseudo-polynomial** (terminology from Garey & Johnson 1979).

Equivalently: subset sum in **unary encoding** is in P. Its hardness is an artifact — a real one — of binary's ability to write huge numbers compactly.

## The definitions

- A problem is **weakly NP-complete** if it's NP-complete but admits a pseudo-polynomial algorithm. *Subset sum, Partition, Knapsack* are the canonical examples.
- A problem is **strongly NP-complete** if it remains NP-complete even when all numbers in the input are bounded by a polynomial in the input length. *3-Partition, Bin Packing, TSP* are canonical examples. Strongly NP-complete problems have **no pseudo-polynomial algorithm unless P = NP**.

## Where the reduction hides the hardness

Look at what [[3SAT to Subset Sum - The Standard Reduction]] produces: numbers with $\ell + k$ digits — **magnitudes exponential in the formula size**. It must be so: if any NP-hardness reduction produced numbers of polynomial magnitude, running Bellman's DP on its output would decide 3SAT in polynomial time, proving P = NP. The hardness of subset sum is therefore *precisely* the hardness of doing arithmetic-free combinatorial selection over exponentially wide digit-space.

Consequences worth internalizing:

1. **Hard instances need big numbers.** With $t = \text{poly}(n)$, subset sum is easy. Hard instances have $\Omega(n)$-bit numbers — see [[Density and the Hardest Instances]] for the precise "density ≈ 1" picture from cryptography.
2. **FPTAS exists.** Weak NP-completeness typically permits arbitrarily good approximation — see [[Approximation - FPTAS for Subset Sum]]. Strongly NP-complete problems (like 3-Partition) can't have an FPTAS unless P=NP.
3. **Fine-grained question.** Since $O(nt)$ is achievable, the modern battle is over the exact exponents: can you beat $O(n+t)$? Can you beat $O^*(2^{n/2})$? See [[SETH Lower Bounds for Subset Sum]] and [[Near-Linear Pseudo-Polynomial Algorithms]].

## Garey–Johnson's number problem lens

Garey & Johnson formalize: for a "number problem" $\Pi$ and polynomial $p$, let $\Pi_p$ be $\Pi$ restricted to instances where the max number is $\le p(\text{length})$. $\Pi$ is strongly NP-complete iff some $\Pi_p$ is NP-complete. For subset sum every $\Pi_p$ is in P (via DP) — so subset sum is *provably not* strongly NP-complete (unconditionally, as a statement about restrictions; showing it strongly NP-complete would prove P=NP).

## Related

- [[Subset Sum Problem]]
- [[Bellman's Dynamic Programming Algorithm]]
- [[Partition Problem]] — weakly NP-complete sibling
- [[Why There Is No Direct Proof - Reductions All the Way Down]]
