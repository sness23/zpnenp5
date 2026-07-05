---
tags: [complexity, reductions, definition]
aliases: [Karp reduction, many-one reduction]
---

# Polynomial-Time Reduction

A **polynomial-time many-one reduction** (Karp reduction) from problem $A$ to problem $B$, written $A \leq_p B$, is a polynomial-time computable function $f$ such that for every instance $x$:

$$x \in A \iff f(x) \in B$$

Intuition: "$B$ is at least as hard as $A$" — if you could solve $B$ fast, you could solve $A$ fast by translating.

## The two directions you must always check

Every correct reduction proof has three parts, and the most common student error is skipping one:

1. **$f$ runs in polynomial time** (and hence $|f(x)|$ is polynomial in $|x|$).
2. **Completeness (⇒):** if $x$ is a yes-instance of $A$, then $f(x)$ is a yes-instance of $B$.
3. **Soundness (⇐):** if $f(x)$ is a yes-instance of $B$, then $x$ was a yes-instance of $A$. Usually the harder direction — you must show the target problem's solutions can't "cheat" the gadgets.

In the [[3SAT to Subset Sum - The Standard Reduction]], soundness is exactly the argument that *no carrying between digits* is possible, so a subset hitting the target must decode to a legal, satisfying assignment.

## Direction confusion (the classic trap)

To prove $B$ is NP-hard you reduce **from** a known hard problem **to** $B$:
$$\text{KNOWN-HARD} \leq_p B$$

Reducing subset sum *to* 3SAT would prove nothing about subset sum's hardness (it only re-confirms subset sum ∈ NP, since SAT can express any NP problem).

## Size and magnitude matter for subset sum

For numeric problems the reduction's *output encoding* is subtle: the numbers produced by the 3SAT reduction have $\Theta(\ell + k)$ digits (polynomially many bits), so their **magnitudes are exponential** in the instance size. This is unavoidable and meaningful — if a reduction could produce polynomially *bounded* numbers, [[Bellman's Dynamic Programming Algorithm]] would solve them in polynomial time and P would equal NP. This is the heart of [[Weak vs Strong NP-Completeness]].

## Related

- [[NP-Completeness]]
- [[Cook-Levin Theorem]]
- [[Why There Is No Direct Proof - Reductions All the Way Down]]
