---
tags: [subset-sum, formalization, lean, np-complete]
---

# Lean Formalization of the 3SAT → Subset Sum Reduction

This repository contains a complete, **sorry-free Lean 4 formalization** of the correctness of the classic Sipser/CLRS reduction ([[3SAT to Subset Sum - The Standard Reduction]]) — to our knowledge the first in Lean (see [[Formalized Proofs of NP-Completeness]]: as of mid-2026 only Isabelle/HOL had one, via Karp's Exact Cover route).

**Main theorem** (`SubsetSum/Main.lean`):

```lean
theorem satisfiable_iff_subsetSum (φ : Formula ℓ k) :
    φ.Satisfiable ↔ ∃ S : Finset (Idx ℓ k), ∑ x ∈ S, numOf φ x = targetOf ℓ k
```

A 3CNF formula (ℓ variables, k clauses, exactly three literal slots per clause, repetitions allowed) is satisfiable **iff** a subset of the constructed numbers sums to the target — over actual natural numbers in base 10. Verified axioms: only `propext`, `Classical.choice`, `Quot.sound` (Lean's standard three; no `native_decide`, no `sorry`).

## Architecture: separate the combinatorics from the carrying

The design mirrors the mathematical structure of the proof — and makes the "no carries" hand-wave fully precise:

```
Defs.lean       3CNF syntax/semantics; digit vectors over Col ℓ k = Fin ℓ ⊕ Fin k;
                one number per literal (yᵢ/zᵢ), two slacks per clause (gⱼ/hⱼ);
                HitsTarget = the columnwise (vector-level) subset-sum equation
ColSum.lean     closed forms for what any chosen set S contributes to each column
                + the bounds:  variable column ≤ 2,  clause column ≤ 5
Forward.lean    satisfying assignment → chosen set (true literals + exact slack)
Backward.lean   chosen set hitting target → decoded assignment satisfies φ
                (variable columns force exactly-one; slack caps at 2 force coverage)
Encode.lean     base-10 reading of digit vectors:
                  encode_sum :  encoding is LINEAR (unconditionally)
                  encode_inj :  encoding is INJECTIVE on vectors with digits < 10
Main.lean       numOf/targetOf : ℕ; the main iff; a worked #decide example
Raw.lean        the reduction as a plain data function (reduceRaw) + size bounds
RawAgree.lean   reduceRaw = the abstract construction; list-level
                satisfiable_iff_sublistSum (Milestone 1 of the roadmap)
RawPrimrec.lean reduceRaw_primrec : Primrec₂ reduceRaw — primitive recursive
```

The two `Encode` lemmas are the whole content of "base 10 is big enough, so no carries occur":

- **Linearity needs no hypothesis** — sums of digit vectors always encode to sums of numbers; overflow never threatens this direction.
- **Injectivity is where the bound bites**: equal numbers force equal digit vectors *only* when all digits are < 10 — and the `ColSum` bounds (≤ 2, ≤ 5, and target digits ≤ 3) guarantee exactly that. This is the textbook argument, made mechanical.

## Honest scope

This formalizes the mathematical core — the correctness iff. Full NP-completeness additionally needs:
1. **`numOf`/`targetOf` computable in polynomial time.** Lean/mathlib currently has no polynomial-time framework (see [[Formalized Proofs of NP-Completeness]]); the Isabelle Karp21 project certifies this half with a bespoke cost framework. The functions are visibly poly-time (a table fill).
2. **Subset sum ∈ NP** — [[Subset Sum is in NP]]; trivial mathematically, but "certificate verification in poly time" again needs the missing framework.

The multiset convention is handled honestly: the chosen subset ranges over the *index type* (`Finset (Idx ℓ k)`), so the two equal-valued slacks of a clause remain distinct choices — exactly the standard "input is a multiset" reading.

## The worked example, machine-checked

`Main.lean` instantiates the vault's [[Worked Example - 3SAT to Subset Sum]]: for $\phi = (x_1 \vee x_2 \vee \lnot x_3) \wedge (\lnot x_1 \vee \lnot x_2 \vee x_3)$, `decide` confirms `targetOf 3 2 = 33111`, the individual numbers, satisfiability by $(T, F, T)$, and hence the existence of a subset hitting the target. (Digit convention: variable columns are the *low-order* digits here, so the note's 11133 appears as 33111 — same table, mirrored reading.)

## Build

```bash
cd ~/github/sness23/zpnenp5
lake exe cache get   # mathlib olean cache
lake build           # builds all 6 modules
```

Toolchain: Lean 4.28.0, mathlib v4.28.0 (matching the sibling zpnenp* projects).

## Design choices worth remembering

1. **Digit vectors before numbers.** Doing the combinatorics over `Col ℓ k → ℕ` and bridging to ℕ once, at the end, kept every proof about *columns* (where the structure lives) instead of about div/mod arithmetic.
2. **Literals as indices.** `Idx ℓ k = Lit ℓ ⊕ (Fin k × Bool)` — "one number per literal" makes `y_i`/`z_i` bookkeeping disappear: the forward chosen set is just the graph of the assignment.
3. **Indicator sums.** Every column computation reduces to `Finset.sum_subset` + `Finset.sum_pair` (support arguments) or `Finset.sum_boole` (counting) — then `omega` finishes all arithmetic.

## Related

- [[3SAT to Subset Sum - The Standard Reduction]] — the informal proof this mechanizes
- [[Formalized Proofs of NP-Completeness]] — the landscape this fills a gap in
