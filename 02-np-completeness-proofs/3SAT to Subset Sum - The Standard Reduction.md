---
tags: [subset-sum, np-complete, reduction, 3sat]
aliases: [3SAT to Subset Sum]
---

# 3SAT → Subset Sum: The Standard Reduction

The reduction taught in Sipser (*Introduction to the Theory of Computation*, Thm 7.56) and CLRS (*Introduction to Algorithms*, §34.5.5). This is the proof most people mean by "the" NP-completeness proof of subset sum. For the original 1972 proof see [[Karp's Original Proof - Exact Cover to Knapsack]].

## Setup

Given a 3CNF formula $\phi$ with variables $x_1, \ldots, x_\ell$ and clauses $c_1, \ldots, c_k$, we construct a set of numbers $S$ and target $t$ such that

$$\phi \text{ satisfiable} \iff \text{some subset of } S \text{ sums to } t.$$

## The construction: numbers as digit tables

Every number has $\ell + k$ **decimal digits**: one digit position per variable, then one per clause. Think of each digit position as an independent constraint slot — the entire trick is that base 10 is large enough that **no carries can ever occur**, so positions never interact.

**For each variable $x_i$, two numbers:**
- $y_i$ ("set $x_i$ true"): digit 1 in position $x_i$, and digit 1 in position $c_j$ for every clause $c_j$ that contains the literal $x_i$.
- $z_i$ ("set $x_i$ false"): digit 1 in position $x_i$, and digit 1 in position $c_j$ for every clause $c_j$ that contains the literal $\lnot x_i$.

**For each clause $c_j$, two slack numbers:**
- $g_j$ and $h_j$: digit 1 in position $c_j$, zero elsewhere.

**Target $t$:** digit 1 in every variable position, digit **3** in every clause position.

(CLRS variant: slacks worth 1 and 2 per clause, clause target 4. Same idea.)

## Why it works

**No carries.** A variable column receives at most 2 ones ($y_i$, $z_i$); a clause column at most $3 + 2 = 5$ ones (three literals + two slacks). All column sums $< 10$, so decimal addition is just independent per-column counting. This is the soundness linchpin.

**(⇒) Satisfiable → subset exists.** Given a satisfying assignment, pick $y_i$ if $x_i$ = true, else $z_i$. Every variable column now sums to exactly 1 ✓. Every clause column sums to 1, 2, or 3 (the number of true literals — at least 1 because the assignment satisfies the clause). Add slack numbers to top each clause column up to 3: two slacks if one literal is true, one slack if two, none if three ✓.

**(⇐) Subset exists → satisfiable.** Take any subset summing to $t$:
- Variable column $i$ must sum to 1, so **exactly one** of $y_i, z_i$ was chosen — the subset encodes a well-defined assignment.
- Clause column $j$ must sum to 3, but slacks contribute at most 2 — so **at least one** chosen variable-number puts a 1 there, i.e., at least one literal of $c_j$ is true. Every clause is satisfied. ∎

**Polynomial time.** We emit $2\ell + 2k$ numbers of $\ell + k$ digits each: $O((\ell+k)^2)$ digits total.

## The two gadget ideas worth internalizing

1. **Variable columns force a choice** — "digit must be 1, only two numbers touch it" ≙ *exactly-one* constraint ≙ truth assignment.
2. **Clause columns with bounded slack force coverage** — "digit must be 3, free slack only reaches 2" ≙ *at-least-one* constraint ≙ clause satisfaction.

Digits-as-parallel-constraints is the recurring motif of all numeric NP-hardness proofs, including Karp's original (base $d$ instead of 10) and the reductions *from* subset sum ([[Subset Sum to Partition]]).

## Where the exponential magnitude hides

The numbers have $\ell + k$ digits, so they're of size $\approx 10^{\ell+k}$ — **exponential in magnitude, polynomial in bit-length**. This is necessary: instances with small magnitudes are easy by [[Bellman's Dynamic Programming Algorithm]]. The reduction concentrates all hardness into the number values, which is exactly why subset sum is only *weakly* NP-complete — see [[Weak vs Strong NP-Completeness]].

## Full worked example

See [[Worked Example - 3SAT to Subset Sum]] for a complete 3-variable, 2-clause instance with the digit table and a verified solution.

## Related

- [[Subset Sum is in NP]] — the other half of NP-completeness
- [[Why There Is No Direct Proof - Reductions All the Way Down]]
- [[Survey - Which Reduction Does Each Textbook Use]]
