---
tags: [subset-sum, reduction, np-complete]
---

# Reductions FROM Subset Sum — Spreading the Hardness

Subset sum isn't just a destination for hardness proofs; it's one of the most-used **sources**, because "a pile of numbers must hit a target" embeds naturally into anything with budgets, capacities, or deadlines.

## The standard fan-out

| Target problem | Reduction sketch |
|---|---|
| [[Partition Problem]] | add two padding numbers $2\Sigma - t$ and $\Sigma + t$ — [[Subset Sum to Partition]] |
| **0/1 Knapsack** | subset sum *is* knapsack with value$_i$ = weight$_i$ = $a_i$, capacity and value target $t$ — hardness is immediate (a restriction, the cleanest kind of reduction) |
| **Bin Packing** (decision: 2 bins) | via Partition: items $a_i$, bin capacity $\Sigma/2$ |
| **Two-machine scheduling** $P2\|C_{\max}$ | via Partition: jobs with lengths $a_i$, makespan $\Sigma/2$ |
| **Pseudo-poly boundary cases** | subset sum is the go-to source when you want *weak* NP-hardness for a numeric problem, since it transfers pseudo-polynomial solvability's flavor along with hardness |

For **strong** NP-hardness (numbers polynomially bounded) you must start from **3-Partition** instead — a key practical rule of thumb from Garey & Johnson. See [[Weak vs Strong NP-Completeness]].

## Cryptographic descendants

The hardness of subset sum (at density ≈ 1) is itself the assumption underlying knapsack-style cryptography and modern constructions — see [[Merkle-Hellman Knapsack Cryptosystem]] and [[Subset Sum in Modern Cryptography]].

## Position in the family tree

```
3SAT ──► SUBSET-SUM ──► PARTITION ──► BIN PACKING (2 bins)
                │              └────► P2 || Cmax (scheduling)
                └──────► KNAPSACK (restriction)
```

## Related

- [[NP-Completeness]]
- [[Karp's 21 Problems]]
