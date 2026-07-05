---
tags: [complexity, history, np-complete]
aliases: [Karp 1972, Reducibility Among Combinatorial Problems]
---

# Karp's 21 Problems

Richard Karp, **"Reducibility Among Combinatorial Problems"** (1972, in *Complexity of Computer Computations*, Plenum Press). The paper that turned the [[Cook-Levin Theorem]] from a curiosity into a theory: 21 natural problems from operations research, graph theory, and logic, all shown NP-complete via an explicit reduction tree rooted at SAT.

## Why this paper matters for subset sum

Subset sum appears in it under the name **KNAPSACK**: given $(a_1, \ldots, a_r, b)$, is there a 0/1 vector $x$ with $\sum a_j x_j = b$? (What Karp calls KNAPSACK is exactly today's SUBSET-SUM; the modern "knapsack" with separate values came later.) Its NP-completeness proof — the *original* one — is a reduction from **EXACT COVER**, not from 3SAT: see [[Karp's Original Proof - Exact Cover to Knapsack]].

## The reduction tree (subset-sum-relevant branch)

```
SAT
 └─ SAT WITH AT MOST 3 LITERALS PER CLAUSE (3SAT)
     └─ CHROMATIC NUMBER
         └─ EXACT COVER
             └─ KNAPSACK  (= subset sum)
                 ├─ SEQUENCING  (scheduling)
                 └─ PARTITION
                     └─ MAX CUT
```

Two things worth noticing:

1. **The historical route is longer and stranger than the textbook route.** Nobody teaches SAT→3SAT→Chromatic Number→Exact Cover→Knapsack anymore; the direct [[3SAT to Subset Sum - The Standard Reduction]] came later as a pedagogical simplification. "The proof" of subset sum's NP-completeness has always been a *choice of path*, not a single canonical object — see [[Why There Is No Direct Proof - Reductions All the Way Down]].
2. **Subset sum is an interior node, not a leaf.** Karp immediately used KNAPSACK to prove SEQUENCING and PARTITION hard — the pattern continued by everyone since ([[Reductions From Subset Sum]]).

## The 21 (for reference)

SAT; 0-1 Integer Programming; Clique; Set Packing; Vertex (Node) Cover; Set Covering; Feedback Node Set; Feedback Arc Set; Directed Hamilton Circuit; Undirected Hamilton Circuit; 3SAT; Chromatic Number; Clique Cover; Exact Cover; Hitting Set; Steiner Tree; 3-Dimensional Matching; **Knapsack (= Subset Sum)**; Job Sequencing; **Partition**; Max Cut.

All 21 have now been machine-verified in Isabelle/HOL — see [[Formalized Proofs of NP-Completeness]].

## Related

- [[NP-Completeness]]
- [[Karp's Original Proof - Exact Cover to Knapsack]]
- [[Survey - Which Reduction Does Each Textbook Use]]
