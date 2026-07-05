---
tags: [subset-sum, np-complete, reduction, history, karp]
aliases: [Exact Cover to Knapsack, Karp's Knapsack Proof]
---

# Karp's Original Proof: Exact Cover → Knapsack (1972)

The *first* NP-completeness proof for subset sum, from Karp's "Reducibility Among Combinatorial Problems" (1972), p. 100. Verified against the paper facsimile ([PDF](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/Karp.pdf)).

## Karp's problem #18: KNAPSACK

> **Input:** $(a_1, a_2, \ldots, a_r, b) \in \mathbb{Z}^{r+1}$.
> **Property:** $\sum_j a_j x_j = b$ has a 0–1 solution.

This is **exactly modern subset sum** — not the weight/value optimization knapsack, despite the name. His chain (Figure 1 of the paper):

$$\text{SAT} \to \text{3SAT} \to \text{CHROMATIC NUMBER} \to \text{EXACT COVER} \to \text{KNAPSACK}$$

with KNAPSACK then feeding SEQUENCING and PARTITION → MAX CUT ([[Karp's 21 Problems]]).

## The source problem: EXACT COVER (#14)

> Given a family $\{S_1, \ldots, S_m\}$ of subsets of a universe $\{u_1, \ldots, u_t\}$: is there a subfamily of **pairwise disjoint** sets whose union is the whole universe?

## The reduction

Encode each set as its **characteristic vector, read as a numeral in base $d = m + 1$**:

$$a_j = \sum_{i=1}^{t} \epsilon_{ji}\, d^{\,i-1}, \qquad \epsilon_{ji} = \begin{cases} 1 & u_i \in S_j \\ 0 & \text{else}\end{cases}$$

Target: the **all-ones numeral**

$$b = \frac{d^{\,t} - 1}{d - 1} = \underbrace{11\cdots1}_{t \text{ ones}} \text{ (base } d\text{)}$$

## Why it works (the no-carry argument, 1972 edition)

Each digit column receives at most $m = d - 1$ contributions of 1 — one per set — so **no column sum can ever reach $d$: no carries.** Therefore a subfamily sums to the all-ones target iff it puts *exactly one* 1 in every column: the chosen sets are pairwise disjoint (no column gets 2+) and cover every element (no column gets 0). That is precisely an exact cover. ∎

## Why this construction is the ancestor of everything

Every later reduction to subset sum is this same idea with different dressing:

| Descendant | What changed |
|---|---|
| [[3SAT to Subset Sum - The Standard Reduction]] (Sipser/CLRS) | base 10; columns split into "exactly-one" (variables) and "at-least-one with slack" (clauses) |
| [[Vertex Cover to Subset Sum]] (CLR 1st ed., Erickson, Trevisan) | base 4; incidence matrix of a graph; target digit 2 per edge |
| Kleinberg–Tardos 3DM → Subset Sum | *literally Karp's construction* specialized to triples: base $m+1$, all-ones target |
| [[3-Dimensional Matching to Partition]] (Garey–Johnson) | binary with $\lceil \log_2(m{+}1) \rceil$-bit *zones* instead of base-$(m{+}1)$ digits — same thing |
| DPV's ZOE → Subset Sum | matrix columns as base-$(n{+}1)$ integers, all-ones target |

**The unifying motif:** *characteristic vectors as digits in a base too large to carry, all-ones target forcing exact coverage.* Master this once and every proof in the family is a corollary. See [[Survey - Which Reduction Does Each Textbook Use]].

## Karp's onward step: KNAPSACK → PARTITION

Add two elements: $c_{r+1} = b + 1$ and $c_{r+2} = (\sum_i a_i) + 1 - b$. Total becomes $2\sum a_i + 2$; the two pads exceed half, so they separate, forcing one side to draw exactly $b$ from the $a_i$'s. (Same budget-shaping gadget as the modern [[Subset Sum to Partition]].)

## Related

- [[Karp's 21 Problems]]
- [[Why There Is No Direct Proof - Reductions All the Way Down]]

## Source

Karp, R. M. (1972). "Reducibility Among Combinatorial Problems." In *Complexity of Computer Computations*, Plenum Press, pp. 85–103. Facsimile: [cs.umd.edu PDF](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/Karp.pdf); reprinted with retrospective in *50 Years of Integer Programming 1958–2008*, Springer 2010.
