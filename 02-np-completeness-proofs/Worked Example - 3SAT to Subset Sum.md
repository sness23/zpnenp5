---
tags: [subset-sum, np-complete, reduction, example]
---

# Worked Example: 3SAT → Subset Sum

A complete, hand-checkable instance of [[3SAT to Subset Sum - The Standard Reduction]].

## The formula

$$\phi = \underbrace{(x_1 \vee x_2 \vee \lnot x_3)}_{c_1} \wedge \underbrace{(\lnot x_1 \vee \lnot x_2 \vee x_3)}_{c_2}$$

3 variables ($\ell = 3$), 2 clauses ($k = 2$) → every number has $3 + 2 = 5$ decimal digits, positions labeled $x_1\, x_2\, x_3 \,|\, c_1\, c_2$ from left to right.

## The digit table

Clause $c_1 = (x_1 \vee x_2 \vee \lnot x_3)$ hands its column-1s to $y_1, y_2, z_3$.
Clause $c_2 = (\lnot x_1 \vee \lnot x_2 \vee x_3)$ hands its column-1s to $z_1, z_2, y_3$.

| number | meaning | $x_1$ | $x_2$ | $x_3$ | $c_1$ | $c_2$ | value |
|---|---|---|---|---|---|---|---|
| $y_1$ | $x_1 := $ true | 1 | 0 | 0 | 1 | 0 | 10010 |
| $z_1$ | $x_1 := $ false | 1 | 0 | 0 | 0 | 1 | 10001 |
| $y_2$ | $x_2 := $ true | 0 | 1 | 0 | 1 | 0 | 1010 |
| $z_2$ | $x_2 := $ false | 0 | 1 | 0 | 0 | 1 | 1001 |
| $y_3$ | $x_3 := $ true | 0 | 0 | 1 | 0 | 1 | 101 |
| $z_3$ | $x_3 := $ false | 0 | 0 | 1 | 1 | 0 | 110 |
| $g_1$ | slack for $c_1$ | 0 | 0 | 0 | 1 | 0 | 10 |
| $h_1$ | slack for $c_1$ | 0 | 0 | 0 | 1 | 0 | 10 |
| $g_2$ | slack for $c_2$ | 0 | 0 | 0 | 0 | 1 | 1 |
| $h_2$ | slack for $c_2$ | 0 | 0 | 0 | 0 | 1 | 1 |
| **$t$** | target | **1** | **1** | **1** | **3** | **3** | **11133** |

Column-sum sanity check: each variable column can receive at most 2 ones, each clause column at most $3 + 2 = 5$ — all below 10, so **no carries are possible** and digit positions behave as independent counters.

## Verifying a satisfying assignment

Take $x_1 = \text{T},\; x_2 = \text{F},\; x_3 = \text{T}$. (Check: $c_1$ satisfied by $x_1$; $c_2$ satisfied by $\lnot x_2$ and $x_3$.) ✓

Select $y_1, z_2, y_3$ per the assignment, then read the clause columns to pick slacks:

| | $x_1$ | $x_2$ | $x_3$ | $c_1$ | $c_2$ |
|---|---|---|---|---|---|
| $y_1$ | 1 | 0 | 0 | 1 | 0 |
| $z_2$ | 0 | 1 | 0 | 0 | 1 |
| $y_3$ | 0 | 0 | 1 | 0 | 1 |
| subtotal | 1 | 1 | 1 | **1** | **2** |

Clause $c_1$ sits at 1 → add both slacks $g_1, h_1$ (+2). Clause $c_2$ sits at 2 → add one slack $g_2$ (+1). Both clause columns now read 3.

Final subset: $\{y_1, z_2, y_3, g_1, h_1, g_2\}$

$$10010 + 1001 + 101 + 10 + 10 + 1 = 11133 = t \quad ✓$$

## Watching an unsatisfying assignment fail

Take $x_1 = \text{T},\; x_2 = \text{T},\; x_3 = \text{F}$. Then $c_2 = (\lnot x_1 \vee \lnot x_2 \vee x_3)$ has all three literals false — **unsatisfied**.

The corresponding numbers $y_1 + y_2 + z_3 = 10010 + 1010 + 110 = 11130$: the $c_2$ column is **0**. Slacks can add at most $g_2 + h_2 = 2$ there, reaching digit 2, never the required 3. No subset extending this choice hits $t$ — this is the *at-least-one-true-literal* mechanism doing its job.

Conversely, any subset that *does* hit $t$ must take exactly one of $\{y_i, z_i\}$ per variable (variable columns demand 1) and must get ≥1 clause-column unit from a variable number (slack caps at 2) — so it decodes to a satisfying assignment. That's the soundness direction of the proof, made concrete.

## Teaching tip

Always reason in the **column view**, never with running decimal sums — the no-carry property makes columns independent and trivially checkable, while adding 5-digit numbers in your head invites errors. The matrix *is* the proof.

## Related

- [[3SAT to Subset Sum - The Standard Reduction]]
- [[Why There Is No Direct Proof - Reductions All the Way Down]]
