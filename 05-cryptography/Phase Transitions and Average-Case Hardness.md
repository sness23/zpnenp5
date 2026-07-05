---
tags: [subset-sum, partition, phase-transition, statistical-mechanics, average-case]
aliases: [The Easiest Hard Problem]
---

# Phase Transitions and Average-Case Hardness

The statistical-mechanics view of random subset sum / number partitioning — "the easiest hard problem" (Brian Hayes, *American Scientist* 2002).

## Setup

Random [[Partition Problem]]: $n$ numbers drawn uniformly from $\{1, \ldots, 2^m\}$. Control parameter $\kappa = m/n$ (bits per number ÷ count) — the **reciprocal of the crypto density** $d$ ([[Density and the Hardest Instances]]).

In spin language ($s_i = \pm 1$, discrepancy $= |\sum_i s_i a_i|$), partition is the ground-state problem of an infinite-range Ising antiferromagnet — hence the physics interest.

## The phase transition (rigorous)

**Borgs–Chayes–Pittel** (*Random Structures & Algorithms* 19, 2001; STOC 2001):

- $\kappa < 1$: w.h.p. **exponentially many** perfect partitions exist (easy phase).
- $\kappa > 1$: w.h.p. **none** exist (hard phase).
- The transition is **first-order** (solution-count entropy jumps discontinuously), with a finite-size scaling window $\kappa_n = 1 - \frac{\log_2 n}{2n} + \frac{\lambda_n}{n}$.

Physics first: **Mertens** (PRL 1998) derived the transition and phase diagram non-rigorously; **Gent & Walsh** (ECAI 1996) had located it empirically; BCP made it rigorous — a rare complete easy-hard story.

## The REM picture: why heuristics stall

**Mertens (PRL 2000):** random partition is essentially equivalent to the **Random Energy Model** — the achievable discrepancies behave like an exponential list of i.i.d. random numbers, so *no structure exists for a heuristic to exploit*: finding the true optimum can't beat glorified exhaustive search. Proved rigorously (local REM conjecture) by Borgs–Chayes–Mertens–Nair (2009).

Concretely, in the hard phase:
- true optimal discrepancy: $\sim \sqrt{n}\, 2^{-n}$
- **Karmarkar–Karp differencing** (1982; the best poly-time heuristic — repeatedly replace the two largest numbers by their difference): $n^{-\Theta(\log n)}$ (Yakir 1996, proving the KK conjecture)

— superpolynomially better than a random split, exponentially worse than optimal. The champion exact solver is **Korf's Complete Karmarkar–Karp** (CKK, Artif. Intell. 1998), an anytime branch-and-bound on KK.

## Where hard instances actually live

- $\kappa \ll 1$: many solutions; DP effectively polynomial; trivial.
- $\kappa \approx 1$: solution count collapses; **complete-solver cost peaks here** — the only place hard random benchmarks exist.
- $\kappa \gg 1$: "no perfect partition" is easy to believe *but the exact optimum* is REM-hard.

And the punchline that ties three literatures together: $\kappa = 1$ **is** crypto density $d = 1$ **is** the fine-grained bottleneck regime (Austrin et al.). Hardness — cryptographic, computational, statistical — concentrates exactly where the number of solutions transitions from many to none.

## Practical corollary

Worst-case NP-hardness almost never bites practitioners: applications with moderate numbers are solved by [[Bellman's Dynamic Programming Algorithm]] or CKK/ILP instantly. It bites when numbers carry $\approx n$ bits — comforting for schedulers, sobering for cryptanalysts, and a good example of why "NP-complete" should never be read as "always hard."

## Sources

- Hayes, "The Easiest Hard Problem," *American Scientist* 90(2), 2002. [link](https://www.americanscientist.org/article/the-easiest-hard-problem)
- Mertens, PRL 81:4281 (1998) [cond-mat/9807077](https://arxiv.org/abs/cond-mat/9807077); PRL 84:1347 (2000); review [cond-mat/0310317](https://arxiv.org/abs/cond-mat/0310317)
- Borgs, Chayes, Pittel, RSA 19:247–288, 2001.
- Karmarkar & Karp, UCB/CSD 82/113, 1982; Yakir, Math. OR 21(1), 1996.
- Korf, Artif. Intell. 106:181–203, 1998; Schreiber–Korf–Moffitt, JACM 65(4), 2018.

## Related

- [[Density and the Hardest Instances]]
- [[Average-Case Exponential Algorithms - The Representation Technique]]
