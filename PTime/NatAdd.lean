/-
Copyright (c) 2026 sness. All rights reserved.
Released under Apache 2.0 license.

# PTime.NatAdd — the ripple-carry addition loop, stage 1: body + step lemmas

Loop state layout (all components encoded):

    s = node c (node xs (node ys acc))

`c` a bit (carry), `xs`/`ys` the remaining bit lists (little-endian), `acc`
the output bits accumulated in reverse. One `addStep` application either

* halts (`node nil s`) when `c = 0 ∧ xs = [] ∧ ys = []`, or
* consumes one head-bit from each nonempty list, pushes the full-adder output
  bit onto `acc`, and continues (`node mkBit newState`).

The semantic step lemmas `addStep_halt/flush/left/right/both` mirror
`bitsAdd`'s equations exactly, so stage 2's loop transcript will be a clean
structural induction, with `bitsAdd_natBits` (PTime.NatBits) supplying the
arithmetic. Dispatch plumbing is handled once and for all by
`PolyTimeFun.condOn`; `headOr`/`tailOr` collapse the empty/cons cases so the
body needs no per-shape branches beyond the halt test and the full-adder
table `addBits3`.
-/
import PTime.NatBits
import PTime.Fix
import PTime.List

namespace PTime

/-- The `true` bit / continue marker: `node nil nil`. -/
def mkBit : PTree := .node () .nil .nil

/-! ## Head/tail with defaults -/

/-- Head of an encoded list, or `nil` for the empty list. -/
def headOr (l : PTree) : PTree := if l = .nil then .nil else treeLeft l

/-- Tail of an encoded list, or `nil` for the empty list. -/
def tailOr (l : PTree) : PTree := if l = .nil then .nil else treeRight l

theorem polyTimeFun_headOr : PolyTimeFun headOr := by
  unfold headOr
  exact PolyTimeFun.condOn polyTimeFun_id polyTimeFun_const_nil polyTimeFun_left

theorem polyTimeFun_tailOr : PolyTimeFun tailOr := by
  unfold tailOr
  exact PolyTimeFun.condOn polyTimeFun_id polyTimeFun_const_nil polyTimeFun_right

/-! ## The full-adder table -/

/-- Full-adder on encoded bits: input `node c (node x y)`, output
`node bit carry`. Two cases pass the third bit through unexamined
(`c=0,x=0 ↦ (y,0)` and `c=1,x=1 ↦ (y,1)`), the rest are constants. -/
def addBits3 (t : PTree) : PTree :=
  if treeLeft t = .nil then
    if treeLeft (treeRight t) = .nil then
      .node () (treeRight (treeRight t)) .nil
    else
      if treeRight (treeRight t) = .nil then .node () mkBit .nil
      else .node () .nil mkBit
  else
    if treeLeft (treeRight t) = .nil then
      if treeRight (treeRight t) = .nil then .node () mkBit .nil
      else .node () .nil mkBit
    else
      .node () (treeRight (treeRight t)) mkBit

theorem polyTimeFun_addBits3 : PolyTimeFun addBits3 := by
  unfold addBits3
  exact PolyTimeFun.condOn polyTimeFun_left
    (PolyTimeFun.condOn (polyTimeFun_left.comp polyTimeFun_right)
      ((polyTimeFun_right.comp polyTimeFun_right).node polyTimeFun_const_nil)
      (PolyTimeFun.condOn (polyTimeFun_right.comp polyTimeFun_right)
        (polyTimeFun_const (.node () mkBit .nil))
        (polyTimeFun_const (.node () .nil mkBit))))
    (PolyTimeFun.condOn (polyTimeFun_left.comp polyTimeFun_right)
      (PolyTimeFun.condOn (polyTimeFun_right.comp polyTimeFun_right)
        (polyTimeFun_const (.node () mkBit .nil))
        (polyTimeFun_const (.node () .nil mkBit)))
      ((polyTimeFun_right.comp polyTimeFun_right).node (polyTimeFun_const mkBit)))

/-! ## The loop body -/

/-- The full-adder input triple assembled from a state. -/
def addTriple (s : PTree) : PTree :=
  .node () (treeLeft s)
    (.node () (headOr (treeLeft (treeRight s)))
      (headOr (treeLeft (treeRight (treeRight s)))))

theorem polyTimeFun_addTriple : PolyTimeFun addTriple := by
  unfold addTriple
  exact polyTimeFun_left.node
    ((polyTimeFun_headOr.comp (polyTimeFun_left.comp polyTimeFun_right)).node
      (polyTimeFun_headOr.comp (polyTimeFun_left.comp
        (polyTimeFun_right.comp polyTimeFun_right))))

/-- One consuming step: new carry, tails, and the output bit pushed on `acc`. -/
def addStepState (s : PTree) : PTree :=
  .node () (treeRight (addBits3 (addTriple s)))
    (.node () (tailOr (treeLeft (treeRight s)))
      (.node () (tailOr (treeLeft (treeRight (treeRight s))))
        (.node () (treeLeft (addBits3 (addTriple s)))
          (treeRight (treeRight (treeRight s))))))

