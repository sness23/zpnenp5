---
tags: [subset-sum, partition, reduction]
---

# Subset Sum → Partition

The textbook example of subset sum acting as the *source* of a reduction (see [[Reductions From Subset Sum]]), and a beautiful two-line proof.

## The reduction

Given a subset sum instance $(S = \{a_1, \ldots, a_n\},\, t)$ with total sum $\Sigma = \sum a_i$ (assume $t \le \Sigma$, else trivially "no"), build a [[Partition Problem]] instance:

$$S' = S \cup \{\,2\Sigma - t,\; \Sigma + t\,\}$$

New total: $\Sigma + (2\Sigma - t) + (\Sigma + t) = 4\Sigma$, so Partition asks for two sides of $2\Sigma$ each.

## Correctness

**(⇒)** If $A \subseteq S$ sums to $t$, then $A \cup \{2\Sigma - t\}$ sums to $2\Sigma$ — a perfect partition. ✓

**(⇐)** In any perfect partition, the two padding numbers **cannot be on the same side**: $(2\Sigma - t) + (\Sigma + t) = 3\Sigma > 2\Sigma$. So the side containing $2\Sigma - t$ has original elements summing to $2\Sigma - (2\Sigma - t) = t$ — a subset sum solution. ✓

Both padding numbers are computable in polynomial time. ∎

## The design idea

The two pads are chosen so that (a) they must separate, and (b) each side's "remaining budget" for original numbers is exactly $t$ and $\Sigma - t$ respectively. This *budget-shaping by forced separation* recurs throughout scheduling and packing reductions.

## Chain position

$$\mathrm{3SAT} \le_p \mathrm{SUBSET\text{-}SUM} \le_p \mathrm{PARTITION} \le_p \text{Bin Packing, } P2\|C_{\max}, \ldots$$

Karp 1972 did KNAPSACK → PARTITION similarly (his PARTITION also fed MAX-CUT). See [[Karp's 21 Problems]].

## Related

- [[Subset Sum Problem]]
- [[Partition Problem]]
- [[Reductions From Subset Sum]]
