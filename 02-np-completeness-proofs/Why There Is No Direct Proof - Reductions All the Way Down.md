---
tags: [subset-sum, np-complete, proofs, key-insight]
---

# Why There Is No "Direct" Proof — Reductions All the Way Down

> The question that started this vault: *"I think we only have the 3SAT reducibility proof or something, and not a direct proof?"*

## Short answer

Correct — and this is not a gap in the literature, it's the **structure of NP-completeness itself**. There is exactly **one** "direct" NP-hardness proof in all of complexity theory: the [[Cook-Levin Theorem]] for SAT. Every other NP-completeness proof, for every problem ever, is a reduction chain rooted there. Subset sum is no exception, and no "reduction-free" proof of its NP-hardness exists or is expected.

## Why direct proofs are essentially unique to SAT

NP-hardness means: *every* language in NP maps to your problem. The only handle you have on "every language in NP" is the definition — a nondeterministic Turing machine running in polynomial time. So a direct proof must encode **arbitrary TM computations** into your problem's instances.

SAT is uniquely suited to this because Boolean logic natively expresses the local consistency conditions of a computation tableau ("cell state at time $t+1$ follows from time $t$"). Cook's proof is exactly that encoding.

## Could you write a direct proof for subset sum?

**In principle, yes.** Nothing forbids encoding a TM tableau *directly* into digits of large integers — the digit arithmetic of subset sum can simulate the same local constraints (the [[3SAT to Subset Sum - The Standard Reduction]] shows digits can express "exactly one of these" and "at least one of these"). You would effectively be composing Cook–Levin with the 3SAT→SubsetSum digit gadgetry into a single monolithic construction and never mentioning formulas.

**In practice, nobody publishes this**, for good reasons:

1. It would be strictly longer and harder to verify than the two-step version, with no new insight — the composition *is* the direct proof.
2. Modularity is the whole point: reductions compose, so the community maintains a **library** of hard problems ([[Karp's 21 Problems]] was the founding catalog) rather than re-deriving from Turing machines each time.
3. A "direct" proof would obscure the actual location of subset sum's hardness — which the reduction makes visible: hardness comes from **exponentially large numbers encoding combinatorial choices in separate digit positions** (see [[Weak vs Strong NP-Completeness]]).

So the honest phrasing: a direct proof exists *implicitly* (unfold the reductions), but the mathematical culture treats the reduction chain as the canonical proof — and rightly so.

## What "the proofs that are out there" actually are

There are **several genuinely different reductions** to subset sum, not just one. Different textbooks pick different routes:

| Route | Where it appears | Note |
|---|---|---|
| EXACT COVER → KNAPSACK | Karp 1972 (the original) | [[Karp's Original Proof - Exact Cover to Knapsack]] |
| 3SAT → SUBSET-SUM | Sipser, CLRS (the modern standard) | [[3SAT to Subset Sum - The Standard Reduction]] |
| 3DM → PARTITION | Garey & Johnson 1979 | [[3-Dimensional Matching to Partition]] |
| VERTEX COVER → SUBSET SUM | some texts/lecture notes | [[Vertex Cover to Subset Sum]] |

All are catalogued in [[Survey - Which Reduction Does Each Textbook Use]], and machine-checked versions are covered in [[Formalized Proofs of NP-Completeness]].

## The right mental model

```
                 Cook–Levin (the only "direct" proof)
                          │
      "computation is locally checkable" → SAT
                          │
              clause splitting → 3SAT
                          │
   "digits are independent constraint slots" → SUBSET-SUM
```

Each arrow preserves hardness; each arrow is where one *idea* lives. Understanding subset sum's NP-completeness = understanding the bottom arrow + trusting the chain above it.

## Related

- [[NP-Completeness]]
- [[Cook-Levin Theorem]]
- [[Polynomial-Time Reduction]]
