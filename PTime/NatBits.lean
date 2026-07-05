/-
Copyright (c) 2026 sness. All rights reserved.
Released under Apache 2.0 license.

# PTime.NatBits — bit-list view of binary naturals; ripple-carry addition (spec)

Under the aligned encodings, a natural number *is* its little-endian bit list:
`encodeNat n = encodeList (natBits n)` (`encodeNat_eq`). Binary addition is
specified as the structural ripple-carry `bitsAdd` on bit lists; the
mathematical core is `bitsAdd_natBits`:

    bitsAdd c (natBits m) (natBits n) = natBits (m + n + c.toNat)

The tree-level `fix` loop computing `bitsAdd` (hence `ℕ` addition, giving
`PolyTimeFun₂ (· + ·)`) is the next increment; its correctness proof will be
purely structural, citing `bitsAdd_natBits` + `encodeNat_eq` for the math.
-/
import PTime.Encode

namespace PTime

/-! ## Bits of a natural -/

/-- Little-endian bits of a natural (canonical: no trailing `false`).
Mirrors `encodeNat`'s recursion exactly. -/
def natBits : ℕ → List Bool
  | 0 => []
  | n + 1 => decide ((n + 1) % 2 = 1) :: natBits ((n + 1) / 2)
termination_by n => n
decreasing_by exact Nat.div_lt_self (Nat.succ_pos _) Nat.one_lt_two

theorem natBits_zero : natBits 0 = [] := by rw [natBits]

theorem natBits_pos {k : ℕ} (hk : 0 < k) :
    natBits k = decide (k % 2 = 1) :: natBits (k / 2) := by
  match k, hk with
  | k + 1, _ => rw [natBits]

theorem natBits_one : natBits 1 = [true] := by
  rw [natBits_pos Nat.one_pos]
  simp [natBits_zero]

/-- The Bool instance's `encode` is `encodeBool`. -/
theorem encode_bool_def (b : Bool) : (encode b : PTree) = encodeBool b := rfl

/-- A number is its bit list: `encodeNat` factors through `encodeList ∘ natBits`. -/
theorem encodeNat_eq : ∀ n : ℕ, encodeNat n = encodeList (natBits n)
  | 0 => by rw [encodeNat, natBits_zero, encodeList]
  | n + 1 => by
    rw [encodeNat, natBits_pos (Nat.succ_pos n), encodeList,
      encodeNat_eq ((n + 1) / 2)]
    rcases Nat.mod_two_eq_zero_or_one (n + 1) with h | h <;>
      simp [h, encode_bool_def, encodeBool]
termination_by n => n
decreasing_by exact Nat.div_lt_self (Nat.succ_pos _) Nat.one_lt_two

/-- Value of a little-endian bit list. -/
def ofBits : List Bool → ℕ
  | [] => 0
  | b :: bs => b.toNat + 2 * ofBits bs

theorem ofBits_natBits : ∀ n : ℕ, ofBits (natBits n) = n
  | 0 => by rw [natBits_zero]; rfl
  | n + 1 => by
    rw [natBits_pos (Nat.succ_pos n), ofBits, ofBits_natBits ((n + 1) / 2)]
    rcases Nat.mod_two_eq_zero_or_one (n + 1) with h | h
    · rw [h]
      simp
      omega
    · rw [h]
      simp
      omega
termination_by n => n
decreasing_by exact Nat.div_lt_self (Nat.succ_pos _) Nat.one_lt_two

/-! ## Ripple-carry addition on bit lists -/

/-- Ripple-carry addition of little-endian bit lists with carry-in `c`. -/
def bitsAdd : Bool → List Bool → List Bool → List Bool
  | c, [], [] => if c then [true] else []
  | c, [], y :: ys => (xor c y) :: bitsAdd (c && y) [] ys
  | c, x :: xs, [] => (xor c x) :: bitsAdd (c && x) xs []
  | c, x :: xs, y :: ys =>
      (xor (xor x y) c) :: bitsAdd ((x && y) || ((x || y) && c)) xs ys

