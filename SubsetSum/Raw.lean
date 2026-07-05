/-
Copyright (c) 2026. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: sness
-/
import SubsetSum.Main

/-!
# The reduction as a first-order function on plain data

`SubsetSum.Main` proves correctness of the reduction stated over the dependent
index types `Formula ℓ k`, `Idx ℓ k`.  Toward the complexity half of the
NP-completeness proof (see the roadmap note), this file re-expresses the
reduction as a function on *plain, non-dependent data* — the kind of object a
computability/complexity framework can talk about:

* a raw literal is `ℕ × Bool`, a raw clause a triple of raw literals, a raw
  formula a `List RawClause`;
* `reduceRaw ℓ φ : List ℕ × ℕ` produces the list of constructed numbers
  (two per variable, two slacks per clause) and the target.

Numbers are built digit-by-digit via `fromDigits` (little-endian base 10),
mirroring `encodeAux`, so the agreement proof with the abstract construction
(`SubsetSum.RawAgree`) is a pointwise comparison of digit lists.

This file also proves the *polynomial output-size bounds*: `reduceRaw`
emits `2ℓ + 2k` numbers, each below `10 ^ (ℓ + k)`.
-/

/-- A raw literal: variable index and polarity. -/
abbrev RawLit := ℕ × Bool

/-- A raw 3-clause: exactly three literal slots. -/
abbrev RawClause := RawLit × RawLit × RawLit

/-- A raw 3CNF formula. -/
abbrev RawFormula := List RawClause

/-- Membership of a literal in a raw clause (as a `Bool`). -/
def RawClause.has (c : RawClause) (p : RawLit) : Bool :=
  c.1 = p ∨ c.2.1 = p ∨ c.2.2 = p

/-- Read a little-endian list of base-10 digits as a number
(the plain-data mirror of `encodeAux`). -/
def fromDigits : List ℕ → ℕ
  | [] => 0
  | d :: ds => d + 10 * fromDigits ds

theorem fromDigits_lt {ds : List ℕ} (h : ∀ d ∈ ds, d < 10) :
    fromDigits ds < 10 ^ ds.length := by
  induction ds with
  | nil => simp [fromDigits]
  | cons d ds ih =>
      have hd : d < 10 := h d (List.mem_cons_self ..)
      have htail : fromDigits ds < 10 ^ ds.length :=
        ih fun x hx => h x (List.mem_cons_of_mem _ hx)
      calc fromDigits (d :: ds) = d + 10 * fromDigits ds := rfl
        _ < 10 * (fromDigits ds + 1) := by omega
        _ ≤ 10 * 10 ^ ds.length := by
            exact Nat.mul_le_mul_left 10 (by omega)
        _ = 10 ^ (d :: ds).length := by
            rw [List.length_cons, pow_succ, Nat.mul_comm]

/-- Digit of the number for literal `(i, b)` at column position `c`
(positions `0..ℓ-1` are variable columns, `ℓ..ℓ+k-1` clause columns). -/
def rawLitDigit (ℓ : ℕ) (φ : RawFormula) (i : ℕ) (b : Bool) (c : ℕ) : ℕ :=
  if c < ℓ then (if c = i then 1 else 0)
  else (φ[c - ℓ]?).elim 0 fun cl => if cl.has (i, b) then 1 else 0

/-- Digit of the slack number of clause `j` at column position `c`. -/
def rawSlackDigit (ℓ j c : ℕ) : ℕ :=
  if c = ℓ + j then 1 else 0

/-- Digit of the target at column position `c`. -/
def rawTargetDigit (ℓ c : ℕ) : ℕ :=
  if c < ℓ then 1 else 3

/-- The number constructed for literal `(i, b)`. -/
def rawLitNum (ℓ : ℕ) (φ : RawFormula) (i : ℕ) (b : Bool) : ℕ :=
  fromDigits ((List.range (ℓ + φ.length)).map (rawLitDigit ℓ φ i b))

/-- The slack number of clause `j` (both slacks are equal). -/
def rawSlackNum (ℓ k j : ℕ) : ℕ :=
  fromDigits ((List.range (ℓ + k)).map (rawSlackDigit ℓ j))

