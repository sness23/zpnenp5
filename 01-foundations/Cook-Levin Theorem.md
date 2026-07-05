---
tags: [complexity, np-complete, history]
aliases: [Cook's Theorem, Cook-Levin]
---

# Cook–Levin Theorem

**Statement:** SAT (Boolean satisfiability) is NP-complete.

Proved independently by **Stephen Cook** ("The Complexity of Theorem-Proving Procedures", STOC 1971) and **Leonid Levin** (in the USSR, published 1973, "Universal search problems").

## Why it's the only "direct" NP-hardness proof

This is the one theorem that proves hardness *from the definition of NP itself*, with no prior hard problem to lean on. The proof:

1. Take **any** language $L \in \mathsf{NP}$. By definition there's a nondeterministic Turing machine $M$ deciding $L$ in time $n^k$.
2. For an input $x$, consider the **computation tableau**: an $n^k \times n^k$ grid whose rows are the machine's configurations (tape contents, head position, state) at each time step.
3. Build a Boolean formula $\phi_x$ with variables meaning "cell $(i,j)$ contains symbol $s$", asserting:
   - the first row is the starting configuration on input $x$,
   - every row follows from the previous by one legal move (checkable by constant-size **2×3 window constraints**),
   - some row is an accepting configuration.
4. Then $\phi_x$ is satisfiable $\iff$ $M$ accepts $x$, and $\phi_x$ has polynomial size.

The magic: *local checkability of computation*. A Turing machine step only touches a constant-size neighborhood, so "this whole exponentially-branching computation accepts" compresses into polynomially many constant-size logical constraints.

## Everything else is inheritance

Every other NP-completeness proof — including every proof for [[Subset Sum Problem]] — is a [[Polynomial-Time Reduction]] chain that starts here:

$$\forall A \in \mathsf{NP}:\quad A \leq_p \mathrm{SAT} \leq_p \mathrm{3SAT} \leq_p \cdots \leq_p \mathrm{SUBSET\text{-}SUM}$$

See [[Why There Is No Direct Proof - Reductions All the Way Down]] for what a "direct" proof for subset sum would even mean, and whether anyone has written one.

## 3SAT

Cook's paper already essentially showed 3SAT (every clause exactly/at most 3 literals) stays NP-complete; the clause-splitting trick ($C = (l_1 \vee l_2 \vee l_3 \vee l_4) \rightsquigarrow (l_1 \vee l_2 \vee y)(\bar y \vee l_3 \vee l_4)$) converts any CNF. 3SAT is the workhorse starting point for most reductions, including [[3SAT to Subset Sum - The Standard Reduction]].

## Formalizations

The Cook–Levin theorem has been machine-checked in both Isabelle/HOL and Coq — see [[Formalized Proofs of NP-Completeness]].

## Related

- [[NP-Completeness]]
- [[Karp's 21 Problems]] — the 1972 explosion that followed
