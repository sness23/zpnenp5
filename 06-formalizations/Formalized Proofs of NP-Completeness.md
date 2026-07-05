---
tags: [subset-sum, formalization, isabelle, coq, lean]
aliases: [Machine-Checked NP-Completeness]
---

# Formalized (Machine-Checked) Proofs of NP-Completeness for Subset Sum

State of the world as of **July 2026**, verified against live repositories and the Archive of Formal Proofs.

## Scoreboard

| System | Cook–Levin | Subset sum NP-hardness | Route used |
|---|---|---|---|
| **Isabelle/HOL** | ✅ Balbach, AFP 2023 | ✅ **the only one** — Karp21/poly-reductions project | SAT → Exact Cover → Subset Sum (Karp's 1972 route!) |
| **Coq/Rocq** | ✅ Gäher & Kunze, ITP 2021 | ❌ (stops at SAT → Clique) | — |
| **Lean 4** | ❌ | ❌ | — |

## Isabelle: the Karp21 / poly-reductions project

- **What:** formalization of Karp's 21 problems with polynomial-time certificates, in the `poly-reductions` GitHub project (TUM; founded by Simon Wimmer, continued under Mohammad Abdulaziz's group; active as of July 2026). *Not yet a published AFP entry.* [github.com/rosskopfs/poly-reductions](https://github.com/rosskopfs/poly-reductions)
- **Subset sum:** `Karp21/XC_To_SS/XC_To_SS.thy` proves `is_reduction … exact_cover subset_sum` via a base-$p$ digit-weight encoding — **they chose Karp's original Exact Cover route, not the textbook 3SAT table** ([[Karp's Original Proof - Exact Cover to Knapsack]]), presumably because the all-ones/no-slack encoding is cleanest to verify. Onward: SS → Knapsack, SS → Partition, SS → Job Sequencing, SS → 0-1 ILP; Partition → Max-Cut.
- **Polynomial time** is certified per-reduction via an NREST cost framework and an IMP-language infrastructure (Kappelmann–Huch–Stevens–Abdulaziz, [arXiv:2503.02975](https://arxiv.org/abs/2503.02975)).
- **Cook–Levin** is a *separate* AFP entry (Frank Balbach, 2023, following Arora–Barak with oblivious multi-tape TMs) — [isa-afp.org/entries/Cook_Levin.html](https://isa-afp.org/entries/Cook_Levin.html). The two are **not yet glued together** (different machine models) — the visible open engineering step.
- Downstream user: the AFP entry **CVP_Hardness** (Kreuzer 2023; Kreuzer–Eberl, CADE-29) proves NP-hardness of lattice problems CVP/SVP **by reduction from subset sum/Partition**, *assuming* their NP-hardness and citing Karp21 for it.

## Coq: complexity over the λ-calculus

The Saarland libraries define NP over the call-by-value λ-calculus **L** (legitimized by the mechanized Time Invariance Thesis, ITP 2021) and prove **Cook–Levin** (Gäher & Kunze, ITP 2021, [LIPIcs](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITP.2021.20)) plus SAT → Clique. `theories/NP` contains **no subset sum, knapsack, or Partition**. (The famous Coq undecidability library — H10/DPRM etc. — is undecidability, not NP-hardness.)

## Lean 4: the gap we are filling

- **mathlib has no P/NP** — closest is `TM2ComputableInPolyTime` (poly-time computable functions).
- `lean-dojo/LeanMillenniumPrizeProblems` defines `InP`, `InNP`, `PolyTimeReducible`, `NPComplete` and states P vs NP — but SAT/3SAT/Subset Sum appear *only in comments* as unformalized.
- Martin Dvořák's 2021–22 Zulip roadmap for NP-completeness in Lean was never implemented; a 2026 framework for bundled Karp reductions ([arXiv:2601.15571](https://arxiv.org/abs/2601.15571)) instantiates no classical Karp problems.
- **Bottom line: as of mid-2026, no Lean formalization of subset sum NP-completeness exists.**

### This vault's contribution

This project formalizes the **mathematical core of the 3SAT → Subset Sum reduction in Lean 4** — the full correctness iff ("φ satisfiable ⟺ the constructed numbers have a subset summing to the target"), with the no-carry digit argument done properly over ℕ. See [[Lean Formalization of the Reduction]] and the `SubsetSum/` Lean library in this repository. (Honest scope note: like most formalization efforts short of Karp21's cost framework, we prove the *reduction's correctness*; the "computable in polynomial time" half requires a machine-model framework that Lean currently lacks.)

The plan to close that gap — building a poly-time framework for Lean and driving toward a full `NPComplete subsetSum` — is laid out in [[Roadmap - Full NP-Completeness in Lean]], based on a verified survey of how Isabelle (IMP + proof-producing compiler) and Coq (λ-calculus L + certified extraction) solved the same problem.

## Why formalization keeps choosing Karp's route

Sipser's table has two interacting mechanisms (exactly-one columns *and* at-least-one-with-slack columns); Exact Cover → SS has one (all-ones target). Fewer gadget types = fewer invariants = shorter proofs. Pedagogy and mechanization pull in opposite directions — a nice observation for [[Survey - Which Reduction Does Each Textbook Use]].

## Related

- [[Cook-Levin Theorem]]
- [[Why There Is No Direct Proof - Reductions All the Way Down]]
