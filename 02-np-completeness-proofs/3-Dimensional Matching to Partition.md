---
tags: [subset-sum, partition, np-complete, reduction, garey-johnson]
aliases: [3DM to Partition, Garey-Johnson Partition Proof]
---

# 3-Dimensional Matching → Partition (Garey & Johnson)

The route in **Garey & Johnson, *Computers and Intractability* (1979), pp. 96–105** — their worked showcase proof for PARTITION, one of their "six basic NP-complete problems" (with 3SAT, 3DM, Vertex Cover, Clique, Hamiltonian Circuit). Chain: SAT → 3SAT → 3DM → PARTITION.

## 3-Dimensional Matching

> Given disjoint sets $W, X, Y$ each of size $q$ and a set $M \subseteq W \times X \times Y$ of $m$ triples: is there a subset of $q$ triples covering every element exactly once? (The tripartite version of Exact Cover; "3D marriage problem.")

## Step 1: triples → numbers (bit-zone encoding)

Give each element of $W \cup X \cup Y$ a **zone** of $p = \lceil \log_2(m+1) \rceil$ bits inside one long binary number ($3q$ zones total). The number for triple $(w_i, x_j, y_k)$ has a 1 at the low-order bit of its three elements' zones, zeros elsewhere.

**No-carry:** a zone accumulates at most $m < 2^p$ from all triples, so zones never overflow into neighbors. Bit-zones in base 2 = digits in base $2^p$ — this is [[Karp's Original Proof - Exact Cover to Knapsack]] wearing binary clothes.

A subfamily of triples sums to the target $B$ (a 1 in every zone) **iff** it is a perfect matching. Note this intermediate statement is literally *subset sum*.

## Step 2: subset sum → Partition (padding)

Let $\Sigma$ = sum of all triple-numbers. Add two pad numbers:

$$b_1 = 2\Sigma - B, \qquad b_2 = \Sigma + B$$

New total $4\Sigma$; each side of a perfect partition must be $2\Sigma$; since $b_1 + b_2 = 3\Sigma > 2\Sigma$ they must separate; the side holding $b_1$ needs triple-numbers summing to exactly $B$ — a perfect matching. (Same gadget as [[Subset Sum to Partition]].)

## Why G&J's choice matters pedagogically

Garey & Johnson deliberately made PARTITION a **basic source problem**: countless scheduling/packing hardness proofs in their appendix start "reduce from PARTITION." Proving it via 3DM (rather than via subset sum from 3SAT) let them showcase the two big techniques — *local replacement* and *component design* — in one worked example.

**Catalog entries** (their Appendix A3, "Sets and Partitions"): 3DM = [SP1], Exact Cover by 3-Sets = [SP2], PARTITION = [SP12], **SUBSET SUM = [SP13]**, 3-PARTITION = [SP15]; the value/weight KNAPSACK = [MP9].

## Contrast: 3-PARTITION and strong hardness

In the same book, **3-PARTITION** (split $3m$ numbers into $m$ equal-sum triples) is shown **strongly** NP-complete — hard even with polynomially bounded numbers. That's the source you must use when a target problem needs hardness with small numbers; PARTITION/subset sum can never provide it ([[Weak vs Strong NP-Completeness]]).

## Related

- [[Partition Problem]]
- [[Survey - Which Reduction Does Each Textbook Use]]

## Sources

- Garey & Johnson, *Computers and Intractability*, Freeman 1979, pp. 96–105 (ISBN 0-7167-1045-5).
- Kleinberg–Tardos §8.8 gives the base-$(m{+}1)$ digit version of 3DM → Subset Sum (per Kingsford's slides: [PDF](https://www.cs.cmu.edu/~ckingsf/bioinfo-lectures/3dm.pdf)).
