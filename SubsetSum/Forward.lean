/-
Copyright (c) 2026. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: sness
-/
import SubsetSum.ColSum

/-!
# Forward direction: a satisfying assignment yields a subset hitting the target

Given a satisfying assignment `a`, choose

* the number of the literal `⟨i, a i⟩` for every variable `i` (the unique
  literal over `xᵢ` made true by `a`), and
* for each clause `j`, enough slack numbers to top the clause column up to 3:
  with `cnt` true literals in the clause (`1 ≤ cnt ≤ 3`), take the first slack
  iff `cnt ≤ 2` and the second iff `cnt ≤ 1`.

Every variable column then sums to exactly 1 and every clause column to
exactly 3 (`hitsTarget_chosen`).
-/

variable {ℓ k : ℕ}

/-- The number of distinct literals of clause `j` made true by `a`. -/
def cnt (φ : Formula ℓ k) (a : Assignment ℓ) (j : Fin k) : ℕ :=
  ((φ j).lits.filter fun l => l.Holds a).card

/-- The chosen set of indices induced by an assignment: the numbers of all
true literals, plus per-clause slack topping the clause column up to 3. -/
def chosen (φ : Formula ℓ k) (a : Assignment ℓ) : Finset (Idx ℓ k) :=
  (Finset.univ.image fun i => Sum.inl (⟨i, a i⟩ : Lit ℓ))
    ∪ (Finset.univ.filter fun p : Fin k × Bool =>
        if p.2 then cnt φ a p.1 ≤ 2 else cnt φ a p.1 ≤ 1).image Sum.inr

@[simp]
theorem inl_mem_chosen {φ : Formula ℓ k} {a : Assignment ℓ} {l : Lit ℓ} :
    Sum.inl l ∈ chosen φ a ↔ l.Holds a := by
  constructor
  · intro h
    rcases Finset.mem_union.mp h with h | h
    · obtain ⟨i, -, hi⟩ := Finset.mem_image.mp h
      obtain rfl : (⟨i, a i⟩ : Lit ℓ) = l := Sum.inl.inj hi
      rfl
    · obtain ⟨p, -, hp⟩ := Finset.mem_image.mp h
      exact absurd hp (by simp)
  · intro h
    rcases l with ⟨v, b⟩
    have hb : a v = b := h
    refine Finset.mem_union_left _ (Finset.mem_image.mpr ⟨v, Finset.mem_univ _, ?_⟩)
    simp [hb]

@[simp]
theorem inr_true_mem_chosen {φ : Formula ℓ k} {a : Assignment ℓ} {j : Fin k} :
    Sum.inr (j, true) ∈ chosen φ a ↔ cnt φ a j ≤ 2 := by
  constructor
  · intro h
    rcases Finset.mem_union.mp h with h | h
    · obtain ⟨i, -, hi⟩ := Finset.mem_image.mp h
      exact absurd hi (by simp)
    · obtain ⟨p, hp, hpe⟩ := Finset.mem_image.mp h
      obtain rfl : p = (j, true) := Sum.inr.inj hpe
      simpa using (Finset.mem_filter.mp hp).2
  · intro h
    refine Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(j, true), ?_, rfl⟩)
    simpa using h

@[simp]
theorem inr_false_mem_chosen {φ : Formula ℓ k} {a : Assignment ℓ} {j : Fin k} :
    Sum.inr (j, false) ∈ chosen φ a ↔ cnt φ a j ≤ 1 := by
  constructor
  · intro h
    rcases Finset.mem_union.mp h with h | h
    · obtain ⟨i, -, hi⟩ := Finset.mem_image.mp h
      exact absurd hi (by simp)
    · obtain ⟨p, hp, hpe⟩ := Finset.mem_image.mp h
      obtain rfl : p = (j, false) := Sum.inr.inj hpe
      simpa using (Finset.mem_filter.mp hp).2
  · intro h
    refine Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(j, false), ?_, rfl⟩)
    simpa using h

/-- **Forward direction.** The chosen set of a satisfying assignment hits the
target in every digit column. -/
theorem hitsTarget_chosen (φ : Formula ℓ k) (a : Assignment ℓ) (ha : φ.Sat a) :
    HitsTarget φ (chosen φ a) := by
  intro c
  rcases c with i | j
  · -- variable column `i`: exactly one of the two literals over `xᵢ` holds
    rw [colSum_varCol]
    simp only [inl_mem_chosen, vecTarget]
    cases h : a i <;> simp [Lit.Holds, h]
  · -- clause column `j`: `cnt` true literals plus `3 - cnt` slack
    rw [colSum_clauseCol]
    have hfilter : ((φ j).lits.filter fun l => Sum.inl l ∈ chosen φ a)
        = (φ j).lits.filter fun l => l.Holds a :=
      Finset.filter_congr fun l _ => by simp
    have hle : cnt φ a j ≤ 3 :=
      le_trans (Finset.card_filter_le _ _) (φ j).card_lits_le
    have hge : 1 ≤ cnt φ a j := by
      obtain ⟨s, hs⟩ := ha j
      have hmem : (φ j) s ∈ (φ j).lits.filter fun l => l.Holds a := by
        simp only [Finset.mem_filter, Clause.mem_lits]
        exact ⟨⟨s, rfl⟩, hs⟩
      exact Finset.card_pos.mpr ⟨_, hmem⟩
    simp only [hfilter, inr_true_mem_chosen, inr_false_mem_chosen, vecTarget]
    show cnt φ a j + _ = 3
    split_ifs <;> omega

/-- A satisfiable formula admits a chosen set hitting the target
(vector-level subset sum). -/
theorem Formula.Satisfiable.exists_hitsTarget {φ : Formula ℓ k}
    (h : φ.Satisfiable) : ∃ S : Finset (Idx ℓ k), HitsTarget φ S :=
  let ⟨a, ha⟩ := h
  ⟨chosen φ a, hitsTarget_chosen φ a ha⟩
