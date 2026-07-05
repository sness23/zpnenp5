---
tags: [subset-sum, np-complete, pedagogy, survey]
---

# Survey: Which Reduction Does Each Textbook Use?

"The" NP-completeness proof of subset sum is a family of proofs. Every one is the same idea — *characteristic vectors as digits in a carry-free base, with a target forcing coverage* — but sources differ in starting problem and encoding. Cross-verified survey:

| Source | Route | Encoding details |
|---|---|---|
| **Karp 1972** (the original) | Exact Cover → Knapsack (=SS) | base $m{+}1$, all-ones target — [[Karp's Original Proof - Exact Cover to Knapsack]] |
| **Garey & Johnson 1979** | 3SAT → 3DM → **Partition** (pp. 96–105) | binary *zones* of $\lceil\log_2(m{+}1)\rceil$ bits + 2 pads — [[3-Dimensional Matching to Partition]] |
| **CLR 1st ed. (1990)** §36.5.5 | **Vertex Cover** → SS | base 4, incidence matrix, target $k\cdot4^E + \sum 2\cdot4^i$ — [[Vertex Cover to Subset Sum]] |
| **CLRS 2nd/3rd ed.** §34.5.5 | **3-CNF-SAT** → SS (one step) | base 10; clause target digit **4**, slacks $\{1,2\}$ |
| **Sipser** 2nd/3rd ed. §7.5 (Thm ~7.56) | **3SAT** → SS (one step) | base 10; clause target digit **3**, slacks $\{1,1\}$ — [[3SAT to Subset Sum - The Standard Reduction]] |
| **Kleinberg–Tardos** §8.8 | **3DM** → SS | base $m{+}1$, $3n$ digits, all-ones target (Karp's construction for triples) |
| **Dasgupta–Papadimitriou–Vazirani** Ch. 8 | 3SAT → 3DM → **ZOE** → SS | 0/1-matrix columns read as base-$(n{+}1)$ integers, all-ones target |
| **Erickson**, *Algorithms* Ch. 12 | 3SAT → IndSet → **VC** → SS | base 4 (as CLR 1e) |
| Cornell (Tardos), MIT 6.046J, UMass 611, CMU 15-451 notes | 3SAT → SS | Sipser-style, written as powers of 10 |

Notable details, verified against primary sources:

- **The CLRS "contradiction" is an edition difference.** The 1st edition (Cormen–Leiserson–Rivest 1990) used Vertex Cover in modified base 4; the 2nd (2001) and 3rd (2009) editions switched to the 3-CNF-SAT digit table. Lecture notes citing "CLRS" can mean either.
- **Sipser vs CLRS variant:** identical construction except the clause column target (3 vs 4) and slack values ($\{1,1\}$ vs $\{1,2\}$). Max column sum 5 vs 6 — either way $< 10$, so decimal is safely carry-free. Any base ≥ 6 (resp. ≥ 7) works; base 10 is for human readability.
- **Kleinberg–Tardos's 3DM → SS is literally Karp's Exact Cover construction** restricted to triples: one number per triple with three 1-digits, all-ones target, base $m+1$.
- **A one-step reduction from One-in-Three-3SAT would be even cleaner** (clause target 1, *no slack needed*) but doesn't appear in standard texts — plausible folklore, not canon.
- **No textbook proves it directly from Turing machines.** See [[Why There Is No Direct Proof - Reductions All the Way Down]].

## Which one should you learn?

1. **Sipser's** — cleanest one-step version; internalize the two column mechanisms (exactly-one, at-least-one-with-slack).
2. **Karp's** — for history and for seeing the naked idea (all-ones target, one mechanism only).
3. **G&J's** — to understand why *Partition* (not subset sum) became the standard reduction *source* in scheduling/packing, and to meet zones/strong-vs-weak.

## Related

- [[Formalized Proofs of NP-Completeness]] — which routes got machine-checked
- [[NP-Completeness]]
