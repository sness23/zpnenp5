---
tags: [subset-sum, algorithms, dynamic-programming]
aliases: [Bellman DP, Subset Sum DP]
---

# Bellman's Dynamic Programming Algorithm

The classic $O(n \cdot t)$ pseudo-polynomial algorithm, due to Richard Bellman (1957, *Dynamic Programming* — the same book that named the field).

## The algorithm

Maintain the set of **reachable sums** $R_i = \{\text{all subset sums of } a_1, \ldots, a_i\} \cap [0, t]$:

$$R_0 = \{0\}, \qquad R_i = R_{i-1} \cup (R_{i-1} + a_i)$$

Answer: is $t \in R_n$?

As a bitset: `reach = 1; for a in S: reach |= reach << a; return bool(reach >> t & 1)` — $n$ shift-or passes over a $t$-bit vector, $O(nt)$ time, $O(t)$ space (word-parallelism gives $O(nt/w)$ in practice).

```python
def subset_sum(S, t):
    reach = 1            # bit i set  <=>  sum i reachable
    for a in S:
        reach |= reach << a
        reach &= (1 << (t + 1)) - 1   # truncate above t
    return (reach >> t) & 1 == 1
```

Recovering the actual subset: store for each newly reached sum which element created it, then walk back — same asymptotics.

## Why this doesn't contradict NP-completeness

$t$ enters the running time by **value**, but enters the input size as $\log_2 t$ bits. On the hard instances produced by [[3SAT to Subset Sum - The Standard Reduction]], $t \approx 10^{\ell+k}$, so $O(nt)$ is astronomically exponential. Full discussion: [[Weak vs Strong NP-Completeness]].

## How far can you push $O(nt)$?

This bound stood untouched from 1957 until 2017, then fell quickly:

| Year | Bound | Who |
|---|---|---|
| 1957 | $O(nt)$ | Bellman |
| 2017 | $\tilde O(\sqrt{n}\, t)$ deterministic | Koiliaris–Xu |
| 2017 | $\tilde O(n + t)$ randomized | Bringmann |
| 2019 | $\tilde O(n + t)$ simpler (generating functions mod random prime) | Jin–Wu |
| 2024 | $\tilde O(n + \sqrt{wt})$ randomized | Chen–Lian–Mao–Zhang |
| 2026 | $\tilde O(t)$ **deterministic** | Chan |

Details and the matching conditional lower bounds: [[Near-Linear Pseudo-Polynomial Algorithms]], [[SETH Lower Bounds for Subset Sum]].

## Related

- [[Subset Sum Problem]]
- [[Meet in the Middle]] — the complementary regime (small $n$, huge $t$)
