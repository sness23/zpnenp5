/-
Copyright (c) 2026 sness. All rights reserved.
Released under Apache 2.0 license.

# PTime.Polytime — polynomial-time (and polynomial-size) tree functions

`PolyBounded` uses the monomial form `∃ c k, T n ≤ c * (n+1)^k`, which is
extensionally the same as bounding by some `Polynomial ℕ` but far lighter to
compose (this is also the shape used by Gäher–Kunze Def 1 in Coq).

`PolyTimeFun` bundles **both** a poly-time code witness and a polynomial
output-size bound (`PolySizeFun`) — the explicit-output-size design used by
Coq's Def 2(iii) and Isabelle's `ispolyred`. See the NOTE in `PTime.Code` for
why time alone does not bound size in this model.
-/
import Mathlib.Order.MinMax
import Mathlib.Tactic.Ring
import PTime.Code

namespace PTime

/-- A function `ℕ → ℕ` is polynomially bounded: `T n ≤ c * (n+1)^k`. -/
def PolyBounded (T : ℕ → ℕ) : Prop := ∃ c k, ∀ n, T n ≤ c * (n + 1) ^ k

/-- Code `c` runs in polynomial time. -/
def PolyTime (c : Code) : Prop := ∃ T, TimeBound c T ∧ PolyBounded T

/-- `f` has polynomially bounded output size. -/
def PolySizeFun (f : PTree → PTree) : Prop :=
  ∃ c k, ∀ x : PTree, (f x).numNodes ≤ c * (x.numNodes + 1) ^ k

/-- `f` is a polynomial-time tree function: computed by some code in
polynomial time, with polynomially bounded output size. -/
def PolyTimeFun (f : PTree → PTree) : Prop :=
  (∃ c : Code, PolyTime c ∧ ∀ x, Eval c x (f x)) ∧ PolySizeFun f

/-! ## Basic closure of `PolyBounded` -/

theorem PolyBounded.const (a : ℕ) : PolyBounded fun _ => a :=
  ⟨a, 0, fun n => by simp⟩

theorem PolyBounded.id : PolyBounded fun n => n :=
  ⟨1, 1, fun n => by simp⟩

theorem PolyBounded.add {T₁ T₂ : ℕ → ℕ} (h₁ : PolyBounded T₁) (h₂ : PolyBounded T₂) :
    PolyBounded fun n => T₁ n + T₂ n := by
  obtain ⟨c₁, k₁, h₁⟩ := h₁
  obtain ⟨c₂, k₂, h₂⟩ := h₂
  refine ⟨c₁ + c₂, max k₁ k₂, fun n => ?_⟩
  have e₁ : c₁ * (n + 1) ^ k₁ ≤ c₁ * (n + 1) ^ max k₁ k₂ :=
    Nat.mul_le_mul_left c₁ (Nat.pow_le_pow_right (Nat.le_add_left 1 n) (le_max_left k₁ k₂))
  have e₂ : c₂ * (n + 1) ^ k₂ ≤ c₂ * (n + 1) ^ max k₁ k₂ :=
    Nat.mul_le_mul_left c₂ (Nat.pow_le_pow_right (Nat.le_add_left 1 n) (le_max_right k₁ k₂))
  calc T₁ n + T₂ n ≤ c₁ * (n + 1) ^ max k₁ k₂ + c₂ * (n + 1) ^ max k₁ k₂ :=
        Nat.add_le_add ((h₁ n).trans e₁) ((h₂ n).trans e₂)
    _ = (c₁ + c₂) * (n + 1) ^ max k₁ k₂ := (Nat.add_mul c₁ c₂ _).symm

