/-
Copyright (c) 2026 sness. All rights reserved.
Released under Apache 2.0 license.

# PTime.List — polynomial-time list operations

First real consumers of `PolyTimeFun.fix`. The workhorse is the tree-level
reverse-append loop `revAppendT` (state `node rest acc`; one element moves
from `rest` to `acc` per iteration — a pure rotation, so state size is
conserved). From it: `List.reverseAux`, `List.reverse`, and `List.append`
are polynomial-time.

Also provides `fixReaches_of_measure`, the measure-parameterized helper for
building `FixReaches` transcripts of loops driven by a decreasing measure
(used by upcoming arithmetic loops; `revAppendT` gets a sharper direct proof).
-/
import PTime.Encode
import PTime.Fix

namespace PTime

variable {α : Type*}

/-! ## Transcripts from a decreasing measure -/

/-- Build a `FixReaches` transcript from a decreasing measure: if from every
state satisfying the invariant `P` (all of size ≤ `m`) the body either halts
or steps to another `P`-state of strictly smaller measure `μ`, then the loop
terminates from any `P`-state within `μ s + 1` iterations. -/
theorem fixReaches_of_measure {F : PTree → PTree} {m : ℕ}
    (P : PTree → Prop) (μ : PTree → ℕ)
    (hsize : ∀ s, P s → s.numNodes ≤ m)
    (hstep : ∀ s, P s →
      F s = .nil ∨
      (∃ r, F s = .node () .nil r) ∨
      (∃ a b r, F s = .node () (.node () a b) r ∧ P r ∧ μ r < μ s)) :
    ∀ s, P s → ∃ z k, k ≤ μ s + 1 ∧ FixReaches F m s z k := by
  have main : ∀ n s, μ s ≤ n → P s → ∃ z k, k ≤ μ s + 1 ∧ FixReaches F m s z k := by
    intro n
    induction n with
    | zero =>
      intro s hμ hP
      rcases hstep s hP with h | ⟨r, h⟩ | ⟨a, b, r, h, hPr, hμr⟩
      · exact ⟨.nil, 1, by omega, .halt_nil s (hsize s hP) h⟩
      · exact ⟨r, 1, by omega, .halt s r (hsize s hP) h⟩
      · exact absurd (hμr.trans_le hμ) (Nat.not_lt_zero _)
    | succ n ih =>
      intro s hμ hP
      rcases hstep s hP with h | ⟨r, h⟩ | ⟨a, b, r, h, hPr, hμr⟩
      · exact ⟨.nil, 1, by omega, .halt_nil s (hsize s hP) h⟩
      · exact ⟨r, 1, by omega, .halt s r (hsize s hP) h⟩
      · obtain ⟨z, k, hk, hr⟩ := ih r (by omega) hPr
        exact ⟨z, k + 1, by omega, .step s a b r z k (hsize s hP) h hr⟩
  exact fun s hP => main (μ s) s le_rfl hP

/-! ## The reverse-append loop -/

/-- Tree-level reverse-append: on input `node rest acc` (encoded lists), moves
the elements of `rest` onto the front of `acc`. (`nil` input is junk ↦ `nil`.) -/
def revAppendT : PTree → PTree
  | .nil => .nil
  | .node _ .nil acc => acc
  | .node _ (.node _ hd tl) acc => revAppendT (.node () tl (.node () hd acc))
termination_by x => (treeLeft x).numNodes
decreasing_by
  simp only [treeLeft, Tree.numNodes]
  omega

/-- One step of the reverse-append loop, in the exact shape produced by
`PolyTimeFun.cond`: halt with `acc` when `rest` is exhausted, else rotate one
element from `rest` to `acc` and continue. -/
def revAppendStep : PTree → PTree := fun s =>
  if treeLeft s = Tree.nil then Tree.node () .nil (treeRight s)
  else Tree.node () (.node () .nil .nil)
    (Tree.node () (treeRight (treeLeft s))
      (Tree.node () (treeLeft (treeLeft s)) (treeRight s)))

theorem polyTimeFun_revAppendStep : PolyTimeFun revAppendStep := by
  unfold revAppendStep
  exact PolyTimeFun.cond
    (polyTimeFun_const_nil.node polyTimeFun_right)
    ((polyTimeFun_const (.node () .nil .nil)).node
      ((polyTimeFun_right.comp polyTimeFun_left).node
        ((polyTimeFun_left.comp polyTimeFun_left).node polyTimeFun_right)))

