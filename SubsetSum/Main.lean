/-
Copyright (c) 2026. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: sness
-/
import SubsetSum.Encode

/-!
# Main theorem: correctness of the 3SAT → SUBSET-SUM reduction

`satisfiable_iff_subsetSum`: a 3CNF formula `φ` is satisfiable **iff** the
multiset of constructed numbers `numOf φ` has a subset summing exactly to
`targetOf ℓ k` — over the actual natural numbers, base 10.

This is the mathematical core of the classic NP-hardness proof of SUBSET-SUM
(Sipser, Thm 7.56; CLRS §34.5.5): together with the (routine) polynomial-time
computability of `numOf`/`targetOf` — not formalized here, since Lean/mathlib
currently has no polynomial-time framework — it yields `3SAT ≤ₚ SUBSET-SUM`.

The chosen subset ranges over the *index type* `Idx ℓ k` (one number per
literal, two slacks per clause) rather than over a set of values, which is
exactly the usual "the input is a multiset" convention: distinct indices may
carry equal numbers (the two slacks of a clause do).
-/

variable {ℓ k : ℕ}

/-- The number constructed for each index: the base-10 reading of its digit
vector.  These are the `yᵢ, zᵢ, gⱼ, hⱼ` of the textbook proof. -/
def numOf (φ : Formula ℓ k) (x : Idx ℓ k) : ℕ :=
  encode (vecNum φ x)

/-- The target number: digit 1 in every variable column, 3 in every clause
column. -/
def targetOf (ℓ k : ℕ) : ℕ :=
  encode (vecTarget ℓ k)

/-- Every digit column of a chosen sum stays below 10 — the "no carries"
bound. -/
theorem colSum_lt_ten (φ : Formula ℓ k) (S : Finset (Idx ℓ k)) (c : Col ℓ k) :
    ∑ x ∈ S, vecNum φ x c < 10 := by
  rcases c with i | j
  · have := colSum_varCol_le_two φ S i
    omega
  · have := colSum_clauseCol_le_five φ S j
    omega

theorem vecTarget_lt_ten (c : Col ℓ k) : vecTarget ℓ k c < 10 := by
  rcases c with i | j <;> simp [vecTarget]

/-- **Correctness of the 3SAT → SUBSET-SUM reduction.**

A 3CNF formula is satisfiable iff some subset of the constructed numbers sums
exactly to the target. -/
theorem satisfiable_iff_subsetSum (φ : Formula ℓ k) :
    φ.Satisfiable ↔ ∃ S : Finset (Idx ℓ k), ∑ x ∈ S, numOf φ x = targetOf ℓ k := by
  rw [satisfiable_iff_exists_hitsTarget]
  refine exists_congr fun S => ?_
  have hlin : ∑ x ∈ S, numOf φ x = encode fun c => ∑ x ∈ S, vecNum φ x c :=
    (encode_sum S (vecNum φ)).symm
  constructor
  · -- hitting the target columnwise ⇒ the numbers sum to the target number
    intro h
    rw [hlin]
    have : (fun c => ∑ x ∈ S, vecNum φ x c) = vecTarget ℓ k := funext h
    rw [this, targetOf]
  · -- the numbers sum to the target number ⇒ every column matches (no carries)
    intro h
    rw [hlin, targetOf] at h
    have := encode_inj (colSum_lt_ten φ S) vecTarget_lt_ten h
    exact fun c => congrFun this c

/-!
## A worked instance

The example from the accompanying notes:
`φ = (x₁ ∨ x₂ ∨ ¬x₃) ∧ (¬x₁ ∨ ¬x₂ ∨ x₃)`, with 3 variables and 2 clauses.

With variable columns in the low-order digits (`colList` convention), the
constructed numbers and target are:

| index            | textbook name | value  |
|------------------|---------------|--------|
| `⟨0, true⟩`      | `y₁`          | 1001   |
| `⟨0, false⟩`     | `z₁`          | 10001  |
| `⟨1, true⟩`      | `y₂`          | 1010   |
| `⟨1, false⟩`     | `z₂`          | 10010  |
| `⟨2, true⟩`      | `y₃`          | 10100  |
| `⟨2, false⟩`     | `z₃`          | 1100   |
| `(0, _)`         | `g₁, h₁`      | 1000   |
| `(1, _)`         | `g₂, h₂`      | 10000  |
| target           | `t`           | 33111  |
-/

/-- `(x₁ ∨ x₂ ∨ ¬x₃) ∧ (¬x₁ ∨ ¬x₂ ∨ x₃)` with variables `x₁ = 0`, `x₂ = 1`,
`x₃ = 2`. -/
def exampleFormula : Formula 3 2 :=
  ![![⟨0, true⟩, ⟨1, true⟩, ⟨2, false⟩],
    ![⟨0, false⟩, ⟨1, false⟩, ⟨2, true⟩]]

example : targetOf 3 2 = 33111 := by decide
example : numOf exampleFormula (.inl ⟨0, true⟩) = 1001 := by decide
example : numOf exampleFormula (.inl ⟨1, false⟩) = 10010 := by decide
example : numOf exampleFormula (.inr (0, true)) = 1000 := by decide

/-- The example formula is satisfiable (e.g. by `x₁ = ⊤, x₂ = ⊥, x₃ = ⊤`) … -/
example : exampleFormula.Satisfiable :=
  ⟨![true, false, true], by decide⟩

/-- … hence, by the reduction, some subset of its numbers sums to 33111. -/
example : ∃ S : Finset (Idx 3 2), ∑ x ∈ S, numOf exampleFormula x = targetOf 3 2 :=
  (satisfiable_iff_subsetSum exampleFormula).mp ⟨![true, false, true], by decide⟩
