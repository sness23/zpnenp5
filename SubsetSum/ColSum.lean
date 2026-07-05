/-
Copyright (c) 2026. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: sness
-/
import SubsetSum.Defs

/-!
# Column sums of a chosen subset

For an arbitrary chosen set of indices `S : Finset (Idx ℓ k)` we compute, in
closed form, the sum contributed to each digit column:

* a **variable column** `i` receives 1 for each of the two literals over `xᵢ`
  whose number is chosen (`colSum_varCol`), hence at most 2;
* a **clause column** `j` receives 1 for each chosen literal-number whose
  literal occurs in clause `j`, plus 1 for each chosen slack of clause `j`
  (`colSum_clauseCol`), hence at most `3 + 2 = 5`.

The bounds `colSum_varCol_le_two` / `colSum_clauseCol_le_five` are what make
base 10 carry-free in `SubsetSum.Encode`.
-/

variable {ℓ k : ℕ}

/-- Extend a sum over a chosen subset to an indicator sum over the whole
(finite) index type. -/
private theorem sum_eq_sum_univ_ite {α : Type*} [Fintype α] [DecidableEq α]
    (S : Finset α) (f : α → ℕ) :
    ∑ x ∈ S, f x = ∑ x : α, if x ∈ S then f x else 0 := by
  rw [Finset.sum_ite_mem, Finset.univ_inter]

/-- The sum a chosen set `S` contributes to variable column `i`: one for each
of the two literals over `xᵢ` whose number was chosen. -/
theorem colSum_varCol (φ : Formula ℓ k) (S : Finset (Idx ℓ k)) (i : Fin ℓ) :
    ∑ x ∈ S, vecNum φ x (.inl i)
      = (if .inl ⟨i, true⟩ ∈ S then 1 else 0)
        + (if .inl ⟨i, false⟩ ∈ S then 1 else 0) := by
  classical
  rw [sum_eq_sum_univ_ite, Fintype.sum_sum_type]
  have hslack :
      ∑ p : Fin k × Bool,
        (if Sum.inr p ∈ S then vecNum φ (Sum.inr p) (Sum.inl i) else 0) = 0 := by
    refine Finset.sum_eq_zero fun p _ => ?_
    rcases p with ⟨j, b⟩
    simp [vecNum]
  rw [hslack, add_zero]
  have hsub : ({⟨i, true⟩, ⟨i, false⟩} : Finset (Lit ℓ)) ⊆ Finset.univ :=
    Finset.subset_univ _
  rw [← Finset.sum_subset hsub (fun l _ hl => ?_)]
  · rw [Finset.sum_pair (by simp)]
    simp [vecNum]
  · -- literals over other variables contribute nothing to column `i`
    have hvar : l.var ≠ i := by
      intro h
      apply hl
      rcases l with ⟨v, b⟩
      cases b <;> simp_all
    simp [vecNum, hvar]

/-- The sum a chosen set `S` contributes to clause column `j`: one for each
chosen literal-number whose literal occurs in clause `j`, plus one for each
chosen slack number of clause `j`. -/
theorem colSum_clauseCol (φ : Formula ℓ k) (S : Finset (Idx ℓ k)) (j : Fin k) :
    ∑ x ∈ S, vecNum φ x (.inr j)
      = ((φ j).lits.filter fun l => Sum.inl l ∈ S).card
        + ((if Sum.inr (j, true) ∈ S then 1 else 0)
            + (if Sum.inr (j, false) ∈ S then 1 else 0)) := by
  classical
  rw [sum_eq_sum_univ_ite, Fintype.sum_sum_type]
  congr 1
  · -- literal-number contributions: an indicator count over `(φ j).lits`
    have hterm : ∀ l : Lit ℓ,
        (if Sum.inl l ∈ S then vecNum φ (Sum.inl l) (Sum.inr j) else 0)
          = if l ∈ (φ j).lits ∧ Sum.inl l ∈ S then 1 else 0 := by
      intro l
      by_cases h1 : Sum.inl l ∈ S <;> by_cases h2 : l ∈ (φ j).lits <;>
        simp [vecNum, h1, h2]
    rw [Finset.sum_congr rfl fun l _ => hterm l, Finset.sum_boole]
    rw [← Finset.filter_filter, Finset.filter_univ_mem]
    simp
  · -- slack contributions: supported on the two slacks of clause `j`
    have hsub : ({(j, true), (j, false)} : Finset (Fin k × Bool)) ⊆ Finset.univ :=
      Finset.subset_univ _
    rw [← Finset.sum_subset hsub (fun p _ hp => ?_)]
    · rw [Finset.sum_pair (by simp)]
      simp [vecNum]
    · rcases p with ⟨j', b⟩
      have hj : j' ≠ j := by
        intro h
        subst h
        apply hp
        cases b <;> simp
      simp [vecNum, hj]

/-- A variable column receives at most 2 from any chosen set. -/
theorem colSum_varCol_le_two (φ : Formula ℓ k) (S : Finset (Idx ℓ k)) (i : Fin ℓ) :
    ∑ x ∈ S, vecNum φ x (.inl i) ≤ 2 := by
  rw [colSum_varCol]
  have h1 : (if Sum.inl (⟨i, true⟩ : Lit ℓ) ∈ S then 1 else 0) ≤ 1 := by
    split <;> omega
  have h2 : (if Sum.inl (⟨i, false⟩ : Lit ℓ) ∈ S then 1 else 0) ≤ 1 := by
    split <;> omega
  omega

/-- A clause column receives at most `3 + 2 = 5` from any chosen set. -/
theorem colSum_clauseCol_le_five (φ : Formula ℓ k) (S : Finset (Idx ℓ k)) (j : Fin k) :
    ∑ x ∈ S, vecNum φ x (.inr j) ≤ 5 := by
  rw [colSum_clauseCol]
  have hcard : ((φ j).lits.filter fun l => Sum.inl l ∈ S).card ≤ 3 :=
    le_trans (Finset.card_filter_le _ _) (φ j).card_lits_le
  have h1 : (if Sum.inr (j, true) ∈ S then 1 else 0) ≤ 1 := by
    split <;> omega
  have h2 : (if Sum.inr (j, false) ∈ S then 1 else 0) ≤ 1 := by
    split <;> omega
  omega
