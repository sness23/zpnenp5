---
tags: [subset-sum, np-complete, reduction]
---

# Vertex Cover → Subset Sum (the base-4 route)

The third classic route — used by **CLR 1st edition (1990, §36.5.5)**, **Jeff Erickson's *Algorithms*** (Ch. 12), and **Trevisan's** and **Wagner's** lecture notes. (The 2nd/3rd editions of CLRS replaced it with the 3-CNF-SAT table — see [[Survey - Which Reduction Does Each Textbook Use]].)

## Setup

Given graph $G$ with edges numbered $0, \ldots, E-1$ and target cover size $k$: build $(E+1)$-digit **base-4** numbers.

- **Vertex gadget** for each $v$: $\;a_v = 4^E + \sum_{i \in \delta(v)} 4^i$ — a leading 1, plus $v$'s row of the incidence matrix.
- **Edge slack** for each edge $i$: $\;b_i = 4^i$.
- **Target:** $\;T = k \cdot 4^E + \sum_{i=0}^{E-1} 2 \cdot 4^i$ — leading digit $k$, digit **2** in every edge position.

## Why it works

- **No carries:** each edge digit is touched by exactly **three** numbers (two endpoint gadgets + one slack), and $3 < 4$. (The leading digit may exceed 3 to reach $k$ — harmless in the highest position.)
- **Leading digit** forces exactly $k$ vertex gadgets chosen.
- **Edge digit = 2** forces at least one endpoint chosen: slack alone provides only 1. So chosen vertices form a vertex cover. Conversely, given a size-$k$ cover, pick its gadgets and add the slack for each edge covered only once.

Erickson's worked example: $V = \{u,v,w,x\}$, $k=2$, target $222222_4 = 2730$, cover $\{v,w\}$.

## The gadget pattern

Compare the digit roles across the three classic reductions:

| | column type | target digit | mechanism |
|---|---|---|---|
| 3SAT route | variable | 1 | exactly-one (choose polarity) |
| 3SAT route | clause | 3 (or 4) | at-least-one + bounded slack |
| **VC route** | count | $k$ | exactly-$k$ |
| **VC route** | edge | 2 | at-least-one-endpoint + slack 1 |
| Karp/3DM route | element | 1 | exactly-one (cover) |

Same grammar, different sentences — see [[Karp's Original Proof - Exact Cover to Knapsack]] for the unifying view.

## Related

- [[3SAT to Subset Sum - The Standard Reduction]]
- [[Survey - Which Reduction Does Each Textbook Use]]

## Sources

- Erickson, *Algorithms*, Ch. 12: [PDF](https://jeffe.cs.illinois.edu/teaching/algorithms/book/12-nphard.pdf)
- Trevisan, lecture notes: [PDF](https://lucatrevisan.github.io/30516/lecture17.pdf)
- Wagner, CS170 Notes 23 (2003): [PDF](https://people.eecs.berkeley.edu/~daw/teaching/cs170-s03/Notes/lecture23.pdf)
- Cormen–Leiserson–Rivest, 1st ed. (1990), §36.5.5.