/-- The loop transcript for `revAppendT`: from any state of size ≤ `m`, the
loop reaches `revAppendT x` within `|rest| + 1` iterations, and every state
size is conserved (rotation), hence stays ≤ `m`. -/
theorem revAppendT_reaches : ∀ (x : PTree) (m : ℕ), x.numNodes ≤ m →
    ∃ k, k ≤ (treeLeft x).numNodes + 1 ∧
      FixReaches revAppendStep m x (revAppendT x) k
  | .nil, m, hm => by
    refine ⟨1, by simp [treeLeft], ?_⟩
    rw [revAppendT]
    exact FixReaches.halt _ _ hm (by simp [revAppendStep, treeLeft, treeRight])
  | .node _ .nil acc, m, hm => by
    refine ⟨1, by simp [treeLeft], ?_⟩
    rw [revAppendT]
    exact FixReaches.halt _ _ hm (by simp [revAppendStep, treeLeft, treeRight])
  | .node _ (.node _ hd tl) acc, m, hm => by
    have hm' : (Tree.node () tl (Tree.node () hd acc) : PTree).numNodes ≤ m := by
      simp only [Tree.numNodes] at hm ⊢
      omega
    obtain ⟨k, hk, hr⟩ := revAppendT_reaches (.node () tl (.node () hd acc)) m hm'
    refine ⟨k + 1, ?_, ?_⟩
    · simp only [treeLeft, Tree.numNodes] at hk ⊢
      omega
    · rw [revAppendT]
      exact FixReaches.step _ .nil .nil _ _ k hm
        (by simp [revAppendStep, treeLeft, treeRight]) hr
termination_by x => (treeLeft x).numNodes
decreasing_by
  simp only [treeLeft, Tree.numNodes]
  omega

theorem polyTimeFun_revAppendT : PolyTimeFun revAppendT := by
  refine PolyTimeFun.fix (F := revAppendStep) (I := fun n => n + 1) (S := fun n => n)
    polyTimeFun_revAppendStep (PolyBounded.id.add (PolyBounded.const 1)) PolyBounded.id
    (fun x => ?_)
  obtain ⟨k, hk, hr⟩ := revAppendT_reaches x x.numNodes le_rfl
  have hleft : (treeLeft x).numNodes ≤ x.numNodes := by
    match x with
    | .nil => simp [treeLeft]
    | .node _ l r =>
      simp only [treeLeft, Tree.numNodes]
      omega
  refine ⟨k, ?_, hr⟩
  show k ≤ x.numNodes + 1
  omega

/-! ## Lifting to `List` -/

theorem revAppendT_encode [PolyCodable α] (l acc : List α) :
    revAppendT (.node () (encodeList l) (encodeList acc)) =
      encodeList (l.reverseAux acc) := by
  induction l generalizing acc with
  | nil => rw [encodeList, revAppendT, List.reverseAux]
  | cons a l ih =>
    rw [encodeList, revAppendT, List.reverseAux]
    exact ih (a :: acc)

theorem polyTimeFun₂_reverseAux [PolyCodable α] :
    PolyTimeFun₂ (fun l acc : List α => l.reverseAux acc) := by
  refine ⟨revAppendT, polyTimeFun_revAppendT, fun p => ?_⟩
  exact revAppendT_encode p.1 p.2

theorem polyTimeFun₁_reverse [PolyCodable α] :
    PolyTimeFun₁ (List.reverse : List α → List α) := by
  have h : PolyTimeFun₁ (fun l : List α => l.reverseAux []) :=
    PolyTimeFun₂.comp₂ polyTimeFun₂_reverseAux polyTimeFun₁_id
      (polyTimeFun₁_const ([] : List α))
  exact h.congr fun l => rfl

theorem polyTimeFun₂_append [PolyCodable α] :
    PolyTimeFun₂ (fun l l' : List α => l ++ l') := by
  have h : PolyTimeFun₁ (fun p : List α × List α => (p.1.reverse).reverseAux p.2) :=
    PolyTimeFun₂.comp₂ polyTimeFun₂_reverseAux
      (PolyTimeFun₁.comp polyTimeFun₁_reverse polyTimeFun₁_fst) polyTimeFun₁_snd
  exact h.congr fun p => by simp [List.reverseAux_eq, List.reverse_reverse]

/-- The reverse-append loop never grows its input (each step is a pure
rotation; the base cases project). -/
theorem revAppendT_size : ∀ x : PTree, (revAppendT x).numNodes ≤ x.numNodes
  | .nil => by
    rw [revAppendT]
  | .node _ .nil acc => by
    rw [revAppendT]
    simp only [Tree.numNodes]
    omega
  | .node _ (.node _ hd tl) acc => by
    rw [revAppendT]
    have := revAppendT_size (.node () tl (.node () hd acc))
    simp only [Tree.numNodes] at this ⊢
    omega
termination_by x => (treeLeft x).numNodes
decreasing_by
  simp only [treeLeft, Tree.numNodes]
  omega

end PTime
