/-
Copyright (c) 2026. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: sness
-/
import SubsetSum.Raw

/-!
# Agreement of the raw reduction with the abstract construction

`reduceRaw` (plain data, `SubsetSum.Raw`) computes exactly the numbers and
target of the abstract construction (`SubsetSum.Main`):

* `reduceRaw_fst`: the output list is `(idxList ℓ k).map (numOf φ)` for a
  canonical duplicate-free complete enumeration `idxList` of the index type;
* `reduceRaw_snd`: the output target is `targetOf ℓ k`.

Combining with `satisfiable_iff_subsetSum` and a generic bridge between
`Finset` sums and sublist sums (`exists_finset_sum_iff_sublist_sum`) yields the
fully list-level statement `satisfiable_iff_sublistSum`: a formula is
satisfiable iff **some sublist of the raw output sums to the raw target**.
-/

open List in
/-- Bring the sublist notation `<+` into scope for this file. -/
example : ([] : List ℕ) <+ [] := List.Sublist.refl _

open List

variable {ℓ k : ℕ}

/-! ### Generic list helpers -/

theorem encodeAux_eq_fromDigits (v : Col ℓ k → ℕ) (cs : List (Col ℓ k)) :
    encodeAux v cs = fromDigits (cs.map v) := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp [encodeAux, fromDigits, ih]

theorem map_finRange_eq_map_range {n : ℕ} {α : Type*} (f : Fin n → α) (g : ℕ → α)
    (h : ∀ i : Fin n, f i = g i.val) :
    (List.finRange n).map f = (List.range n).map g := by
  apply List.ext_getElem
  · simp
  · intro i h1 h2
    simp only [List.getElem_map, List.getElem_finRange, List.getElem_range]
    rw [h]
    simp

theorem flatMap_finRange_eq_flatMap_range {n : ℕ} {α : Type*}
    (F : Fin n → List α) (G : ℕ → List α) (h : ∀ i : Fin n, F i = G i.val) :
    (List.finRange n).flatMap F = (List.range n).flatMap G := by
  rw [List.flatMap_def, List.flatMap_def, map_finRange_eq_map_range F G h]

/-! ### From abstract formulas to raw formulas -/

/-- The raw form of a literal. -/
def Lit.toRaw (l : Lit ℓ) : RawLit := (l.var.val, l.pos)

/-- The raw form of a clause. -/
def Clause.toRaw (c : Clause ℓ) : RawClause := ((c 0).toRaw, (c 1).toRaw, (c 2).toRaw)

/-- The raw form of a formula. -/
def Formula.toRaw (φ : Formula ℓ k) : RawFormula :=
  (List.finRange k).map fun j => (φ j).toRaw

@[simp]
theorem length_toRaw (φ : Formula ℓ k) : φ.toRaw.length = k := by
  simp [Formula.toRaw]

theorem getElem?_toRaw (φ : Formula ℓ k) (j : Fin k) :
    φ.toRaw[j.val]? = some (φ j).toRaw := by
  simp [Formula.toRaw]

