---
tags: [complexity, np-complete, definition]
---

# NP-Completeness

A decision problem $L$ is **NP-complete** if two things hold:

1. **Membership:** $L \in \mathsf{NP}$ — a "yes" answer has a certificate checkable in polynomial time.
2. **Hardness:** every problem $A \in \mathsf{NP}$ reduces to $L$ in polynomial time ($A \leq_p L$; see [[Polynomial-Time Reduction]]).

If only condition 2 holds, $L$ is **NP-hard** (it may be even harder than NP).

## The two-step recipe every proof follows

Nobody ever proves condition 2 directly for a new problem — you'd have to argue about *every* problem in NP at once. Only one proof in history does that: the [[Cook-Levin Theorem]], which shows SAT is NP-complete by encoding arbitrary polynomial-time Turing machine computations into Boolean formulas.

After Cook–Levin, hardness is inherited through reductions. To prove a new problem $L$ NP-complete:

1. Show $L \in \mathsf{NP}$ (usually one paragraph).
2. Pick a *known* NP-complete problem $K$ and build a polynomial-time reduction $K \leq_p L$.

Transitivity does the rest: $\forall A \in \mathsf{NP}: A \leq_p \mathrm{SAT} \leq_p \cdots \leq_p K \leq_p L$.

This is why the user-facing question "is there a *direct* proof for subset sum, or only the 3SAT reduction?" has a structural answer — see [[Why There Is No Direct Proof - Reductions All the Way Down]].

## Karp reductions vs Cook reductions

- **Karp (many-one) reduction:** a function $f$ mapping instances of $A$ to instances of $L$ with $x \in A \iff f(x) \in L$. This is the standard for NP-completeness.
- **Cook (Turing) reduction:** solve $A$ using an oracle for $L$, polynomially many calls. Strictly more powerful; NP-completeness under Cook reductions would blur NP with coNP, so Karp reductions are the convention.

All the subset sum proofs in this vault are Karp reductions.

## The family tree

```
Every problem in NP
        │  (Cook–Levin, 1971)
        ▼
       SAT
        │
       3SAT ──────────────┐
        │                 │
   (many paths)      SUBSET-SUM   ← Sipser/CLRS textbook route
        │
   EXACT COVER
        │
    KNAPSACK (= subset sum)  ← Karp's original 1972 route
```

See [[Karp's 21 Problems]], [[3SAT to Subset Sum - The Standard Reduction]], [[Karp's Original Proof - Exact Cover to Knapsack]].

## Related

- [[P vs NP]]
- [[Weak vs Strong NP-Completeness]] — subset sum's special status
- [[Subset Sum is in NP]]
