/-
Copyright (c) 2026 sness. All rights reserved.
Released under Apache 2.0 license.

# PTime.NatMul — schoolbook multiplication, stage 1: body + step lemmas

Shift-and-add over the multiplier's bits, REUSING the proven addition
function `addT` inside the loop body — the compositionality dividend of the
framework (the body of one `fix` loop may call any previously-proven
poly-time function).

Loop state: `s = node ms (node v acc)` where `ms` is the remaining bit list
of the multiplier `m`, and `v`/`acc` are *canonical* binary numbers (the
current shifted multiplicand `n·2^i` and the running sum). Canonicity is
maintained by construction: `shiftT` guards the zero case, and `addT` maps
canonical inputs to canonical outputs (`addT_encodeNat`).

Stage 2 (transcripts + assembly to `polyTimeFun₂_mul`) requires an ADDITIVE
size bound on `addT` for the junk-input analysis — see the ARCH doc note on
the `Φ = |s| + |carry|` potential for the addition loop.
-/
import PTime.NatAdd

namespace PTime

/-! ## Doubling a canonical binary number -/

/-- Double a canonical binary number: prepend a `false` bit, guarding the
zero case (so canonicity is preserved). -/
def shiftT (l : PTree) : PTree := if l = .nil then .nil else .node () .nil l

theorem polyTimeFun_shiftT : PolyTimeFun shiftT := by
  unfold shiftT
  exact PolyTimeFun.condOn polyTimeFun_id polyTimeFun_const_nil
    (polyTimeFun_const_nil.node polyTimeFun_id)

theorem shiftT_encodeNat (v : ℕ) : shiftT (encodeNat v) = encodeNat (2 * v) := by
  match v with
  | 0 =>
    have h0 : encodeNat 0 = Tree.nil := by rw [encodeNat]
    simp [shiftT, h0]
  | v + 1 =>
    rw [encodeNat_eq (v + 1), encodeNat_eq (2 * (v + 1))]
    rw [natBits_pos (k := 2 * (v + 1)) (by omega)]
    have e1 : (2 * (v + 1)) % 2 = 0 := by omega
    have e2 : (2 * (v + 1)) / 2 = v + 1 := by omega
    rw [e1, e2]
    have h3 : encodeList (natBits (v + 1)) ≠ Tree.nil := by
      rw [natBits_pos (Nat.succ_pos v), encodeList]
      simp
    rw [encodeList]
    simp [shiftT, h3, encode_bool_def, encodeBool]

/-! ## The loop body -/

/-- One step of the shift-and-add loop: halt with the accumulator when the
multiplier bits are exhausted; otherwise consume one bit, double the
multiplicand, and add it to the accumulator iff the bit was set. -/
def mulStep (s : PTree) : PTree :=
  if treeLeft s = .nil then .node () .nil (treeRight (treeRight s))
  else
    .node () mkBit
      (.node () (tailOr (treeLeft s))
        (.node () (shiftT (treeLeft (treeRight s)))
          (if treeLeft (treeLeft s) = .nil then treeRight (treeRight s)
           else addT (.node () (treeRight (treeRight s)) (treeLeft (treeRight s))))))

theorem polyTimeFun_mulStep : PolyTimeFun mulStep := by
  unfold mulStep
  exact PolyTimeFun.condOn polyTimeFun_left
    (polyTimeFun_const_nil.node (polyTimeFun_right.comp polyTimeFun_right))
    ((polyTimeFun_const mkBit).node
      ((polyTimeFun_tailOr.comp polyTimeFun_left).node
        ((polyTimeFun_shiftT.comp (polyTimeFun_left.comp polyTimeFun_right)).node
          (PolyTimeFun.condOn (polyTimeFun_left.comp polyTimeFun_left)
            (polyTimeFun_right.comp polyTimeFun_right)
            (polyTimeFun_addT.comp
              ((polyTimeFun_right.comp polyTimeFun_right).node
                (polyTimeFun_left.comp polyTimeFun_right)))))))

/-! ## Semantic step lemmas -/

/-- The encoded multiplication loop state. -/
def encStateM (ms : List Bool) (v a : ℕ) : PTree :=
  .node () (encodeList ms) (.node () (encodeNat v) (encodeNat a))

theorem mulStep_halt (v a : ℕ) :
    mulStep (encStateM [] v a) = .node () .nil (encodeNat a) := by
  simp [mulStep, encStateM, encodeList, treeLeft, treeRight]

theorem mulStep_false (ms : List Bool) (v a : ℕ) :
    mulStep (encStateM (false :: ms) v a)
      = .node () mkBit (encStateM ms (2 * v) a) := by
  simp [mulStep, encStateM, encodeList, encodeBool, tailOr, treeLeft, treeRight,
    shiftT_encodeNat, encode_bool_def]

theorem mulStep_true (ms : List Bool) (v a : ℕ) :
    mulStep (encStateM (true :: ms) v a)
      = .node () mkBit (encStateM ms (2 * v) (a + v)) := by
  simp [mulStep, encStateM, encodeList, encodeBool, tailOr, treeLeft, treeRight,
    shiftT_encodeNat, encode_bool_def, mkBit, addT_encodeNat]

/-! ## The value specification -/

/-- Specification of the shift-and-add loop at the level of values. -/
def mulAccVal : List Bool → ℕ → ℕ → ℕ
  | [], _, a => a
  | b :: ms, v, a => mulAccVal ms (2 * v) (if b then a + v else a)

theorem mulAccVal_eq : ∀ (ms : List Bool) (v a : ℕ),
    mulAccVal ms v a = a + ofBits ms * v
  | [], v, a => by simp [mulAccVal, ofBits]
  | b :: ms, v, a => by
    rw [mulAccVal, mulAccVal_eq ms (2 * v) _, ofBits]
    cases b <;> simp <;> ring

/-- Shift-and-add over the multiplier's bits computes multiplication. -/
theorem mulAccVal_natBits (m n : ℕ) : mulAccVal (natBits m) n 0 = m * n := by
  rw [mulAccVal_eq, ofBits_natBits]
  ring

end PTime