/-- Substituting one polynomial bound into another: if `T` is polynomially
bounded and `S n ≤ B n` for a polynomially bounded `B`, then `n ↦ T (S n)`
is polynomially bounded. Monotonicity of `m ↦ c*(m+1)^k` does the work. -/
theorem PolyBounded.comp {T S : ℕ → ℕ} (hT : PolyBounded T) (hS : PolyBounded S) :
    PolyBounded fun n => T (S n) := by
  obtain ⟨c₁, k₁, h₁⟩ := hT
  obtain ⟨c₂, k₂, h₂⟩ := hS
  refine ⟨c₁ * (c₂ + 1) ^ k₁, k₂ * k₁, fun n => ?_⟩
  have hmono : S n + 1 ≤ (c₂ + 1) * (n + 1) ^ k₂ := by
    have h1 : (1 : ℕ) ≤ (n + 1) ^ k₂ := Nat.one_le_pow _ _ (Nat.succ_pos n)
    calc S n + 1 ≤ c₂ * (n + 1) ^ k₂ + 1 := Nat.add_le_add_right (h₂ n) 1
      _ ≤ c₂ * (n + 1) ^ k₂ + (n + 1) ^ k₂ := Nat.add_le_add_left h1 _
      _ = (c₂ + 1) * (n + 1) ^ k₂ := by ring
  calc T (S n) ≤ c₁ * (S n + 1) ^ k₁ := h₁ (S n)
    _ ≤ c₁ * ((c₂ + 1) * (n + 1) ^ k₂) ^ k₁ :=
        Nat.mul_le_mul_left c₁ (Nat.pow_le_pow_left hmono k₁)
    _ = c₁ * (c₂ + 1) ^ k₁ * (n + 1) ^ (k₂ * k₁) := by
        rw [Nat.mul_pow, ← Nat.pow_mul, ← Nat.mul_assoc]

theorem PolyBounded.mul {T₁ T₂ : ℕ → ℕ} (h₁ : PolyBounded T₁) (h₂ : PolyBounded T₂) :
    PolyBounded fun n => T₁ n * T₂ n := by
  obtain ⟨c₁, k₁, h₁⟩ := h₁
  obtain ⟨c₂, k₂, h₂⟩ := h₂
  refine ⟨c₁ * c₂, k₁ + k₂, fun n => ?_⟩
  calc T₁ n * T₂ n ≤ c₁ * (n + 1) ^ k₁ * (c₂ * (n + 1) ^ k₂) :=
        Nat.mul_le_mul (h₁ n) (h₂ n)
    _ = c₁ * c₂ * (n + 1) ^ (k₁ + k₂) := by rw [Nat.pow_add]; ring

/-- Substituting a polynomially bounded function into a monomial:
`n ↦ c * (S n + 1) ^ k` is polynomially bounded whenever `S` is. -/
theorem PolyBounded.monom_comp {S : ℕ → ℕ} (hS : PolyBounded S) (c k : ℕ) :
    PolyBounded fun n => c * (S n + 1) ^ k := by
  obtain ⟨cS, kS, hSb⟩ := hS
  refine ⟨c * (cS + 1) ^ k, kS * k, fun n => ?_⟩
  have h1 : (1 : ℕ) ≤ (n + 1) ^ kS := Nat.one_le_pow _ _ (Nat.succ_pos n)
  have hSn : S n + 1 ≤ (cS + 1) * (n + 1) ^ kS := by
    calc S n + 1 ≤ cS * (n + 1) ^ kS + 1 := Nat.add_le_add_right (hSb n) 1
      _ ≤ cS * (n + 1) ^ kS + (n + 1) ^ kS := Nat.add_le_add_left h1 _
      _ = (cS + 1) * (n + 1) ^ kS := by ring
  calc c * (S n + 1) ^ k ≤ c * ((cS + 1) * (n + 1) ^ kS) ^ k :=
        Nat.mul_le_mul_left c (Nat.pow_le_pow_left hSn k)
    _ = c * (cS + 1) ^ k * (n + 1) ^ (kS * k) := by
        rw [Nat.mul_pow, ← Nat.pow_mul, ← Nat.mul_assoc]

/-! ## First polynomial-time functions -/

theorem polyTimeFun_id : PolyTimeFun (fun x : PTree => x) := by
  refine ⟨⟨.id, ⟨fun _ => 1, fun x => ⟨x, 1, .idc x, le_rfl⟩, PolyBounded.const 1⟩,
    fun x => ⟨1, .idc x⟩⟩, 1, 1, fun x => ?_⟩
  simp