theorem polyTimeFun_addStepState : PolyTimeFun addStepState := by
  unfold addStepState
  exact (polyTimeFun_right.comp (polyTimeFun_addBits3.comp polyTimeFun_addTriple)).node
    ((polyTimeFun_tailOr.comp (polyTimeFun_left.comp polyTimeFun_right)).node
      ((polyTimeFun_tailOr.comp (polyTimeFun_left.comp
          (polyTimeFun_right.comp polyTimeFun_right))).node
        ((polyTimeFun_left.comp (polyTimeFun_addBits3.comp polyTimeFun_addTriple)).node
          (polyTimeFun_right.comp (polyTimeFun_right.comp polyTimeFun_right)))))

/-- The loop body: halt (with the state unchanged) iff carry clear and both
lists exhausted, else perform one consuming step. -/
def addStep (s : PTree) : PTree :=
  if treeLeft s = .nil then
    if treeLeft (treeRight s) = .nil then
      if treeLeft (treeRight (treeRight s)) = .nil then
        .node () .nil s
      else .node () mkBit (addStepState s)
    else .node () mkBit (addStepState s)
  else .node () mkBit (addStepState s)

theorem polyTimeFun_addStep : PolyTimeFun addStep := by
  unfold addStep
  have hstep : PolyTimeFun (fun s => Tree.node () mkBit (addStepState s)) :=
    (polyTimeFun_const mkBit).node polyTimeFun_addStepState
  exact PolyTimeFun.condOn polyTimeFun_left
    (PolyTimeFun.condOn (polyTimeFun_left.comp polyTimeFun_right)
      (PolyTimeFun.condOn (polyTimeFun_left.comp
          (polyTimeFun_right.comp polyTimeFun_right))
        (polyTimeFun_const_nil.node polyTimeFun_id)
        hstep)
      hstep)
    hstep

/-! ## Semantic step lemmas (mirroring `bitsAdd`) -/

/-- The encoded loop state. -/
def encState (c : Bool) (xs ys acc : List Bool) : PTree :=
  .node () (encodeBool c)
    (.node () (encodeList xs) (.node () (encodeList ys) (encodeList acc)))

theorem addStep_halt (acc : List Bool) :
    addStep (encState false [] [] acc) = .node () .nil (encState false [] [] acc) := by
  simp [addStep, encState, encodeBool, encodeList, treeLeft, treeRight]

theorem addStep_flush (acc : List Bool) :
    addStep (encState true [] [] acc)
      = .node () mkBit (encState false [] [] (true :: acc)) := by
  simp [addStep, addStepState, addTriple, addBits3, headOr, tailOr, encState,
    encodeBool, encodeList, mkBit, treeLeft, treeRight, encode_bool_def]

theorem addStep_left (c x : Bool) (xs acc : List Bool) :
    addStep (encState c (x :: xs) [] acc)
      = .node () mkBit (encState (c && x) xs [] ((xor c x) :: acc)) := by
  cases c <;> cases x <;>
    simp [addStep, addStepState, addTriple, addBits3, headOr, tailOr, encState,
      encodeBool, encodeList, mkBit, treeLeft, treeRight, encode_bool_def]

theorem addStep_right (c y : Bool) (ys acc : List Bool) :
    addStep (encState c [] (y :: ys) acc)
      = .node () mkBit (encState (c && y) [] ys ((xor c y) :: acc)) := by
  cases c <;> cases y <;>
    simp [addStep, addStepState, addTriple, addBits3, headOr, tailOr, encState,
      encodeBool, encodeList, mkBit, treeLeft, treeRight, encode_bool_def]

theorem addStep_both (c x y : Bool) (xs ys acc : List Bool) :
    addStep (encState c (x :: xs) (y :: ys) acc)
      = .node () mkBit
          (encState ((x && y) || ((x || y) && c)) xs ys
            ((xor (xor x y) c) :: acc)) := by
  cases c <;> cases x <;> cases y <;>
    simp [addStep, addStepState, addTriple, addBits3, headOr, tailOr, encState,
      encodeBool, encodeList, mkBit, treeLeft, treeRight, encode_bool_def]

/-! ## Stage 2: termination measure and size bounds (junk-input analysis)

`TimeBound` quantifies over ALL inputs, so the loop transcript must exist for
arbitrary (junk) trees, not just encoded states. The measure
`μAdd = 2·(|xs| + |ys|) + |c|` decreases strictly at every consuming step —
weighting the lists by 2 absorbs the carry flipping 0 → 1, which can only
happen when a list cell is consumed. State size grows by at most 6 per step,
so `|s| + 6·μAdd s` is a loop invariant. -/

/-- Termination measure for the addition loop. -/
def μAdd (s : PTree) : ℕ :=
  2 * ((treeLeft (treeRight s)).numNodes + (treeLeft (treeRight (treeRight s))).numNodes)
    + (treeLeft s).numNodes

