/-
Copyright (c) 2026. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: sness
-/
import SubsetSum.Forward

/-!
# Backward direction: a subset hitting the target yields a satisfying assignment

Let `S` hit the target. Each variable column sums to 1, and only the two
literal-numbers over `xᵢ` touch it — so exactly one of them is chosen
(`exactly_one_of_hitsTarget`), and `S` decodes to a well-defined assignment
(`decode`, with `inl_mem_iff_holds_decode` characterizing membership).

Each clause column sums to 3 while its two slack numbers contribute at most 2,
so some chosen literal-number contributes — i.e. some literal of the clause
holds under the decoded assignment (`sat_decode_of_hitsTarget`).

Together with `SubsetSum.Forward` this gives the vector-level reduction
correctness, `satisfiable_iff_exists_hitsTarget`.
-/

variable {ℓ k : ℕ}

/-- The assignment decoded from a chosen set: `xᵢ` is true iff the number of
the positive literal over `xᵢ` was chosen. -/
def decode (S : Finset (Idx ℓ k)) : Assignment ℓ :=
  fun i => decide (Sum.inl (⟨i, true⟩ : Lit ℓ) ∈ S)

/-- A set hitting the target contains exactly one of the two literal-numbers
over each variable. -/
theorem exactly_one_of_hitsTarget (φ : Formula ℓ k) {S : Finset (Idx ℓ k)}
    (hS : HitsTarget φ S) (i : Fin ℓ) :
    (Sum.inl (⟨i, true⟩ : Lit ℓ) ∈ S ∧ Sum.inl (⟨i, false⟩ : Lit ℓ) ∉ S)
      ∨ (Sum.inl (⟨i, true⟩ : Lit ℓ) ∉ S ∧ Sum.inl (⟨i, false⟩ : Lit ℓ) ∈ S) := by
  have h := hS (.inl i)
  rw [colSum_varCol] at h
  simp only [vecTarget] at h
  by_cases h1 : Sum.inl (⟨i, true⟩ : Lit ℓ) ∈ S <;>
    by_cases h2 : Sum.inl (⟨i, false⟩ : Lit ℓ) ∈ S
  · rw [if_pos h1, if_pos h2] at h; omega
  · exact Or.inl ⟨h1, h2⟩
  · exact Or.inr ⟨h1, h2⟩
  · rw [if_neg h1, if_neg h2] at h; omega

/-- Membership of a literal-number in a target-hitting set is exactly truth of
that literal under the decoded assignment. -/
theorem inl_mem_iff_holds_decode (φ : Formula ℓ k) {S : Finset (Idx ℓ k)}
    (hS : HitsTarget φ S) (l : Lit ℓ) :
    Sum.inl l ∈ S ↔ l.Holds (decode S) := by
  rcases l with ⟨i, b⟩
  rcases exactly_one_of_hitsTarget φ hS i with ⟨ht, hf⟩ | ⟨ht, hf⟩
  · have hd : decode S i = true := by simp [decode, ht]
    cases b
    · simp [Lit.Holds, hd, hf]
    · simp [Lit.Holds, hd, ht]
  · have hd : decode S i = false := by simp [decode, ht]
    cases b
    · simp [Lit.Holds, hd, hf]
    · simp [Lit.Holds, hd, ht]

/-- **Backward direction.** The decoded assignment of a target-hitting set
satisfies the formula. -/
theorem sat_decode_of_hitsTarget (φ : Formula ℓ k) {S : Finset (Idx ℓ k)}
    (hS : HitsTarget φ S) : φ.Sat (decode S) := by
  intro j
  have h := hS (.inr j)
  rw [colSum_clauseCol] at h
  simp only [vecTarget] at h
  -- the two slacks contribute at most 2 of the required 3
  have hfilter : 1 ≤ ((φ j).lits.filter fun l => Sum.inl l ∈ S).card := by
    have h1 : (if Sum.inr (j, true) ∈ S then 1 else 0) ≤ 1 := by split <;> omega
    have h2 : (if Sum.inr (j, false) ∈ S then 1 else 0) ≤ 1 := by split <;> omega
    omega
  obtain ⟨l, hl⟩ := Finset.card_pos.mp hfilter
  rw [Finset.mem_filter] at hl
  obtain ⟨hmem, hin⟩ := hl
  obtain ⟨s, hs⟩ := Clause.mem_lits.mp hmem
  exact ⟨s, by rw [hs]; exact (inl_mem_iff_holds_decode φ hS l).mp hin⟩

/-- **Vector-level reduction correctness**: a 3CNF formula is satisfiable iff
some chosen set of constructed digit vectors sums to the target vector in
every column. -/
theorem satisfiable_iff_exists_hitsTarget (φ : Formula ℓ k) :
    φ.Satisfiable ↔ ∃ S : Finset (Idx ℓ k), HitsTarget φ S :=
  ⟨Formula.Satisfiable.exists_hitsTarget,
    fun ⟨S, hS⟩ => ⟨decode S, sat_decode_of_hitsTarget φ hS⟩⟩