/-- Adding a carry into a single number (left list empty). -/
theorem bitsAdd_nil_left : ∀ (n : ℕ) (c : Bool),
    bitsAdd c [] (natBits n) = natBits (n + c.toNat)
  | 0, c => by
    cases c <;> simp [natBits_zero, bitsAdd, natBits_one]
  | n + 1, c => by
    cases c with
    | false =>
      have ih := bitsAdd_nil_left ((n + 1) / 2) false
      simp only [Bool.toNat_false, Nat.add_zero] at ih ⊢
      rw [natBits_pos (Nat.succ_pos n)]
      simp [bitsAdd, ih]
    | true =>
      have ihF := bitsAdd_nil_left ((n + 1) / 2) false
      have ihT := bitsAdd_nil_left ((n + 1) / 2) true
      simp only [Bool.toNat_false, Bool.toNat_true, Nat.add_zero] at ihF ihT ⊢
      rw [natBits_pos (Nat.succ_pos n)]
      rcases Nat.mod_two_eq_zero_or_one (n + 1) with h | h
      · have e1 : (n + 1 + 1) % 2 = 1 := by omega
        have e2 : (n + 1 + 1) / 2 = (n + 1) / 2 := by omega
        rw [natBits_pos (k := n + 1 + 1) (by omega), e1, e2]
        simp [bitsAdd, h, ihF]
      · have e1 : (n + 1 + 1) % 2 = 0 := by omega
        have e2 : (n + 1 + 1) / 2 = (n + 1) / 2 + 1 := by omega
        rw [natBits_pos (k := n + 1 + 1) (by omega), e1, e2]
        simp [bitsAdd, h, ihT]
termination_by n _ => n
decreasing_by all_goals exact Nat.div_lt_self (Nat.succ_pos _) Nat.one_lt_two

/-- Adding a carry into a single number (right list empty). -/
theorem bitsAdd_nil_right : ∀ (m : ℕ) (c : Bool),
    bitsAdd c (natBits m) [] = natBits (m + c.toNat)
  | 0, c => by
    cases c <;> simp [natBits_zero, bitsAdd, natBits_one]
  | m + 1, c => by
    cases c with
    | false =>
      have ih := bitsAdd_nil_right ((m + 1) / 2) false
      simp only [Bool.toNat_false, Nat.add_zero] at ih ⊢
      rw [natBits_pos (Nat.succ_pos m)]
      simp [bitsAdd, ih]
    | true =>
      have ihF := bitsAdd_nil_right ((m + 1) / 2) false
      have ihT := bitsAdd_nil_right ((m + 1) / 2) true
      simp only [Bool.toNat_false, Bool.toNat_true, Nat.add_zero] at ihF ihT ⊢
      rw [natBits_pos (Nat.succ_pos m)]
      rcases Nat.mod_two_eq_zero_or_one (m + 1) with h | h
      · have e1 : (m + 1 + 1) % 2 = 1 := by omega
        have e2 : (m + 1 + 1) / 2 = (m + 1) / 2 := by omega
        rw [natBits_pos (k := m + 1 + 1) (by omega), e1, e2]
        simp [bitsAdd, h, ihF]
      · have e1 : (m + 1 + 1) % 2 = 0 := by omega
        have e2 : (m + 1 + 1) / 2 = (m + 1) / 2 + 1 := by omega
        rw [natBits_pos (k := m + 1 + 1) (by omega), e1, e2]
        simp [bitsAdd, h, ihT]
termination_by m _ => m
decreasing_by all_goals exact Nat.div_lt_self (Nat.succ_pos _) Nat.one_lt_two