theorem Lit.toRaw_inj {l l' : Lit ℓ} : l.toRaw = l'.toRaw ↔ l = l' := by
  cases l
  cases l'
  simp [Lit.toRaw, Fin.val_inj, Lit.ext_iff]

theorem exists_fin_three {p : Fin 3 → Prop} : (∃ s, p s) ↔ p 0 ∨ p 1 ∨ p 2 := by
  constructor
  · rintro ⟨s, hs⟩
    fin_cases s
    · exact Or.inl hs
    · exact Or.inr (Or.inl hs)
    · exact Or.inr (Or.inr hs)
  · rintro (h | h | h) <;> exact ⟨_, h⟩

/-- Raw clause membership matches abstract clause membership. -/
theorem has_toRaw (c : Clause ℓ) (l : Lit ℓ) :
    c.toRaw.has l.toRaw = decide (l ∈ c.lits) := by
  rw [Bool.eq_iff_iff, decide_eq_true_eq, Clause.mem_lits, exists_fin_three]
  simp only [RawClause.has, Clause.toRaw, decide_eq_true_eq]
  constructor
  · rintro (h | h | h)
    · exact Or.inl (Lit.toRaw_inj.mp h)
    · exact Or.inr (Or.inl (Lit.toRaw_inj.mp h))
    · exact Or.inr (Or.inr (Lit.toRaw_inj.mp h))
  · rintro (h | h | h)
    · exact Or.inl (Lit.toRaw_inj.mpr h)
    · exact Or.inr (Or.inl (Lit.toRaw_inj.mpr h))
    · exact Or.inr (Or.inr (Lit.toRaw_inj.mpr h))

/-! ### Digit-level agreement -/

/-- Reduce agreement of an encoded number with a raw number to agreement of
the digit functions on variable and clause columns. -/
theorem colList_map_eq_range_map (v : Col ℓ k → ℕ) (d : ℕ → ℕ)
    (hvar : ∀ i : Fin ℓ, v (Sum.inl i) = d i.val)
    (hcls : ∀ j : Fin k, v (Sum.inr j) = d (ℓ + j.val)) :
    (colList ℓ k).map v = (List.range (ℓ + k)).map d := by
  rw [colList, List.map_append, List.map_map, List.map_map, List.range_add,
    List.map_append, List.map_map]
  congr 1
  · exact map_finRange_eq_map_range _ _ hvar
  · exact map_finRange_eq_map_range _ _ (by intro j; simpa using hcls j)

theorem targetOf_eq_rawTarget : targetOf ℓ k = rawTarget ℓ k := by
  rw [targetOf, encode, encodeAux_eq_fromDigits, rawTarget]
  congr 1
  apply colList_map_eq_range_map
  · intro i
    simp [vecTarget, rawTargetDigit, i.isLt]
  · intro j
    rw [rawTargetDigit, if_neg (by omega)]
    simp [vecTarget]

theorem numOf_inl_eq (φ : Formula ℓ k) (l : Lit ℓ) :
    numOf φ (Sum.inl l) = rawLitNum ℓ φ.toRaw l.var.val l.pos := by
  rw [numOf, encode, encodeAux_eq_fromDigits, rawLitNum, length_toRaw]
  congr 1
  apply colList_map_eq_range_map
  · intro i
    rw [rawLitDigit, if_pos i.isLt]
    by_cases h : l.var = i
    · simp [vecNum, h]
    · have h' : i.val ≠ l.var.val := fun hh => h (by rw [← Fin.val_inj] at *; omega)
      simp [vecNum, h, h']
  · intro j
    have hsub : ℓ + j.val - ℓ = j.val := by omega
    rw [rawLitDigit, if_neg (by omega), hsub, getElem?_toRaw φ j, Option.elim_some]
    have hraw : (φ j).toRaw.has (l.var.val, l.pos) = decide (l ∈ (φ j).lits) :=
      has_toRaw (φ j) l
    rw [hraw]
    by_cases h : l ∈ (φ j).lits
    · simp [vecNum, h]
    · simp [vecNum, h]

theorem numOf_inr_eq (φ : Formula ℓ k) (j : Fin k) (b : Bool) :
    numOf φ (Sum.inr (j, b)) = rawSlackNum ℓ k j.val := by
  rw [numOf, encode, encodeAux_eq_fromDigits, rawSlackNum]
  congr 1
  apply colList_map_eq_range_map
  · intro i
    have : i.val ≠ ℓ + j.val := by have := i.isLt; omega
    simp [vecNum, rawSlackDigit, this]
  · intro j'
    by_cases h : j = j'
    · simp [vecNum, rawSlackDigit, h]
    · have h1 : ¬(j'.val = j.val) := fun hh => h (Fin.val_inj.mp hh).symm
      simp [vecNum, rawSlackDigit, h, h1]

/-! ### The canonical index enumeration -/

/-- The enumeration of `Idx ℓ k` matching `reduceRaw`'s output order. -/
def idxList (ℓ k : ℕ) : List (Idx ℓ k) :=
  ((List.finRange ℓ).flatMap fun i => [Sum.inl ⟨i, true⟩, Sum.inl ⟨i, false⟩])
    ++ ((List.finRange k).flatMap fun j => [Sum.inr (j, true), Sum.inr (j, false)])

/-- Rewrite a two-element `flatMap` as a map over a product list (for `Nodup`). -/
theorem flatMap_pair_eq_product_map {α β : Type*} (l : List α) (f : α → Bool → β) :
    (l.flatMap fun a => [f a true, f a false])
      = (l ×ˢ [true, false]).map fun p => f p.1 p.2 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [ih]

theorem idxList_nodup : (idxList ℓ k).Nodup := by
  rw [idxList, flatMap_pair_eq_product_map _ fun i b => (Sum.inl ⟨i, b⟩ : Idx ℓ k),
    flatMap_pair_eq_product_map _ fun j b => (Sum.inr (j, b) : Idx ℓ k)]
  apply List.Nodup.append
  · apply List.Nodup.map
    · intro p q h
      simp only [Sum.inl.injEq, Lit.mk.injEq] at h
      exact Prod.ext h.1 h.2
    · exact (List.nodup_finRange ℓ).product (by simp)
  · apply List.Nodup.map
    · intro p q h
      simpa using h
    · exact (List.nodup_finRange k).product (by simp)
  · intro x hx hy
    obtain ⟨p, -, rfl⟩ := List.mem_map.mp hx
    obtain ⟨q, -, h⟩ := List.mem_map.mp hy
    exact absurd h (by simp)

theorem mem_idxList (x : Idx ℓ k) : x ∈ idxList ℓ k := by
  rcases x with l | ⟨j, b⟩
  · apply List.mem_append_left
    refine List.mem_flatMap.mpr ⟨l.var, List.mem_finRange _, ?_⟩
    rcases l with ⟨v, b⟩
    cases b <;> simp
  · apply List.mem_append_right
    refine List.mem_flatMap.mpr ⟨j, List.mem_finRange _, ?_⟩
    cases b <;> simp

/-! ### `reduceRaw` computes the abstract construction -/

theorem reduceRaw_fst (φ : Formula ℓ k) :
    (reduceRaw ℓ φ.toRaw).1 = (idxList ℓ k).map (numOf φ) := by
  dsimp only [reduceRaw]
  rw [length_toRaw, idxList, List.map_append, List.map_flatMap, List.map_flatMap]
  congr 1
  · symm
    apply flatMap_finRange_eq_flatMap_range
    intro i
    simp [numOf_inl_eq]
  · symm
    apply flatMap_finRange_eq_flatMap_range
    intro j
    simp [numOf_inr_eq]

theorem reduceRaw_snd (φ : Formula ℓ k) :
    (reduceRaw ℓ φ.toRaw).2 = targetOf ℓ k := by
  show rawTarget ℓ φ.toRaw.length = targetOf ℓ k
  rw [length_toRaw, targetOf_eq_rawTarget]

/-! ### Bridging Finset sums and sublist sums -/

/-- For a duplicate-free complete enumeration `xs` of an index type, subsets
summing to `t` correspond exactly to sublists of `xs.map f` summing to `t`.
(The list side is the standard "the input is a multiset of numbers" reading of
subset sum.) -/
theorem exists_finset_sum_iff_sublist_sum {ι : Type*} [DecidableEq ι]
    {xs : List ι} (hnd : xs.Nodup) (hc : ∀ x, x ∈ xs) (f : ι → ℕ) (t : ℕ) :
    (∃ S : Finset ι, ∑ x ∈ S, f x = t) ↔ ∃ l, l <+ xs.map f ∧ l.sum = t := by
  constructor
  · rintro ⟨S, rfl⟩
    refine ⟨(xs.filter (· ∈ S)).map f, List.filter_sublist.map f, ?_⟩
    have hnd' : (xs.filter (· ∈ S)).Nodup := hnd.filter _
    have hSet : (xs.filter (· ∈ S)).toFinset = S := by
      ext a
      simp [hc a]
    calc ((xs.filter (· ∈ S)).map f).sum
        = ∑ x ∈ (xs.filter (· ∈ S)).toFinset, f x := (List.sum_toFinset f hnd').symm
      _ = ∑ x ∈ S, f x := by rw [hSet]
  · rintro ⟨l, hl, rfl⟩
    obtain ⟨l', hl', rfl⟩ := List.sublist_map_iff.mp hl
    exact ⟨l'.toFinset, List.sum_toFinset f (hl'.nodup hnd)⟩

/-! ### The main list-level theorem -/

/-- **List-level correctness of the reduction.**  A 3CNF formula is
satisfiable iff some **sublist** of the numbers output by `reduceRaw` sums to
the output target — the reduction, viewed purely as a function on data,
is correct. -/
theorem satisfiable_iff_sublistSum (φ : Formula ℓ k) :
    φ.Satisfiable ↔
      ∃ l, l <+ (reduceRaw ℓ φ.toRaw).1 ∧ l.sum = (reduceRaw ℓ φ.toRaw).2 := by
  rw [satisfiable_iff_subsetSum, reduceRaw_fst φ, reduceRaw_snd φ]
  exact exists_finset_sum_iff_sublist_sum idxList_nodup mem_idxList (numOf φ)
    (targetOf ℓ k)
