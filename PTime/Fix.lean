/-
Copyright (c) 2026 sness. All rights reserved.
Released under Apache 2.0 license.

# PTime.Fix — closure of `PolyTimeFun` under the loop combinator

The hard lemma of Milestone 2 (map: Kolichala's `polyfix.lean`). A loop
`Code.fix cf` computes a polynomial-time function provided:

* the loop body `F` is poly-time (`PolyTimeFun F`),
* the number of iterations is polynomially bounded (`I`),
* every loop state stays polynomially small (`S`).

`FixReaches F m x z k` is the *specification-level* transcript of the loop:
starting from `x`, the loop with body `F` reaches result `z` in `k`
iterations, with every visited state of size ≤ `m`. Users prove `FixReaches`
facts about their abstract loop; this file converts them into `PolyTimeFun`.
-/
import PTime.Polytime

namespace PTime

/-- The loop on body `F` starting from state `x` reaches result `z` in `k`
iterations, with every visited loop state of size at most `m`. Mirrors the
`Code.fix` semantics: `F x = node nil r` halts with `r`; `F x = node (node a b) r`
continues from `r`; `F x = nil` halts with `nil`. -/
inductive FixReaches (F : PTree → PTree) (m : ℕ) : PTree → PTree → ℕ → Prop
  | halt_nil (x : PTree) (hx : x.numNodes ≤ m) (hF : F x = .nil) :
      FixReaches F m x .nil 1
  | halt (x r : PTree) (hx : x.numNodes ≤ m) (hF : F x = .node () .nil r) :
      FixReaches F m x r 1
  | step (x a b r z : PTree) (k : ℕ) (hx : x.numNodes ≤ m)
      (hF : F x = .node () (.node () a b) r)
      (hrest : FixReaches F m r z k) :
      FixReaches F m x z (k + 1)

/-- The loop result is size-bounded by `F`'s size polynomial evaluated at the
state-size bound `m`. -/
theorem FixReaches.out_size {F : PTree → PTree} {m sF kF : ℕ} {x z : PTree} {k : ℕ}
    (h : FixReaches F m x z k)
    (hsF : ∀ y : PTree, (F y).numNodes ≤ sF * (y.numNodes + 1) ^ kF) :
    z.numNodes ≤ sF * (m + 1) ^ kF := by
  induction h with
  | halt_nil x hx hF => exact Nat.zero_le _
  | halt x r hx hF =>
    have hFx := hsF x
    rw [hF] at hFx
    have hr : r.numNodes ≤ (Tree.node () Tree.nil r).numNodes := by
      simp only [Tree.numNodes]
      omega
    exact (hr.trans hFx).trans
      (Nat.mul_le_mul_left sF (Nat.pow_le_pow_left (Nat.add_le_add_right hx 1) kF))
  | step x a b r z k hx hF hrest ih => exact ih

/-- Core simulation: a `FixReaches` transcript yields an `EvalTime` run of
`Code.fix cf`, with total time at most `k` iterations × (per-iteration budget
`cB * (m+1)^kB` + 1 step of loop overhead). -/
private theorem fix_evalTime {F : PTree → PTree} {cf : Code} {Tf : ℕ → ℕ}
    {cB kB m : ℕ}
    (hTf : TimeBound cf Tf) (hTfB : ∀ n, Tf n ≤ cB * (n + 1) ^ kB)
    (hcf : ∀ x, Eval cf x (F x)) :
    ∀ {x z : PTree} {k : ℕ}, FixReaches F m x z k →
      ∃ t, EvalTime (.fix cf) x z t ∧ t ≤ k * (cB * (m + 1) ^ kB + 1) := by
  intro x z k h
  induction h with
  | halt_nil x hx hF =>
    obtain ⟨y, t, hev, ht⟩ := hTf x
    obtain ⟨t', hev'⟩ := hcf x
    obtain ⟨rfl, -⟩ := hev.deterministic hev'
    rw [hF] at hev
    have hB : t ≤ cB * (m + 1) ^ kB :=
      (ht.trans (hTfB _)).trans
        (Nat.mul_le_mul_left cB (Nat.pow_le_pow_left (Nat.add_le_add_right hx 1) kB))
    exact ⟨t + 1, .fixc_nil hev, by rw [Nat.one_mul]; exact Nat.add_le_add hB le_rfl⟩
  | halt x r hx hF =>
    obtain ⟨y, t, hev, ht⟩ := hTf x
    obtain ⟨t', hev'⟩ := hcf x
    obtain ⟨rfl, -⟩ := hev.deterministic hev'
    rw [hF] at hev
    have hB : t ≤ cB * (m + 1) ^ kB :=
      (ht.trans (hTfB _)).trans
        (Nat.mul_le_mul_left cB (Nat.pow_le_pow_left (Nat.add_le_add_right hx 1) kB))
    exact ⟨t + 1, .fixc_halt hev, by rw [Nat.one_mul]; exact Nat.add_le_add hB le_rfl⟩
  | step x a b r z k hx hF hrest ih =>
    obtain ⟨y, t, hev, ht⟩ := hTf x
    obtain ⟨t', hev'⟩ := hcf x
    obtain ⟨rfl, -⟩ := hev.deterministic hev'
    rw [hF] at hev
    obtain ⟨tr, hevr, htr⟩ := ih
    have hB : t ≤ cB * (m + 1) ^ kB :=
      (ht.trans (hTfB _)).trans
        (Nat.mul_le_mul_left cB (Nat.pow_le_pow_left (Nat.add_le_add_right hx 1) kB))
    refine ⟨t + tr + 1, .fixc_step hev hevr, ?_⟩
    calc t + tr + 1
        ≤ cB * (m + 1) ^ kB + k * (cB * (m + 1) ^ kB + 1) + 1 :=
          Nat.add_le_add (Nat.add_le_add hB htr) le_rfl
      _ = (k + 1) * (cB * (m + 1) ^ kB + 1) := by ring

/-- **Closure under the loop combinator.** If the body `F` is poly-time, the
iteration count is bounded by a polynomially bounded `I`, and all loop states
stay within a polynomially bounded size `S`, then the loop-result function `G`
is poly-time. -/
theorem PolyTimeFun.fix {F G : PTree → PTree} {I S : ℕ → ℕ}
    (hF : PolyTimeFun F) (hI : PolyBounded I) (hS : PolyBounded S)
    (hreach : ∀ x : PTree, ∃ k, k ≤ I x.numNodes ∧
      FixReaches F (S x.numNodes) x (G x) k) :
    PolyTimeFun G := by
  obtain ⟨⟨cf, ⟨Tf, hTf, cB, kB, hTfB⟩, hcf⟩, sF, kF, hsF⟩ := hF
  constructor
  · refine ⟨.fix cf,
      ⟨fun n => I n * (cB * (S n + 1) ^ kB + 1), fun x => ?_, ?_⟩, fun x => ?_⟩
    · obtain ⟨k, hk, hr⟩ := hreach x
      obtain ⟨t, hev, ht⟩ := fix_evalTime hTf hTfB hcf hr
      exact ⟨G x, t, hev, ht.trans (Nat.mul_le_mul_right _ hk)⟩
    · exact hI.mul ((hS.monom_comp cB kB).add (PolyBounded.const 1))
    · obtain ⟨k, hk, hr⟩ := hreach x
      obtain ⟨t, hev, -⟩ := fix_evalTime hTf hTfB hcf hr
      exact ⟨t, hev⟩
  · obtain ⟨c, k, hc⟩ := hS.monom_comp sF kF
    refine ⟨c, k, fun x => ?_⟩
    obtain ⟨k', hk', hr⟩ := hreach x
    exact (hr.out_size hsF).trans (hc x.numNodes)

/-- Transcripts are monotone in the state-size bound. -/
theorem FixReaches.mono {F : PTree → PTree} {m m' : ℕ} {x z : PTree} {k : ℕ}
    (h : FixReaches F m x z k) (hm : m ≤ m') : FixReaches F m' x z k := by
  induction h with
  | halt_nil x hx hF => exact .halt_nil x (hx.trans hm) hF
  | halt x r hx hF => exact .halt x r (hx.trans hm) hF
  | step x a b r z k hx hF hrest ih => exact .step x a b r z k (hx.trans hm) hF ih

end PTime
