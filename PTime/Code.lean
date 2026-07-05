/-
Copyright (c) 2026 sness. All rights reserved.
Released under Apache 2.0 license.

# PTime.Code — a tree code model with an explicit cost semantics

Milestone 2 of `06-formalizations/Roadmap - Full NP-Completeness in Lean.md`.

Design provenance (see the research dossier in
`~/data/vaults/docs/RESEARCH-polytime-proof-assistants-2026-07/`):

* Data domain `PTree := Tree Unit` — unlabeled binary trees, following
  Kolichala's `ptree` (dodges mathlib's unary-ℕ trap for poly-time).
* `Code` — a Kleene-style code inductive modeled on Kolichala's `code`
  (itself modeled on mathlib's `Turing.ToPartrec.Code`), with a `fix`
  loop combinator.
* Cost semantics `EvalTime c x y t` — a big-step relation carrying an
  explicit step count, following Isabelle's `big_step_t` (`(c,s) ⇒^n s'`)
  from the poly-reductions project. An inductive Prop avoids all fuel /
  termination bookkeeping while keeping costs additive.

NOTE (duplication subtlety): `Code.node f g` feeds the *same* input to both
branches at unit combinator cost, so running time alone does not bound output
size (e.g. iterated `node .id .id` doubles the tree each constant-time step).
This is why the framework keeps output-size polynomiality (`PolySizeFun`,
in `PTime.Polytime`) as an explicit, separate requirement — the same design
as Gäher–Kunze's poly-time Def 2(iii) in Coq and `ispolyred`'s `ps` bound in
Isabelle. The honesty of the resulting class w.r.t. TM poly-time is the
M5(a) invariance question.
-/
import Mathlib.Data.Tree.Basic

namespace PTime

/-- The data domain: unlabeled binary trees (`Tree Unit`). -/
abbrev PTree := Tree Unit

/-- Codes for tree programs: a Kleene-style function algebra with pairing
(`node`), composition, case analysis on nil-ness (`cond`), and a loop
combinator (`fix`). -/
inductive Code : Type
  /-- constant `nil` -/
  | nil : Code
  /-- identity -/
  | id : Code
  /-- left subtree (nil on nil) -/
  | left : Code
  /-- right subtree (nil on nil) -/
  | right : Code
  /-- pairing: run both codes on the input, join the results -/
  | node : Code → Code → Code
  /-- composition: `comp f g` runs `g` first, then `f` -/
  | comp : Code → Code → Code
  /-- case split on the left subtree: `cond f g` runs `f` when the input is
  `nil` or has a `nil` left subtree, else `g`. (Left-subtree dispatch — rather
  than root dispatch — is what loop bodies need: a root-only test could never
  inspect a component such as "the remaining list". Mirrors Kolichala's
  `case`, which branches on `t.left = nil`.) -/
  | cond : Code → Code → Code
  /-- loop: `fix f` runs `f`; a result `node nil r` halts with `r`, a result
  `node (node a b) r` continues the loop on `r`, and `nil` halts with `nil` -/
  | fix : Code → Code
  deriving DecidableEq, Repr

/-- Big-step cost semantics: `EvalTime c x y t` means code `c` on input `x`
terminates with output `y` in exactly `t` steps. Every combinator charges one
step plus the cost of its sub-evaluations (additive costs, following
Isabelle's `big_step_t`). -/
inductive EvalTime : Code → PTree → PTree → ℕ → Prop
  | nilc (x : PTree) : EvalTime .nil x .nil 1
  | idc (x : PTree) : EvalTime .id x x 1
  | leftc_nil : EvalTime .left .nil .nil 1
  | leftc_node (l r : PTree) : EvalTime .left (.node () l r) l 1
  | rightc_nil : EvalTime .right .nil .nil 1
  | rightc_node (l r : PTree) : EvalTime .right (.node () l r) r 1
  | nodec {f g : Code} {x l r : PTree} {t₁ t₂ : ℕ} :
      EvalTime f x l t₁ → EvalTime g x r t₂ →
      EvalTime (.node f g) x (.node () l r) (t₁ + t₂ + 1)
  | compc {f g : Code} {x y z : PTree} {t₁ t₂ : ℕ} :
      EvalTime g x y t₁ → EvalTime f y z t₂ →
      EvalTime (.comp f g) x z (t₁ + t₂ + 1)
  | condc_nil {f g : Code} {y : PTree} {t : ℕ} :
      EvalTime f .nil y t → EvalTime (.cond f g) .nil y (t + 1)
  | condc_left_nil {f g : Code} {r y : PTree} {t : ℕ} :
      EvalTime f (.node () .nil r) y t → EvalTime (.cond f g) (.node () .nil r) y (t + 1)
  | condc_left_node {f g : Code} {a b r y : PTree} {t : ℕ} :
      EvalTime g (.node () (.node () a b) r) y t →
      EvalTime (.cond f g) (.node () (.node () a b) r) y (t + 1)
  | fixc_nil {f : Code} {x : PTree} {t : ℕ} :
      EvalTime f x .nil t → EvalTime (.fix f) x .nil (t + 1)
  | fixc_halt {f : Code} {x r : PTree} {t : ℕ} :
      EvalTime f x (.node () .nil r) t → EvalTime (.fix f) x r (t + 1)
  | fixc_step {f : Code} {x a b r z : PTree} {t₁ t₂ : ℕ} :
      EvalTime f x (.node () (.node () a b) r) t₁ → EvalTime (.fix f) r z t₂ →
      EvalTime (.fix f) x z (t₁ + t₂ + 1)

/-- `Eval c x y`: code `c` on input `x` terminates with output `y`
(in some number of steps). -/
def Eval (c : Code) (x y : PTree) : Prop := ∃ t, EvalTime c x y t

/-- `TimeBound c T`: on every input `x`, code `c` terminates within
`T x.numNodes` steps. -/
def TimeBound (c : Code) (T : ℕ → ℕ) : Prop :=
  ∀ x : PTree, ∃ y t, EvalTime c x y t ∧ t ≤ T x.numNodes

/-- The cost semantics is deterministic in both result and step count. -/
theorem EvalTime.deterministic {c : Code} {x y₁ : PTree} {t₁ : ℕ}
    (h₁ : EvalTime c x y₁ t₁) :
    ∀ {y₂ : PTree} {t₂ : ℕ}, EvalTime c x y₂ t₂ → y₁ = y₂ ∧ t₁ = t₂ := by
  induction h₁ with
  | nilc _ => intro _ _ h₂; cases h₂; exact ⟨rfl, rfl⟩
  | idc _ => intro _ _ h₂; cases h₂; exact ⟨rfl, rfl⟩
  | leftc_nil => intro _ _ h₂; cases h₂; exact ⟨rfl, rfl⟩
  | leftc_node _ _ => intro _ _ h₂; cases h₂; exact ⟨rfl, rfl⟩
  | rightc_nil => intro _ _ h₂; cases h₂; exact ⟨rfl, rfl⟩
  | rightc_node _ _ => intro _ _ h₂; cases h₂; exact ⟨rfl, rfl⟩
  | nodec _ _ ihf ihg =>
    intro _ _ h₂
    cases h₂ with
    | nodec hf' hg' =>
      obtain ⟨rfl, rfl⟩ := ihf hf'
      obtain ⟨rfl, rfl⟩ := ihg hg'
      exact ⟨rfl, rfl⟩
  | compc _ _ ihg ihf =>
    intro _ _ h₂
    cases h₂ with
    | compc hg' hf' =>
      obtain ⟨rfl, rfl⟩ := ihg hg'
      obtain ⟨rfl, rfl⟩ := ihf hf'
      exact ⟨rfl, rfl⟩
  | condc_nil _ ih =>
    intro _ _ h₂
    cases h₂ with
    | condc_nil h' =>
      obtain ⟨rfl, rfl⟩ := ih h'
      exact ⟨rfl, rfl⟩
  | condc_left_nil _ ih =>
    intro _ _ h₂
    cases h₂ with
    | condc_left_nil h' =>
      obtain ⟨rfl, rfl⟩ := ih h'
      exact ⟨rfl, rfl⟩
  | condc_left_node _ ih =>
    intro _ _ h₂
    cases h₂ with
    | condc_left_node h' =>
      obtain ⟨rfl, rfl⟩ := ih h'
      exact ⟨rfl, rfl⟩
  | fixc_nil _ ih =>
    intro _ _ h₂
    cases h₂ with
    | fixc_nil h' =>
      obtain ⟨-, rfl⟩ := ih h'
      exact ⟨rfl, rfl⟩
    | fixc_halt h' => exact absurd (ih h').1 (by simp)
    | fixc_step h' _ => exact absurd (ih h').1 (by simp)
  | fixc_halt _ ih =>
    intro _ _ h₂
    cases h₂ with
    | fixc_nil h' => exact absurd (ih h').1 (by simp)
    | fixc_halt h' =>
      obtain ⟨heq, rfl⟩ := ih h'
      injection heq with _ _ heq'
      exact ⟨heq', rfl⟩
    | fixc_step h' _ =>
      obtain ⟨heq, rfl⟩ := ih h'
      injection heq with _ hl _
      exact absurd hl (by simp)
  | fixc_step _ _ ihf ihloop =>
    intro _ _ h₂
    cases h₂ with
    | fixc_nil h' => exact absurd (ihf h').1 (by simp)
    | fixc_halt h' =>
      obtain ⟨heq, _⟩ := ihf h'
      injection heq with _ hl _
      exact absurd hl (by simp)
    | fixc_step h' hloop' =>
      obtain ⟨heq, rfl⟩ := ihf h'
      injection heq with _ _ hr
      subst hr
      obtain ⟨rfl, rfl⟩ := ihloop hloop'
      exact ⟨rfl, rfl⟩

/-- `Eval` is deterministic. -/
theorem Eval.deterministic {c : Code} {x y₁ y₂ : PTree}
    (h₁ : Eval c x y₁) (h₂ : Eval c x y₂) : y₁ = y₂ := by
  obtain ⟨t₁, h₁⟩ := h₁
  obtain ⟨t₂, h₂⟩ := h₂
  exact (h₁.deterministic h₂).1

/-- Code computing the constant tree `v` (built from `nil` and `node`). -/
def Code.const : PTree → Code
  | .nil => .nil
  | .node _ l r => .node (Code.const l) (Code.const r)

/-- `Code.const v` computes `v` on every input, in a time depending only on `v`. -/
theorem Code.const_eval (v : PTree) : ∃ t, ∀ x, EvalTime (Code.const v) x v t := by
  induction v with
  | nil => exact ⟨1, fun x => .nilc x⟩
  | node u l r ihl ihr =>
    obtain ⟨t₁, h₁⟩ := ihl
    obtain ⟨t₂, h₂⟩ := ihr
    exact ⟨t₁ + t₂ + 1, fun x => .nodec (h₁ x) (h₂ x)⟩

end PTime