/-- The mathematical core: ripple-carry addition of bit lists computes
addition of naturals (with carry-in). -/
theorem bitsAdd_natBits : ∀ (m n : ℕ) (c : Bool),
    bitsAdd c (natBits m) (natBits n) = natBits (m + n + c.toNat)
  | 0, n, c => by
    rw [natBits_zero, bitsAdd_nil_left n c]
    congr 1
    omega
  | m + 1, 0, c => by
    rw [natBits_zero, bitsAdd_nil_right (m + 1) c]
  | m + 1, n + 1, c => by
    have ihF := bitsAdd_natBits ((m + 1) / 2) ((n + 1) / 2) false
    have ihT := bitsAdd_natBits ((m + 1) / 2) ((n + 1) / 2) true
    simp only [Bool.toNat_false, Bool.toNat_true, Nat.add_zero] at ihF ihT
    rw [natBits_pos (Nat.succ_pos m), natBits_pos (Nat.succ_pos n)]
    rcases Nat.mod_two_eq_zero_or_one (m + 1) with h1 | h1 <;>
      rcases Nat.mod_two_eq_zero_or_one (n + 1) with h2 | h2 <;> cases c <;>
        simp only [Bool.toNat_false, Bool.toNat_true, Nat.add_zero]
    · -- r1 = 0, r2 = 0, c = 0: bit 0, no carry
      have e1 : (m + 1 + (n + 1)) % 2 = 0 := by omega
      have e2 : (m + 1 + (n + 1)) / 2 = (m + 1) / 2 + (n + 1) / 2 := by omega
      rw [natBits_pos (k := m + 1 + (n + 1)) (by omega), e1, e2]
      simp [bitsAdd, h1, h2, ihF]
    · -- r1 = 0, r2 = 0, c = 1: bit 1, no carry
      have e1 : (m + 1 + (n + 1) + 1) % 2 = 1 := by omega
      have e2 : (m + 1 + (n + 1) + 1) / 2 = (m + 1) / 2 + (n + 1) / 2 := by omega
      rw [natBits_pos (k := m + 1 + (n + 1) + 1) (by omega), e1, e2]
      simp [bitsAdd, h1, h2, ihF]
    · -- r1 = 0, r2 = 1, c = 0: bit 1, no carry
      have e1 : (m + 1 + (n + 1)) % 2 = 1 := by omega
      have e2 : (m + 1 + (n + 1)) / 2 = (m + 1) / 2 + (n + 1) / 2 := by omega
      rw [natBits_pos (k := m + 1 + (n + 1)) (by omega), e1, e2]
      simp [bitsAdd, h1, h2, ihF]
    · -- r1 = 0, r2 = 1, c = 1: bit 0, carry
      have e1 : (m + 1 + (n + 1) + 1) % 2 = 0 := by omega
      have e2 : (m + 1 + (n + 1) + 1) / 2 = (m + 1) / 2 + (n + 1) / 2 + 1 := by
        omega
      rw [natBits_pos (k := m + 1 + (n + 1) + 1) (by omega), e1, e2]
      simp [bitsAdd, h1, h2, ihT]
    · -- r1 = 1, r2 = 0, c = 0: bit 1, no carry
      have e1 : (m + 1 + (n + 1)) % 2 = 1 := by omega
      have e2 : (m + 1 + (n + 1)) / 2 = (m + 1) / 2 + (n + 1) / 2 := by omega
      rw [natBits_pos (k := m + 1 + (n + 1)) (by omega), e1, e2]
      simp [bitsAdd, h1, h2, ihF]
    · -- r1 = 1, r2 = 0, c = 1: bit 0, carry
      have e1 : (m + 1 + (n + 1) + 1) % 2 = 0 := by omega
      have e2 : (m + 1 + (n + 1) + 1) / 2 = (m + 1) / 2 + (n + 1) / 2 + 1 := by
        omega
      rw [natBits_pos (k := m + 1 + (n + 1) + 1) (by omega), e1, e2]
      simp [bitsAdd, h1, h2, ihT]
    · -- r1 = 1, r2 = 1, c = 0: bit 0, carry
      have e1 : (m + 1 + (n + 1)) % 2 = 0 := by omega
      have e2 : (m + 1 + (n + 1)) / 2 = (m + 1) / 2 + (n + 1) / 2 + 1 := by omega
      rw [natBits_pos (k := m + 1 + (n + 1)) (by omega), e1, e2]
      simp [bitsAdd, h1, h2, ihT]
    · -- r1 = 1, r2 = 1, c = 1: bit 1, carry
      have e1 : (m + 1 + (n + 1) + 1) % 2 = 1 := by omega
      have e2 : (m + 1 + (n + 1) + 1) / 2 = (m + 1) / 2 + (n + 1) / 2 + 1 := by
        omega
      rw [natBits_pos (k := m + 1 + (n + 1) + 1) (by omega), e1, e2]
      simp [bitsAdd, h1, h2, ihT]
termination_by m n _ => m + n
decreasing_by all_goals omega

/-- Smoke test through the theorem: 5 + 7 = 12 at the bit level. -/
example : bitsAdd false (natBits 5) (natBits 7) = natBits 12 := by
  rw [bitsAdd_natBits]
  norm_num

end PTime