theorem polyTimeFun_const_nil : PolyTimeFun (fun _ : PTree => .nil) := by
  refine ⟨⟨.nil, ⟨fun _ => 1, fun x => ⟨.nil, 1, .nilc x, le_rfl⟩, PolyBounded.const 1⟩,
    fun x => ⟨1, .nilc x⟩⟩, 1, 0, fun x => ?_⟩
  simp [Tree.numNodes]

/-- Left projection as a total tree function. -/
def treeLeft : PTree → PTree
  | .nil => .nil
  | .node _ l _ => l

/-- Right projection as a total tree function. -/
def treeRight : PTree → PTree
  | .nil => .nil
  | .node _ _ r => r

theorem polyTimeFun_left : PolyTimeFun treeLeft := by
  constructor
  · refine ⟨.left, ⟨fun _ => 1, fun x => ?_, PolyBounded.const 1⟩, fun x => ?_⟩
    · match x with
      | .nil => exact ⟨.nil, 1, .leftc_nil, le_rfl⟩
      | .node _ l r => exact ⟨l, 1, .leftc_node l r, le_rfl⟩
    · match x with
      | .nil => exact ⟨1, .leftc_nil⟩
      | .node _ l r => exact ⟨1, .leftc_node l r⟩
  · refine ⟨1, 1, fun x => ?_⟩
    match x with
    | .nil => simp [treeLeft]
    | .node _ l r =>
      simp only [treeLeft, Tree.numNodes, one_mul, pow_one]
      omega

theorem polyTimeFun_right : PolyTimeFun treeRight := by
  constructor
  · refine ⟨.right, ⟨fun _ => 1, fun x => ?_, PolyBounded.const 1⟩, fun x => ?_⟩
    · match x with
      | .nil => exact ⟨.nil, 1, .rightc_nil, le_rfl⟩
      | .node _ l r => exact ⟨r, 1, .rightc_node l r, le_rfl⟩
    · match x with
      | .nil => exact ⟨1, .rightc_nil⟩
      | .node _ l r => exact ⟨1, .rightc_node l r⟩
  · refine ⟨1, 1, fun x => ?_⟩
    match x with
    | .nil => simp [treeRight]
    | .node _ l r =>
      simp only [treeRight, Tree.numNodes, one_mul, pow_one]
      omega

/-! ## Composition

The flagship closure theorem: polynomial-time functions compose. The code
witness is `Code.comp`; the time bound is `T_g(|x|) + T_f(|g x|) + 1`, where
`|g x|` is controlled by `g`'s output-size polynomial — this is exactly where
`PolySizeFun` earns its keep. -/