theorem numNodes_pos {l : PTree} (h : l ≠ .nil) : 1 ≤ l.numNodes := by
  match l with
  | .nil => exact absurd rfl h
  | .node _ a b =>
    simp only [Tree.numNodes]
    omega

theorem tailOr_le (l : PTree) : (tailOr l).numNodes ≤ l.numNodes := by
  match l with
  | .nil => simp [tailOr]
  | .node u a b =>
    have hb : tailOr (Tree.node u a b) = b := by simp [tailOr, treeRight]
    rw [hb]
    simp only [Tree.numNodes]
    omega

theorem tailOr_lt {l : PTree} (h : l ≠ .nil) : (tailOr l).numNodes < l.numNodes := by
  match l with
  | .nil => exact absurd rfl h
  | .node u a b =>
    have hb : tailOr (Tree.node u a b) = b := by simp [tailOr, treeRight]
    rw [hb]
    simp only [Tree.numNodes]
    omega

theorem headOr_tailOr_le (l : PTree) :
    (headOr l).numNodes + (tailOr l).numNodes ≤ l.numNodes := by
  match l with
  | .nil => simp [headOr, tailOr]
  | .node u a b =>
    have h1 : headOr (Tree.node u a b) = a := by simp [headOr, treeLeft]
    have h2 : tailOr (Tree.node u a b) = b := by simp [tailOr, treeRight]
    rw [h1, h2]
    simp only [Tree.numNodes]
    omega

theorem proj_sum_le (s : PTree) :
    (treeLeft s).numNodes + (treeLeft (treeRight s)).numNodes
      + (treeLeft (treeRight (treeRight s))).numNodes
      + (treeRight (treeRight (treeRight s))).numNodes ≤ s.numNodes := by
  match s with
  | .nil => simp [treeLeft, treeRight]
  | .node _ c .nil =>
    simp only [treeLeft, treeRight, Tree.numNodes]
    omega
  | .node _ c (.node _ x .nil) =>
    simp only [treeLeft, treeRight, Tree.numNodes]
    omega
  | .node _ c (.node _ x (.node _ y a)) =>
    simp only [treeLeft, treeRight, Tree.numNodes]
    omega

theorem μAdd_le (s : PTree) : μAdd s ≤ 2 * s.numNodes := by
  have := proj_sum_le s
  simp only [μAdd]
  omega

/-- The carry output of the full adder is at most one node. -/
theorem addBits3_carry_le (t : PTree) : (treeRight (addBits3 t)).numNodes ≤ 1 := by
  unfold addBits3
  repeat' split
  all_goals simp [mkBit, treeRight, Tree.numNodes]

/-- With both input bits `nil`, the carry output is `nil`. -/
theorem addBits3_carry_nil (c : PTree) :
    treeRight (addBits3 (.node () c (.node () .nil .nil))) = .nil := by
  unfold addBits3
  split <;> simp [treeLeft, treeRight, mkBit]

/-- The bit output of the full adder is at most `headOr ys` plus one node. -/
theorem addBits3_bit_le (s : PTree) :
    (treeLeft (addBits3 (addTriple s))).numNodes
      ≤ (headOr (treeLeft (treeRight (treeRight s)))).numNodes + 1 := by
  unfold addBits3 addTriple
  repeat' split
  all_goals simp only [mkBit, treeLeft, treeRight, Tree.numNodes]
  all_goals omega

/-- Dispatch: any non-halting input takes the consuming branch. -/
theorem addStep_of_not_halt (s : PTree)
    (h : ¬(treeLeft s = .nil ∧ treeLeft (treeRight s) = .nil
        ∧ treeLeft (treeRight (treeRight s)) = .nil)) :
    addStep s = .node () (.node () .nil .nil) (addStepState s) := by
  unfold addStep
  by_cases h1 : treeLeft s = .nil
  · by_cases h2 : treeLeft (treeRight s) = .nil
    · by_cases h3 : treeLeft (treeRight (treeRight s)) = .nil
      · exact absurd ⟨h1, h2, h3⟩ h
      · simp [h1, h2, h3, mkBit]
    · simp [h1, h2, mkBit]
  · simp [h1, mkBit]

/-- Dispatch: halting inputs return the state unchanged. -/
theorem addStep_of_halt (s : PTree)
    (h1 : treeLeft s = .nil) (h2 : treeLeft (treeRight s) = .nil)
    (h3 : treeLeft (treeRight (treeRight s)) = .nil) :
    addStep s = .node () .nil s := by
  simp [addStep, h1, h2, h3]

/-- One step grows the state by at most 6 nodes (junk inputs included). -/
theorem addStepState_size (s : PTree) :
    (addStepState s).numNodes ≤ s.numNodes + 6 := by
  have h1 := addBits3_carry_le (addTriple s)
  have h2 := addBits3_bit_le s
  have h3 := headOr_tailOr_le (treeLeft (treeRight (treeRight s)))
  have h4 := tailOr_le (treeLeft (treeRight s))
  have h5 := proj_sum_le s
  simp only [addStepState, Tree.numNodes]
  omega

