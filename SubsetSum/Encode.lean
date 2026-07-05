/-
Copyright (c) 2026. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: sness
-/
import SubsetSum.Backward

/-!
# The no-carry bridge: from digit vectors to natural numbers

We read a digit vector `v : Col ℓ k → ℕ` as an actual natural number in base
10 (`encode`), digits enumerated by `colList` in little-endian order.

Two facts make the digit-vector arguments transfer to ℕ:

* `encode_sum` — encoding is linear: the encode of a (pointwise) sum of digit
  vectors is the sum of their encodes.  This holds *unconditionally* because
  no truncation happens; "carrying" only threatens the converse direction.
* `encode_inj` — encoding is injective on vectors all of whose digits are
  `< 10` (uniqueness of base-10 representation).  Since every column of every
  chosen sum is at most 5 (`colSum_varCol_le_two`, `colSum_clauseCol_le_five`)
  and every target digit is at most 3, equality of encoded numbers forces
  equality of every digit column — this is the textbook "no carries can occur"
  argument made precise.
-/

variable {ℓ k : ℕ}

/-- The canonical enumeration of the digit columns: variable columns in the
low-order digits, then clause columns. -/
def colList (ℓ k : ℕ) : List (Col ℓ k) :=
  ((List.finRange ℓ).map Sum.inl) ++ ((List.finRange k).map Sum.inr)

theorem mem_colList (c : Col ℓ k) : c ∈ colList ℓ k := by
  rcases c with i | j
  · exact List.mem_append_left _ (List.mem_map_of_mem (List.mem_finRange i))
  · exact List.mem_append_right _ (List.mem_map_of_mem (List.mem_finRange j))

/-- Read the digits of `v` along the column list `cs`, little-endian, base 10. -/
def encodeAux (v : Col ℓ k → ℕ) : List (Col ℓ k) → ℕ
  | [] => 0
  | c :: cs => v c + 10 * encodeAux v cs

/-- Read a digit vector as a natural number (base 10). -/
def encode (v : Col ℓ k → ℕ) : ℕ :=
  encodeAux v (colList ℓ k)

theorem encodeAux_zero (cs : List (Col ℓ k)) :
    encodeAux (fun _ => 0) cs = 0 := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp [encodeAux, ih]

theorem encodeAux_add (u w : Col ℓ k → ℕ) (cs : List (Col ℓ k)) :
    encodeAux (fun c => u c + w c) cs = encodeAux u cs + encodeAux w cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
      simp only [encodeAux]
      rw [ih]
      ring

/-- Encoding is linear in the digit vector: sums of digit vectors encode to
sums of numbers.  (No hypotheses: overflow would only break injectivity,
not linearity.) -/
theorem encodeAux_sum {α : Type*} [DecidableEq α] (S : Finset α)
    (f : α → Col ℓ k → ℕ) (cs : List (Col ℓ k)) :
    encodeAux (fun c => ∑ x ∈ S, f x c) cs = ∑ x ∈ S, encodeAux (f x) cs := by
  induction S using Finset.induction_on with
  | empty => simp [encodeAux_zero]
  | insert x S hx ih =>
      have hfun : (fun c => ∑ y ∈ insert x S, f y c)
          = fun c => f x c + ∑ y ∈ S, f y c := by
        funext c
        rw [Finset.sum_insert hx]
      rw [hfun, encodeAux_add, ih, Finset.sum_insert hx]

theorem encode_sum {α : Type*} [DecidableEq α] (S : Finset α)
    (f : α → Col ℓ k → ℕ) :
    encode (fun c => ∑ x ∈ S, f x c) = ∑ x ∈ S, encode (f x) :=
  encodeAux_sum S f (colList ℓ k)

/-- Uniqueness of bounded base-10 representations, along a fixed column list:
if all digits are `< 10`, equal encodings force equal digits. -/
theorem encodeAux_injOn (u w : Col ℓ k → ℕ) (cs : List (Col ℓ k))
    (hu : ∀ c ∈ cs, u c < 10) (hw : ∀ c ∈ cs, w c < 10)
    (h : encodeAux u cs = encodeAux w cs) :
    ∀ c ∈ cs, u c = w c := by
  induction cs with
  | nil =>
      intro c hc
      cases hc
  | cons c cs ih =>
      simp only [encodeAux] at h
      have hu0 : u c < 10 := hu c (List.mem_cons_self ..)
      have hw0 : w c < 10 := hw c (List.mem_cons_self ..)
      have hhead : u c = w c := by omega
      have htail : encodeAux u cs = encodeAux w cs := by omega
      intro c' hc'
      rcases List.mem_cons.mp hc' with rfl | hc'
      · exact hhead
      · exact ih (fun d hd => hu d (List.mem_cons_of_mem _ hd))
          (fun d hd => hw d (List.mem_cons_of_mem _ hd)) htail c' hc'

/-- Encoding is injective on digit vectors with all digits `< 10`. -/
theorem encode_inj {u w : Col ℓ k → ℕ} (hu : ∀ c, u c < 10) (hw : ∀ c, w c < 10)
    (h : encode u = encode w) : u = w :=
  funext fun c =>
    encodeAux_injOn u w (colList ℓ k) (fun c _ => hu c) (fun c _ => hw c) h
      c (mem_colList c)