/-- The target number. -/
def rawTarget (ℓ k : ℕ) : ℕ :=
  fromDigits ((List.range (ℓ + k)).map (rawTargetDigit ℓ))

/-- **The reduction, as a plain function on data**: from a variable count and
a raw formula to the list of constructed numbers and the target.  Order:
`y₀, z₀, y₁, z₁, …` then `g₀, h₀, g₁, h₁, …`. -/
def reduceRaw (ℓ : ℕ) (φ : RawFormula) : List ℕ × ℕ :=
  ((List.range ℓ).flatMap
      (fun i => [rawLitNum ℓ φ i true, rawLitNum ℓ φ i false])
    ++ (List.range φ.length).flatMap
      (fun j => [rawSlackNum ℓ φ.length j, rawSlackNum ℓ φ.length j]),
   rawTarget ℓ φ.length)

/-! ## Polynomial output-size bounds -/

theorem length_reduceRaw (ℓ : ℕ) (φ : RawFormula) :
    (reduceRaw ℓ φ).1.length = 2 * ℓ + 2 * φ.length := by
  simp [reduceRaw, List.length_flatMap, List.map_const', Nat.two_mul]
  ring

theorem rawLitDigit_lt (ℓ : ℕ) (φ : RawFormula) (i : ℕ) (b : Bool) (c : ℕ) :
    rawLitDigit ℓ φ i b c < 10 := by
  unfold rawLitDigit
  split
  · split <;> omega
  · cases φ[c - ℓ]? with
    | none => simp
    | some cl =>
        simp only [Option.elim_some]
        split <;> omega

theorem rawLitNum_lt (ℓ : ℕ) (φ : RawFormula) (i : ℕ) (b : Bool) :
    rawLitNum ℓ φ i b < 10 ^ (ℓ + φ.length) := by
  have h := fromDigits_lt (ds := (List.range (ℓ + φ.length)).map (rawLitDigit ℓ φ i b))
    (by
      intro d hd
      obtain ⟨c, -, rfl⟩ := List.mem_map.mp hd
      exact rawLitDigit_lt ℓ φ i b c)
  simpa [rawLitNum] using h

theorem rawSlackNum_lt (ℓ k j : ℕ) : rawSlackNum ℓ k j < 10 ^ (ℓ + k) := by
  have h := fromDigits_lt (ds := (List.range (ℓ + k)).map (rawSlackDigit ℓ j))
    (by
      intro d hd
      obtain ⟨c, -, rfl⟩ := List.mem_map.mp hd
      unfold rawSlackDigit
      split <;> omega)
  simpa [rawSlackNum] using h

theorem rawTarget_lt (ℓ k : ℕ) : rawTarget ℓ k < 10 ^ (ℓ + k) := by
  have h := fromDigits_lt (ds := (List.range (ℓ + k)).map (rawTargetDigit ℓ))
    (by
      intro d hd
      obtain ⟨c, -, rfl⟩ := List.mem_map.mp hd
      unfold rawTargetDigit
      split <;> omega)
  simpa [rawTarget] using h

/-- Every number output by the reduction is below `10 ^ (ℓ + k)` — so all
outputs have bit-length `O(ℓ + k)`: the reduction's output size is polynomial
(indeed quadratic) in the instance size. -/
theorem reduceRaw_mem_lt (ℓ : ℕ) (φ : RawFormula) :
    ∀ n ∈ (reduceRaw ℓ φ).1, n < 10 ^ (ℓ + φ.length) := by
  intro n hn
  simp only [reduceRaw, List.mem_append, List.mem_flatMap, List.mem_range,
    List.mem_cons, List.not_mem_nil, or_false] at hn
  rcases hn with ⟨i, -, rfl | rfl⟩ | ⟨j, -, rfl | rfl⟩
  · exact rawLitNum_lt ℓ φ i true
  · exact rawLitNum_lt ℓ φ i false
  · exact rawSlackNum_lt ℓ φ.length j
  · exact rawSlackNum_lt ℓ φ.length j