theorem PolyTimeFun.comp {f g : PTree → PTree}
    (hf : PolyTimeFun f) (hg : PolyTimeFun g) : PolyTimeFun (fun x => f (g x)) := by
  obtain ⟨⟨cf, ⟨Tf, hTf, cTf, kTf, hTfB⟩, hcf⟩, sf, kf, hsf⟩ := hf
  obtain ⟨⟨cg, ⟨Tg, hTg, hTgP⟩, hcg⟩, sg, kg, hsg⟩ := hg
  constructor
  · -- code witness and time bound: run `g` within `Tg`, then `f` on `g`'s output,
    -- whose time is controlled through `Tf`'s *monotone* monomial bound
    refine ⟨.comp cf cg,
      ⟨fun n => Tg n + cTf * ((sg + 1) * (n + 1) ^ kg) ^ kTf + 1, fun x => ?_, ?_⟩,
      fun x => ?_⟩
    · obtain ⟨y, t₁, hy, ht₁⟩ := hTg x
      obtain ⟨z, t₂, hz, ht₂⟩ := hTf y
      -- y is g x by determinism against the correctness witness
      obtain ⟨t', hy'⟩ := hcg x
      obtain ⟨rfl, -⟩ := hy.deterministic hy'
      have h1 : (1 : ℕ) ≤ (x.numNodes + 1) ^ kg := Nat.one_le_pow _ _ (Nat.succ_pos _)
      have hgx : (g x).numNodes + 1 ≤ (sg + 1) * (x.numNodes + 1) ^ kg := by
        calc (g x).numNodes + 1 ≤ sg * (x.numNodes + 1) ^ kg + 1 :=
              Nat.add_le_add_right (hsg x) 1
          _ ≤ sg * (x.numNodes + 1) ^ kg + (x.numNodes + 1) ^ kg := Nat.add_le_add_left h1 _
          _ = (sg + 1) * (x.numNodes + 1) ^ kg := by ring
      have ht₂' : t₂ ≤ cTf * ((sg + 1) * (x.numNodes + 1) ^ kg) ^ kTf := by
        calc t₂ ≤ Tf (g x).numNodes := ht₂
          _ ≤ cTf * ((g x).numNodes + 1) ^ kTf := hTfB _
          _ ≤ cTf * ((sg + 1) * (x.numNodes + 1) ^ kg) ^ kTf :=
              Nat.mul_le_mul_left cTf (Nat.pow_le_pow_left hgx kTf)
      exact ⟨z, t₁ + t₂ + 1, .compc hy hz,
        Nat.add_le_add (Nat.add_le_add ht₁ ht₂') le_rfl⟩
    · -- the composed bound is polynomial
      have hmid : PolyBounded fun n => cTf * ((sg + 1) * (n + 1) ^ kg) ^ kTf :=
        ⟨cTf * (sg + 1) ^ kTf, kg * kTf, fun n => le_of_eq (by
          show cTf * ((sg + 1) * (n + 1) ^ kg) ^ kTf = _
          rw [Nat.mul_pow, ← Nat.pow_mul, ← Nat.mul_assoc])⟩
      exact (hTgP.add hmid).add (PolyBounded.const 1)
    · -- correctness
      obtain ⟨t₁, hy⟩ := hcg x
      obtain ⟨t₂, hz⟩ := hcf (g x)
      exact ⟨t₁ + t₂ + 1, .compc hy hz⟩
  · -- output size: sf * (sg * (n+1)^kg + 1)^kf ≤ (sf * (sg+1)^kf) * (n+1)^(kf*kg)
    refine ⟨sf * (sg + 1) ^ kf, kg * kf, fun x => ?_⟩
    have h1 : (1 : ℕ) ≤ (x.numNodes + 1) ^ kg := Nat.one_le_pow _ _ (Nat.succ_pos _)
    have hgx : (g x).numNodes + 1 ≤ (sg + 1) * (x.numNodes + 1) ^ kg := by
      calc (g x).numNodes + 1 ≤ sg * (x.numNodes + 1) ^ kg + 1 :=
            Nat.add_le_add_right (hsg x) 1
        _ ≤ sg * (x.numNodes + 1) ^ kg + (x.numNodes + 1) ^ kg := Nat.add_le_add_left h1 _
        _ = (sg + 1) * (x.numNodes + 1) ^ kg := by ring
    calc (f (g x)).numNodes ≤ sf * ((g x).numNodes + 1) ^ kf := hsf (g x)
      _ ≤ sf * ((sg + 1) * (x.numNodes + 1) ^ kg) ^ kf :=
          Nat.mul_le_mul_left sf (Nat.pow_le_pow_left hgx kf)
      _ = sf * (sg + 1) ^ kf * (x.numNodes + 1) ^ (kg * kf) := by
          rw [Nat.mul_pow, ← Nat.pow_mul, ← Nat.mul_assoc]

/-! ## Constants, pairing, and case split -/

theorem polyTimeFun_const (v : PTree) : PolyTimeFun (fun _ : PTree => v) := by
  obtain ⟨t, ht⟩ := Code.const_eval v
  exact ⟨⟨Code.const v, ⟨fun _ => t, fun x => ⟨v, t, ht x, le_rfl⟩,
    t, 0, fun n => by simp⟩, fun x => ⟨t, ht x⟩⟩,
    v.numNodes, 0, fun x => by simp⟩

/-- Monomial bounds are monotone in the exponent. -/
private theorem monom_le_monom_of_exp_le {c k₁ k₂ : ℕ} (n : ℕ) (h : k₁ ≤ k₂) :
    c * (n + 1) ^ k₁ ≤ c * (n + 1) ^ k₂ :=
  Nat.mul_le_mul_left c (Nat.pow_le_pow_right (Nat.le_add_left 1 n) h)

/-- Pairing: if `f` and `g` are poly-time, so is `x ↦ node (f x) (g x)`. -/
theorem PolyTimeFun.node {f g : PTree → PTree}
    (hf : PolyTimeFun f) (hg : PolyTimeFun g) :
    PolyTimeFun (fun x => Tree.node () (f x) (g x)) := by
  obtain ⟨⟨cf, ⟨Tf, hTf, hTfP⟩, hcf⟩, sf, kf, hsf⟩ := hf
  obtain ⟨⟨cg, ⟨Tg, hTg, hTgP⟩, hcg⟩, sg, kg, hsg⟩ := hg
  constructor
  · refine ⟨.node cf cg, ⟨fun n => Tf n + Tg n + 1, fun x => ?_, ?_⟩, fun x => ?_⟩
    · obtain ⟨y₁, t₁, h₁, ht₁⟩ := hTf x
      obtain ⟨y₂, t₂, h₂, ht₂⟩ := hTg x
      exact ⟨.node () y₁ y₂, t₁ + t₂ + 1, .nodec h₁ h₂,
        Nat.add_le_add (Nat.add_le_add ht₁ ht₂) le_rfl⟩
    · exact (hTfP.add hTgP).add (PolyBounded.const 1)
    · obtain ⟨t₁, h₁⟩ := hcf x
      obtain ⟨t₂, h₂⟩ := hcg x
      exact ⟨t₁ + t₂ + 1, .nodec h₁ h₂⟩
  · refine ⟨sf + sg + 1, max kf kg, fun x => ?_⟩
    have h1 : (1 : ℕ) ≤ (x.numNodes + 1) ^ max kf kg :=
      Nat.one_le_pow _ _ (Nat.succ_pos _)
    have e₁ : (f x).numNodes ≤ sf * (x.numNodes + 1) ^ max kf kg :=
      (hsf x).trans (monom_le_monom_of_exp_le _ (le_max_left kf kg))
    have e₂ : (g x).numNodes ≤ sg * (x.numNodes + 1) ^ max kf kg :=
      (hsg x).trans (monom_le_monom_of_exp_le _ (le_max_right kf kg))
    show (f x).numNodes + (g x).numNodes + 1 ≤ _
    calc (f x).numNodes + (g x).numNodes + 1
        ≤ sf * (x.numNodes + 1) ^ max kf kg + sg * (x.numNodes + 1) ^ max kf kg
          + (x.numNodes + 1) ^ max kf kg :=
          Nat.add_le_add (Nat.add_le_add e₁ e₂) h1
      _ = (sf + sg + 1) * (x.numNodes + 1) ^ max kf kg := by ring

/-- Case split on the left subtree (matching `Code.cond`): if `f` and `g` are
poly-time, so is the function running `f` when `treeLeft x = nil` and `g`
otherwise. -/
theorem PolyTimeFun.cond {f g : PTree → PTree}
    (hf : PolyTimeFun f) (hg : PolyTimeFun g) :
    PolyTimeFun (fun x => if treeLeft x = Tree.nil then f x else g x) := by
  obtain ⟨⟨cf, ⟨Tf, hTf, hTfP⟩, hcf⟩, sf, kf, hsf⟩ := hf
  obtain ⟨⟨cg, ⟨Tg, hTg, hTgP⟩, hcg⟩, sg, kg, hsg⟩ := hg
  have hf' : ∀ y : PTree, (f y).numNodes ≤ (sf + sg) * (y.numNodes + 1) ^ max kf kg :=
    fun y => (hsf y).trans ((monom_le_monom_of_exp_le _ (le_max_left kf kg)).trans
      (Nat.mul_le_mul_right _ (Nat.le_add_right sf sg)))
  have hg' : ∀ y : PTree, (g y).numNodes ≤ (sf + sg) * (y.numNodes + 1) ^ max kf kg :=
    fun y => (hsg y).trans ((monom_le_monom_of_exp_le _ (le_max_right kf kg)).trans
      (Nat.mul_le_mul_right _ (Nat.le_add_left sg sf)))
  constructor
  · refine ⟨.cond cf cg, ⟨fun n => Tf n + Tg n + 1, fun x => ?_, ?_⟩, fun x => ?_⟩
    · match x with
      | .nil =>
        obtain ⟨y, t, h, ht⟩ := hTf .nil
        exact ⟨y, t + 1, .condc_nil h,
          Nat.add_le_add (ht.trans (Nat.le_add_right _ _)) le_rfl⟩
      | .node _ .nil r =>
        obtain ⟨y, t, h, ht⟩ := hTf (.node () .nil r)
        exact ⟨y, t + 1, .condc_left_nil h,
          Nat.add_le_add (ht.trans (Nat.le_add_right _ _)) le_rfl⟩
      | .node _ (.node _ a b) r =>
        obtain ⟨y, t, h, ht⟩ := hTg (.node () (.node () a b) r)
        exact ⟨y, t + 1, .condc_left_node h,
          Nat.add_le_add (ht.trans (Nat.le_add_left _ _)) le_rfl⟩
    · exact (hTfP.add hTgP).add (PolyBounded.const 1)
    · match x with
      | .nil =>
        obtain ⟨t, h⟩ := hcf .nil
        exact ⟨t + 1, by simpa [treeLeft] using EvalTime.condc_nil (g := cg) h⟩
      | .node _ .nil r =>
        obtain ⟨t, h⟩ := hcf (.node () .nil r)
        exact ⟨t + 1, by simpa [treeLeft] using EvalTime.condc_left_nil (g := cg) h⟩
      | .node _ (.node _ a b) r =>
        obtain ⟨t, h⟩ := hcg (.node () (.node () a b) r)
        exact ⟨t + 1, by simpa [treeLeft] using EvalTime.condc_left_node (f := cf) h⟩
  · refine ⟨sf + sg, max kf kg, fun x => ?_⟩
    match x with
    | .nil => simpa [treeLeft] using hf' .nil
    | .node _ .nil r => simpa [treeLeft] using hf' (.node () .nil r)
    | .node _ (.node _ a b) r => simpa [treeLeft] using hg' (.node () (.node () a b) r)

/-- `PolyTimeFun` respects pointwise equality of functions. -/
theorem PolyTimeFun.congr {f g : PTree → PTree}
    (hf : PolyTimeFun f) (h : ∀ x, f x = g x) : PolyTimeFun g := by
  obtain ⟨⟨c, hc, hev⟩, s, k, hs⟩ := hf
  refine ⟨⟨c, hc, fun x => ?_⟩, s, k, fun x => ?_⟩
  · rw [← h x]; exact hev x
  · rw [← h x]; exact hs x

/-- Dispatch on an arbitrary poly-time discriminee: if `d`, `f`, `g` are
poly-time, so is `x ↦ if d x = nil then f x else g x`. (Implemented by pairing
`d x` in front of the input and using `Code.cond`'s left-subtree dispatch —
this is the workhorse that makes nested-`if` loop bodies provable without any
manual state-rotation plumbing.) -/
theorem PolyTimeFun.condOn {d f g : PTree → PTree}
    (hd : PolyTimeFun d) (hf : PolyTimeFun f) (hg : PolyTimeFun g) :
    PolyTimeFun (fun x => if d x = Tree.nil then f x else g x) := by
  refine ((PolyTimeFun.cond (hf.comp polyTimeFun_right)
    (hg.comp polyTimeFun_right)).comp (hd.node polyTimeFun_id)).congr (fun x => ?_)
  simp [treeLeft, treeRight]

end PTime