/-- The measure strictly decreases at every consuming step (junk included). -/
theorem μAdd_dec (s : PTree)
    (h : ¬(treeLeft s = .nil ∧ treeLeft (treeRight s) = .nil
        ∧ treeLeft (treeRight (treeRight s)) = .nil)) :
    μAdd (addStepState s) < μAdd s := by
  have hc := addBits3_carry_le (addTriple s)
  have htnil : tailOr (Tree.nil : PTree) = Tree.nil := by simp [tailOr]
  have hμ' : μAdd (addStepState s)
      = 2 * ((tailOr (treeLeft (treeRight s))).numNodes
          + (tailOr (treeLeft (treeRight (treeRight s)))).numNodes)
        + (treeRight (addBits3 (addTriple s))).numNodes := by
    simp [μAdd, addStepState, treeLeft, treeRight]
  by_cases hx : treeLeft (treeRight s) = .nil
  · by_cases hy : treeLeft (treeRight (treeRight s)) = .nil
    · -- both lists empty: the carry must be nonempty, and it clears
      have hcne : treeLeft s ≠ .nil := fun hcnil => h ⟨hcnil, hx, hy⟩
      have htr : addTriple s = .node () (treeLeft s) (.node () .nil .nil) := by
        simp [addTriple, hx, hy, headOr]
      have hc0 : treeRight (addBits3 (addTriple s)) = .nil := by
        rw [htr]; exact addBits3_carry_nil _
      have hcpos := numNodes_pos hcne
      rw [hx, hy, htnil, hc0] at hμ'
      simp only [Tree.numNodes] at hμ'
      rw [hμ']
      simp only [μAdd]
      omega
    · -- ys nonempty: it loses a cell
      have hlt := tailOr_lt hy
      have hle := tailOr_le (treeLeft (treeRight s))
      rw [hμ']
      simp only [μAdd]
      omega
  · -- xs nonempty: it loses a cell
    have hlt := tailOr_lt hx
    have hle := tailOr_le (treeLeft (treeRight (treeRight s)))
    rw [hμ']
    simp only [μAdd]
    omega

/-! ## Stage 2: the total loop function and its transcripts -/

/-- Fuel-based total loop function (fuel ≥ μAdd always suffices). -/
def addLoopAux : ℕ → PTree → PTree
  | 0, s => s
  | fuel + 1, s =>
    if treeLeft s = .nil ∧ treeLeft (treeRight s) = .nil
        ∧ treeLeft (treeRight (treeRight s)) = .nil then s
    else addLoopAux fuel (addStepState s)

/-- The addition loop as a total function. -/
def addLoopT (s : PTree) : PTree := addLoopAux (μAdd s + 1) s

/-- Junk-input transcript: from any state (with enough fuel and size budget),
the loop reaches `addLoopAux fuel s` within `μAdd s + 1` iterations. -/
theorem addLoopAux_reaches : ∀ (fuel : ℕ) (s : PTree) (m : ℕ),
    μAdd s < fuel → s.numNodes + 6 * μAdd s ≤ m →
    ∃ k, k ≤ μAdd s + 1 ∧ FixReaches addStep m s (addLoopAux fuel s) k := by
  intro fuel
  induction fuel with
  | zero => intro s m h; exact absurd h (Nat.not_lt_zero _)
  | succ fuel ih =>
    intro s m hμ hP
    rw [addLoopAux]
    by_cases hh : (treeLeft s = .nil ∧ treeLeft (treeRight s) = .nil
        ∧ treeLeft (treeRight (treeRight s)) = .nil)
    · rw [if_pos hh]
      exact ⟨1, by omega, FixReaches.halt s s (by omega)
        (addStep_of_halt s hh.1 hh.2.1 hh.2.2)⟩
    · rw [if_neg hh]
      have hF := addStep_of_not_halt s hh
      have hsize := addStepState_size s
      have hdec := μAdd_dec s hh
      obtain ⟨k, hk, hr⟩ := ih (addStepState s) m (by omega) (by omega)
      exact ⟨k + 1, by omega,
        FixReaches.step s .nil .nil (addStepState s) _ k (by omega) hF hr⟩

theorem addLoopT_reaches (x : PTree) :
    ∃ k, k ≤ μAdd x + 1 ∧
      FixReaches addStep (x.numNodes + 6 * μAdd x) x (addLoopT x) k :=
  addLoopAux_reaches (μAdd x + 1) x _ (Nat.lt_succ_self _) le_rfl

/-! ## Stage 2: the semantic transcript -/

theorem encodeBool_size_le (b : Bool) : (encodeBool b).numNodes ≤ 1 := by
  cases b <;> simp [encodeBool, Tree.numNodes]

theorem encodeList_cons_size {α : Type*} [PolyCodable α] (a : α) (l : List α) :
    (encodeList (a :: l)).numNodes
      = (encode a).numNodes + (encodeList l).numNodes + 1 := by
  simp [encodeList, Tree.numNodes]

theorem μAdd_encState (c : Bool) (xs ys acc : List Bool) :
    μAdd (encState c xs ys acc)
      = 2 * ((encodeList xs).numNodes + (encodeList ys).numNodes)
        + (encodeBool c).numNodes := by
  simp [μAdd, encState, treeLeft, treeRight]

/-- Semantic step: carry flush. -/
theorem addStepState_flush (acc : List Bool) :
    addStepState (encState true [] [] acc) = encState false [] [] (true :: acc) := by
  simp [addStepState, addTriple, addBits3, headOr, tailOr, encState, encodeBool,
    encodeList, mkBit, treeLeft, treeRight, encode_bool_def]

/-- Semantic step: left list only. -/
theorem addStepState_left (c x : Bool) (xs acc : List Bool) :
    addStepState (encState c (x :: xs) [] acc)
      = encState (c && x) xs [] ((xor c x) :: acc) := by
  cases c <;> cases x <;>
    simp [addStepState, addTriple, addBits3, headOr, tailOr, encState, encodeBool,
      encodeList, mkBit, treeLeft, treeRight, encode_bool_def]

/-- Semantic step: right list only. -/
theorem addStepState_right (c y : Bool) (ys acc : List Bool) :
    addStepState (encState c [] (y :: ys) acc)
      = encState (c && y) [] ys ((xor c y) :: acc) := by
  cases c <;> cases y <;>
    simp [addStepState, addTriple, addBits3, headOr, tailOr, encState, encodeBool,
      encodeList, mkBit, treeLeft, treeRight, encode_bool_def]

/-- Semantic step: both lists. -/
theorem addStepState_both (c x y : Bool) (xs ys acc : List Bool) :
    addStepState (encState c (x :: xs) (y :: ys) acc)
      = encState ((x && y) || ((x || y) && c)) xs ys ((xor (xor x y) c) :: acc) := by
  cases c <;> cases x <;> cases y <;>
    simp [addStepState, addTriple, addBits3, headOr, tailOr, encState, encodeBool,
      encodeList, mkBit, treeLeft, treeRight, encode_bool_def]

/-- The loop computes `bitsAdd`, accumulating output bits in reverse. -/
theorem addLoopAux_spec : ∀ (fuel : ℕ) (c : Bool) (xs ys acc : List Bool),
    μAdd (encState c xs ys acc) < fuel →
    addLoopAux fuel (encState c xs ys acc)
      = encState false [] [] ((bitsAdd c xs ys).reverseAux acc) := by
  intro fuel
  induction fuel with
  | zero => intro c xs ys acc h; exact absurd h (Nat.not_lt_zero _)
  | succ fuel ih =>
    intro c xs ys acc h
    rw [μAdd_encState] at h
    match c, xs, ys with
    | false, [], [] =>
      rw [addLoopAux,
        if_pos ⟨by simp [encState, encodeBool, treeLeft],
          by simp [encState, encodeList, treeLeft, treeRight],
          by simp [encState, encodeList, treeLeft, treeRight]⟩]
      simp [bitsAdd]
    | true, [], [] =>
      rw [addLoopAux,
        if_neg (by simp [encState, encodeBool, treeLeft]),
        addStepState_flush]
      rw [ih false [] [] (true :: acc) (by
        rw [μAdd_encState]
        simp_all [encodeList, encodeBool, Tree.numNodes])]
      simp [bitsAdd]
    | c, x :: xs, [] =>
      rw [addLoopAux,
        if_neg (by
          simp [encState, encodeList, encodeBool, treeLeft, treeRight]),
        addStepState_left]
      rw [ih (c && x) xs [] ((xor c x) :: acc) (by
        rw [μAdd_encState]
        have h1 := encodeBool_size_le c
        have h2 := encodeBool_size_le (c && x)
        have h3 := encodeBool_size_le x
        rw [encodeList_cons_size, encode_bool_def] at h
        omega)]
      simp [bitsAdd]
    | c, [], y :: ys =>
      rw [addLoopAux,
        if_neg (by
          simp [encState, encodeList, encodeBool, treeLeft, treeRight]),
        addStepState_right]
      rw [ih (c && y) [] ys ((xor c y) :: acc) (by
        rw [μAdd_encState]
        have h1 := encodeBool_size_le c
        have h2 := encodeBool_size_le (c && y)
        have h3 := encodeBool_size_le y
        rw [encodeList_cons_size, encode_bool_def] at h
        omega)]
      simp [bitsAdd]
    | c, x :: xs, y :: ys =>
      rw [addLoopAux,
        if_neg (by
          simp [encState, encodeList, encodeBool, treeLeft, treeRight]),
        addStepState_both]
      rw [ih _ xs ys ((xor (xor x y) c) :: acc) (by
        rw [μAdd_encState]
        have h1 := encodeBool_size_le c
        have h2 := encodeBool_size_le ((x && y) || ((x || y) && c))
        have h3 := encodeBool_size_le x
        have h4 := encodeBool_size_le y
        rw [encodeList_cons_size, encodeList_cons_size, encode_bool_def,
          encode_bool_def] at h
        omega)]
      simp [bitsAdd]

theorem addLoopT_spec (c : Bool) (xs ys acc : List Bool) :
    addLoopT (encState c xs ys acc)
      = encState false [] [] ((bitsAdd c xs ys).reverseAux acc) :=
  addLoopAux_spec _ c xs ys acc (Nat.lt_succ_self _)

/-! ## Stage 2: assembly -/

theorem polyTimeFun_addLoopT : PolyTimeFun addLoopT := by
  refine PolyTimeFun.fix (F := addStep) (I := fun n => 2 * n + 1)
    (S := fun n => 13 * n + 13) polyTimeFun_addStep
    ⟨3, 1, fun n => by show 2 * n + 1 ≤ 3 * (n + 1) ^ 1; simp only [pow_one]; omega⟩
    ⟨13, 1, fun n => by show 13 * n + 13 ≤ 13 * (n + 1) ^ 1; simp only [pow_one]; omega⟩
    (fun x => ?_)
  obtain ⟨k, hk, hr⟩ := addLoopT_reaches x
  have h1 := μAdd_le x
  refine ⟨k, ?_, hr.mono ?_⟩
  · show k ≤ 2 * x.numNodes + 1
    omega
  · show x.numNodes + 6 * μAdd x ≤ 13 * x.numNodes + 13
    omega

/-- Tree-level list reversal (via the reverse-append loop). -/
def reverseT (l : PTree) : PTree := revAppendT (.node () l .nil)

theorem polyTimeFun_reverseT : PolyTimeFun reverseT := by
  unfold reverseT
  exact polyTimeFun_revAppendT.comp (polyTimeFun_id.node polyTimeFun_const_nil)

/-- Binary addition as a tree function: build the initial loop state from an
encoded pair, run the loop, extract the accumulator, reverse it. -/
def addT (p : PTree) : PTree :=
  reverseT (treeRight (treeRight (treeRight
    (addLoopT (.node () .nil
      (.node () (treeLeft p) (.node () (treeRight p) .nil)))))))

theorem polyTimeFun_addT : PolyTimeFun addT := by
  unfold addT
  exact polyTimeFun_reverseT.comp
    ((polyTimeFun_right.comp (polyTimeFun_right.comp polyTimeFun_right)).comp
      (polyTimeFun_addLoopT.comp
        (polyTimeFun_const_nil.node
          (polyTimeFun_left.node (polyTimeFun_right.node polyTimeFun_const_nil)))))

theorem addT_encodeNat (m n : ℕ) :
    addT (.node () (encodeNat m) (encodeNat n)) = encodeNat (m + n) := by
  unfold addT
  rw [encodeNat_eq m, encodeNat_eq n, encodeNat_eq (m + n)]
  simp only [treeLeft, treeRight]
  have h0 : (Tree.node () Tree.nil (Tree.node () (encodeList (natBits m))
      (Tree.node () (encodeList (natBits n)) Tree.nil)) : PTree)
      = encState false (natBits m) (natBits n) [] := rfl
  rw [h0, addLoopT_spec]
  show reverseT (treeRight (treeRight (treeRight (encState false [] []
    ((bitsAdd false (natBits m) (natBits n)).reverseAux []))))) = _
  simp only [encState, treeRight]
  unfold reverseT
  rw [show (Tree.node ()
      (encodeList ((bitsAdd false (natBits m) (natBits n)).reverseAux []))
      Tree.nil : PTree)
    = Tree.node ()
      (encodeList ((bitsAdd false (natBits m) (natBits n)).reverseAux []))
      (encodeList ([] : List Bool)) from rfl]
  rw [revAppendT_encode]
  congr 1
  simp [List.reverseAux_eq, List.reverse_reverse, bitsAdd_natBits]

/-- **Binary addition is polynomial-time.** -/
theorem polyTimeFun₂_add : PolyTimeFun₂ (fun m n : ℕ => m + n) :=
  ⟨addT, polyTimeFun_addT, fun p => addT_encodeNat p.1 p.2⟩

/-- Smoke test through the framework. -/
example : addT (.node () (encodeNat 5) (encodeNat 7)) = encodeNat 12 :=
  addT_encodeNat 5 7

/-! ## The Φ potential: an additive size bound for `addT`

The loose per-step bound (`+6`) is fine for addition itself, but iterating
`addT` through another loop's accumulator (multiplication!) compounds
multiplicative bounds exponentially on junk inputs. The repair: on full-spine
("quad") states, **`Φ(s) = |s| + |carry-slot|` never increases** — the carry
weight absorbs the flush's `+1`. This yields `|addT p| ≤ |p| + 5`. -/

theorem headOr_tailOr_succ_le {l : PTree} (h : l ≠ .nil) :
    (headOr l).numNodes + (tailOr l).numNodes + 1 ≤ l.numNodes := by
  match l with
  | .nil => exact absurd rfl h
  | .node u a b =>
    have h1 : headOr (Tree.node u a b) = a := by simp [headOr, treeLeft]
    have h2 : tailOr (Tree.node u a b) = b := by simp [tailOr, treeRight]
    rw [h1, h2]
    simp only [Tree.numNodes]
    omega

/-- Φ-monotonicity of one step on quad states (junk components included). -/
theorem addStepState_phi (c xs ys acc : PTree)
    (h : ¬(c = Tree.nil ∧ xs = Tree.nil ∧ ys = Tree.nil)) :
    (addStepState (.node () c (.node () xs (.node () ys acc)))).numNodes
      + (treeLeft (addStepState (.node () c (.node () xs (.node () ys acc))))).numNodes
      ≤ (Tree.node () c (.node () xs (.node () ys acc))).numNodes + c.numNodes := by
  have hss : addStepState (.node () c (.node () xs (.node () ys acc)))
      = .node () (treeRight (addBits3 (.node () c (.node () (headOr xs) (headOr ys)))))
          (.node () (tailOr xs)
            (.node () (tailOr ys)
              (.node () (treeLeft (addBits3
                (.node () c (.node () (headOr xs) (headOr ys))))) acc))) := by
    simp [addStepState, addTriple, treeLeft, treeRight]
  rw [hss]
  simp only [treeLeft, Tree.numNodes]
  have hmk : (mkBit : PTree).numNodes = 1 := rfl
  by_cases hc : c = Tree.nil
  · have hc0 : c.numNodes = 0 := by rw [hc]; rfl
    by_cases hhx : headOr xs = Tree.nil
    · -- (bit, carry) = (headOr ys, nil)
      have hb : addBits3 (.node () c (.node () (headOr xs) (headOr ys)))
          = .node () (headOr ys) .nil := by
        rw [hc, hhx]
        unfold addBits3
        simp [treeLeft, treeRight]
      rw [hb]
      simp only [treeLeft, treeRight, Tree.numNodes]
      have hxy : xs ≠ Tree.nil ∨ ys ≠ Tree.nil := by
        by_cases h1 : xs = Tree.nil
        · exact Or.inr fun h2 => h ⟨hc, h1, h2⟩
        · exact Or.inl h1
      have hty := headOr_tailOr_le ys
      rcases hxy with h1 | h1
      · have h2 := tailOr_lt h1
        have h3 := tailOr_le ys
        omega
      · have h2 := headOr_tailOr_succ_le h1
        have h3 := tailOr_le xs
        omega
    · have hxs : xs ≠ Tree.nil := fun hxn => hhx (by rw [hxn]; simp [headOr])
      by_cases hhy : headOr ys = Tree.nil
      · -- (bit, carry) = (mkBit, nil)
        have hb : addBits3 (.node () c (.node () (headOr xs) (headOr ys)))
            = .node () mkBit .nil := by
          rw [hc]
          unfold addBits3
          simp [treeLeft, treeRight, hhx, hhy]
        rw [hb]
        simp only [treeLeft, treeRight, Tree.numNodes]
        have h1 := headOr_tailOr_succ_le hxs
        have h2 := numNodes_pos hhx
        have h3 := tailOr_le ys
        omega
      · -- (bit, carry) = (nil, mkBit)
        have hys : ys ≠ Tree.nil := fun hyn => hhy (by rw [hyn]; simp [headOr])
        have hb : addBits3 (.node () c (.node () (headOr xs) (headOr ys)))
            = .node () .nil mkBit := by
          rw [hc]
          unfold addBits3
          simp [treeLeft, treeRight, hhx, hhy]
        rw [hb]
        simp only [treeLeft, treeRight, Tree.numNodes]
        have h1 := headOr_tailOr_succ_le hxs
        have h2 := numNodes_pos hhx
        have h3 := headOr_tailOr_succ_le hys
        have h4 := numNodes_pos hhy
        omega
  · have hcp := numNodes_pos hc
    by_cases hhx : headOr xs = Tree.nil
    · by_cases hhy : headOr ys = Tree.nil
      · -- (bit, carry) = (mkBit, nil)
        have hb : addBits3 (.node () c (.node () (headOr xs) (headOr ys)))
            = .node () mkBit .nil := by
          unfold addBits3
          simp [treeLeft, treeRight, hc, hhx, hhy]
        rw [hb]
        simp only [treeLeft, treeRight, Tree.numNodes]
        have h1 := tailOr_le xs
        have h2 := tailOr_le ys
        omega
      · -- (bit, carry) = (nil, mkBit)
        have hys : ys ≠ Tree.nil := fun hyn => hhy (by rw [hyn]; simp [headOr])
        have hb : addBits3 (.node () c (.node () (headOr xs) (headOr ys)))
            = .node () .nil mkBit := by
          unfold addBits3
          simp [treeLeft, treeRight, hc, hhx, hhy]
        rw [hb]
        simp only [treeLeft, treeRight, Tree.numNodes]
        have h1 := tailOr_le xs
        have h2 := headOr_tailOr_succ_le hys
        have h3 := numNodes_pos hhy
        omega
    · -- (bit, carry) = (headOr ys, mkBit)
      have hxs : xs ≠ Tree.nil := fun hxn => hhx (by rw [hxn]; simp [headOr])
      have hb : addBits3 (.node () c (.node () (headOr xs) (headOr ys)))
          = .node () (headOr ys) mkBit := by
        unfold addBits3
        simp [treeLeft, treeRight, hc, hhx]
      rw [hb]
      simp only [treeLeft, treeRight, Tree.numNodes]
      have h1 := headOr_tailOr_succ_le hxs
      have h2 := numNodes_pos hhx
      have h3 := headOr_tailOr_le ys
      omega

/-- Full-spine ("quad") states: what `addStepState` always produces and what
the `addT` wrapper always feeds the loop. -/
def IsQuad (s : PTree) : Prop :=
  ∃ c xs ys acc, s = .node () c (.node () xs (.node () ys acc))

theorem addStepState_isQuad (s : PTree) : IsQuad (addStepState s) :=
  ⟨_, _, _, _, rfl⟩

/-- Φ never increases along the loop (quad states). -/
theorem addLoopAux_phi : ∀ (fuel : ℕ) (s : PTree), IsQuad s →
    (addLoopAux fuel s).numNodes + (treeLeft (addLoopAux fuel s)).numNodes
      ≤ s.numNodes + (treeLeft s).numNodes := by
  intro fuel
  induction fuel with
  | zero =>
    intro s _
    rw [addLoopAux]
  | succ fuel ih =>
    intro s hq
    rw [addLoopAux]
    by_cases hh : (treeLeft s = .nil ∧ treeLeft (treeRight s) = .nil
        ∧ treeLeft (treeRight (treeRight s)) = .nil)
    · rw [if_pos hh]
    · rw [if_neg hh]
      obtain ⟨c, xs, ys, acc, rfl⟩ := hq
      have hh' : ¬(c = Tree.nil ∧ xs = Tree.nil ∧ ys = Tree.nil) := by
        simpa [treeLeft, treeRight] using hh
      have hstep := addStepState_phi c xs ys acc hh'
      have hl : treeLeft (Tree.node () c (.node () xs (.node () ys acc))) = c := by
        simp [treeLeft]
      rw [hl]
      exact (ih _ (addStepState_isQuad _)).trans hstep

/-- Reversal grows a list tree by at most one node. -/
theorem reverseT_size (l : PTree) : (reverseT l).numNodes ≤ l.numNodes + 1 := by
  unfold reverseT
  have := revAppendT_size (.node () l .nil)
  simp only [Tree.numNodes] at this
  omega

/-- **The additive size bound for addition**: `|addT p| ≤ |p| + 5`.
(The multiplicative bound derivable from the transcript would compound
exponentially when `addT` is iterated through another loop's accumulator.) -/
theorem addT_size (p : PTree) : (addT p).numNodes ≤ p.numNodes + 5 := by
  unfold addT
  have hq : IsQuad (.node () .nil
      (.node () (treeLeft p) (.node () (treeRight p) .nil))) := ⟨_, _, _, _, rfl⟩
  have hphi := addLoopAux_phi (μAdd (.node () .nil
      (.node () (treeLeft p) (.node () (treeRight p) .nil))) + 1) _ hq
  have hproj := proj_sum_le (addLoopT (.node () .nil
      (.node () (treeLeft p) (.node () (treeRight p) .nil))))
  have hrev := reverseT_size (treeRight (treeRight (treeRight
    (addLoopT (.node () .nil (.node () (treeLeft p) (.node () (treeRight p) .nil)))))))
  have hlr : (treeLeft p).numNodes + (treeRight p).numNodes ≤ p.numNodes := by
    match p with
    | .nil => simp [treeLeft, treeRight]
    | .node _ a b =>
      simp only [treeLeft, treeRight, Tree.numNodes]
      omega
  have hexp : (Tree.node () Tree.nil
      (.node () (treeLeft p) (.node () (treeRight p) .nil)) : PTree).numNodes
      = (treeLeft p).numNodes + (treeRight p).numNodes + 4 := by
    simp only [Tree.numNodes]
    omega
  have hln : treeLeft (Tree.node () Tree.nil
      (.node () (treeLeft p) (.node () (treeRight p) .nil)) : PTree) = Tree.nil := by
    simp [treeLeft]
  rw [hln] at hphi
  simp only [addLoopT] at *
  omega

end PTime
