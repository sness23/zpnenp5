---
tags: [subset-sum, partition, np-complete, definition]
aliases: [PARTITION, Number Partitioning]
---

# Partition Problem

> **Input:** positive integers $a_1, \ldots, a_n$ with total sum $\Sigma$.
> **Question:** can they be split into two subsets each summing to $\Sigma/2$?

Partition is the special case of [[Subset Sum Problem]] with $t = \Sigma/2$ — remarkably, the special case is just as hard.

## NP-completeness

- **From subset sum:** the padding reduction — see [[Subset Sum to Partition]]. One of Karp's original 21 ([[Karp's 21 Problems]]).
- **From 3-Dimensional Matching:** Garey & Johnson's route — see [[3-Dimensional Matching to Partition]].

Like subset sum, Partition is only **weakly** NP-complete ([[Weak vs Strong NP-Completeness]]); contrast with **3-Partition** (split $3m$ numbers into $m$ triples of equal sum), which is *strongly* NP-complete and a workhorse for scheduling/packing hardness proofs.

## "The easiest hard problem"

Brian Hayes' 2002 *American Scientist* essay called Partition exactly that: NP-complete, yet

- the greedy/Karmarkar–Karp differencing heuristic gets astonishingly close on random instances,
- random instances undergo a sharp **phase transition**: with $n$ numbers of $b$ bits each, instances flip from almost-surely-solvable to almost-surely-unsolvable around $b/n = 1$ (Borgs–Chayes–Pittel 2001 made this rigorous),
- the truly hard instances live only at the transition — see [[Phase Transitions and Average-Case Hardness]].

## Why Partition matters in this vault

1. It's the **minimal** NP-complete number problem — even less structure than subset sum (no separate target).
2. It's the launch point for hardness of scheduling ($P2 \| C_{\max}$), bin packing, and knapsack variants — [[Reductions From Subset Sum]].
3. Its approximability drove a 2020s research wave — see [[Approximation - FPTAS for Subset Sum]] for the recent near-optimal approximation results for Partition.

## Related

- [[Subset Sum Problem]]
- [[Subset Sum to Partition]]
- [[Weak vs Strong NP-Completeness]]
