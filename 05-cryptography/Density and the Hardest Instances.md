---
tags: [subset-sum, cryptography, average-case, key-insight]
aliases: [Subset Sum Density]
---

# Density and the Hardest Instances

One parameter organizes the entire practical-hardness landscape of subset sum:

$$d = \frac{n}{\log_2(\max_i a_i)} \qquad \text{(items per bit of weight)}$$

## The map

```
   d << 1  ───────────  d ≈ 1  ───────────  d >> 1
 (huge numbers)      (n-bit numbers)     (small numbers)
      │                    │                   │
 solutions unique     ~1 solution         solutions abundant
      │                    │                   │
 LATTICE ATTACKS      **HARDEST**         DYNAMIC PROGRAMMING
 poly-time for        best known:         poly-time once
 d < 0.9408           2^{0.283n}          magnitudes ≈ poly(n)
 (CJLOSS)             (heuristic)         (Bellman)
```

- **Low density** ($d < 0.9408$): almost all instances fall to lattice reduction — [[Low-Density Attacks and LLL]].
- **High density** ($d \gg 1$): weights are short, so $t$ is small relative to $n$ and [[Bellman's Dynamic Programming Algorithm]] (or, for truly dense inputs, the interval-structure theorems of [[Dense Subset Sum and Additive Combinatorics]]) takes over.
- **Density ≈ 1** ($n$ items of ≈ $n$ bits): a random instance has about one expected solution; neither flank's methods apply. Best known algorithms are exponential: $2^{n/2}$ worst-case, $2^{0.283n}$ heuristic — [[Average-Case Exponential Algorithms - The Representation Technique]].

⚠️ Same-word warning: "dense subset sum" in the *algorithms* literature (Bringmann–Wellnitz) means the right-hand easy regime; Austrin–Kaski–Koivisto–Nederlof's "Dense Subset Sum May Be the Hardest" (STACS 2016) is a *worst-case fine-grained* statement that density-≈1 instances are the bottleneck for beating $2^{n/2}$. Three literatures, one parameter.

## Why crypto lives at $d \approx 1$

A cryptographic subset sum must have (a) big enough numbers that DP fails, (b) high enough density that lattices fail, (c) near-unique solutions for decryption/binding. All three point to $n \approx \log_2 a_i$. This is where [[Subset Sum in Modern Cryptography]] parks its parameters — and precisely where [[Merkle-Hellman Knapsack Cryptosystem]] *couldn't* park (its trapdoor forced $d \approx 0.5$), which is why it died.

## The same point, seen by physicists

The statistical-mechanics community studies the reciprocal $\kappa = 1/d$ (bits per item) and finds a **sharp phase transition at $\kappa = 1$** — solutions go from exponentially many to none, and search cost peaks exactly there. Same point, third literature: [[Phase Transitions and Average-Case Hardness]].

## The big open question

No **worst-case-to-average-case reduction** is known for subset sum: nobody can prove "random density-1 instances are hard unless *all* instances are easy." Lattice problems famously *do* have such reductions (Ajtai) — which is why lattice crypto displaced knapsack crypto. Bridging this gap is a standing open problem — [[Open Problems in Subset Sum]].

## Related

- [[Weak vs Strong NP-Completeness]] — the worst-case counterpart of this picture
- [[SETH Lower Bounds for Subset Sum]]
