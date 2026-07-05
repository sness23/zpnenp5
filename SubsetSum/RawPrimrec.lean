/-
Copyright (c) 2026. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: sness
-/
import SubsetSum.RawAgree
import Mathlib.Computability.Primrec.List

/-!
# The reduction is primitive recursive

`reduceRaw` — the 3SAT → SUBSET-SUM reduction as a function on plain data —
is primitive recursive (`reduceRaw_primrec`).  Combined with the output-size
bounds of `SubsetSum.Raw`, this is the computability-side content available
with today's mathlib: *the reduction is a primitive recursive function with
polynomially bounded output*.  (A genuine poly-**time** statement awaits a
cost-model framework; see the roadmap note.)

The proofs are the usual `Primrec` combinator assembly; each step is stated
over explicit product types.
-/

open Primrec

private theorem fromDigits_eq_foldr (l : List ℕ) :
    fromDigits l = l.foldr (fun d acc => d + 10 * acc) 0 := by
  induction l with
  | nil => rfl
  | cons d ds ih => simp [fromDigits, ih]

private theorem fromDigits_primrec : Primrec fromDigits := by
  have h : Primrec fun q : List ℕ × ℕ × ℕ => q.2.1 + 10 * q.2.2 :=
    nat_add.comp (fst.comp snd) (nat_mul.comp (const 10) (snd.comp snd))
  have hfold := list_foldr Primrec.id (const 0) h.to₂
  exact hfold.of_eq fun l => (fromDigits_eq_foldr l).symm

private theorem has_primrec : Primrec₂ RawClause.has := by
  have h : PrimrecPred fun q : RawClause × RawLit =>
      q.1.1 = q.2 ∨ q.1.2.1 = q.2 ∨ q.1.2.2 = q.2 :=
    PrimrecPred.or (Primrec.eq.comp (fst.comp fst) snd)
      (PrimrecPred.or (Primrec.eq.comp (fst.comp (snd.comp fst)) snd)
        (Primrec.eq.comp (snd.comp (snd.comp fst)) snd))
  obtain ⟨_, h'⟩ := h
  refine Primrec₂.mk (h'.of_eq fun q => ?_)
  simp [RawClause.has]

/-- Bundled argument type for the digit functions: `((ℓ, φ), ((i, b), c))`. -/
private abbrev LitDigitArg : Type := (ℕ × RawFormula) × (ℕ × Bool) × ℕ

private theorem rawLitDigit_primrec :
    Primrec fun q : LitDigitArg =>
      rawLitDigit q.1.1 q.1.2 q.2.1.1 q.2.1.2 q.2.2 := by
  -- projections
  have pl : Primrec fun q : LitDigitArg => q.1.1 := fst.comp fst
  have pf : Primrec fun q : LitDigitArg => q.1.2 := snd.comp fst
  have pi : Primrec fun q : LitDigitArg => q.2.1.1 := fst.comp (fst.comp snd)
  have pb : Primrec fun q : LitDigitArg => q.2.1.2 := snd.comp (fst.comp snd)
  have pc : Primrec fun q : LitDigitArg => q.2.2 := snd.comp snd
  -- the clause lookup φ[c - ℓ]?
  have hlookup : Primrec fun q : LitDigitArg => q.1.2[q.2.2 - q.1.1]? :=
    list_getElem?.comp pf (nat_sub.comp pc pl)
  -- the `some` branch: 1 if the clause contains the literal, else 0
  have hsome : Primrec₂ fun (q : LitDigitArg) (cl : RawClause) =>
      if cl.has (q.2.1.1, q.2.1.2) then 1 else 0 := by
    have hcond : Primrec fun p : LitDigitArg × RawClause =>
        p.2.has (p.1.2.1.1, p.1.2.1.2) :=
      has_primrec.comp snd (Primrec.pair (pi.comp fst) (pb.comp fst))
    have hc := Primrec.cond hcond (const (1 : ℕ)) (const (0 : ℕ))
    have heq : ∀ p : LitDigitArg × RawClause,
        (bif p.2.has (p.1.2.1.1, p.1.2.1.2) then 1 else 0)
          = if p.2.has (p.1.2.1.1, p.1.2.1.2) then 1 else 0 := by
      intro p
      cases p.2.has (p.1.2.1.1, p.1.2.1.2) <;> simp
    exact Primrec.to₂ (hc.of_eq heq)
  -- the clause-column value
  have hclause : Primrec fun q : LitDigitArg =>
      (q.1.2[q.2.2 - q.1.1]?).elim 0 fun cl =>
        if cl.has (q.2.1.1, q.2.1.2) then 1 else 0 := by
    have hcases := option_casesOn hlookup (const (0 : ℕ)) hsome
    have heq : ∀ q : LitDigitArg,
        (Option.casesOn q.1.2[q.2.2 - q.1.1]? 0 fun cl =>
            if cl.has (q.2.1.1, q.2.1.2) then 1 else 0 : ℕ)
          = (q.1.2[q.2.2 - q.1.1]?).elim 0 fun cl =>
              if cl.has (q.2.1.1, q.2.1.2) then 1 else 0 := by
      intro q
      cases q.1.2[q.2.2 - q.1.1]? <;> rfl
    exact hcases.of_eq heq
  -- the variable-column value
  have hvar : Primrec fun q : LitDigitArg => if q.2.2 = q.2.1.1 then 1 else 0 :=
    Primrec.ite (Primrec.eq.comp pc pi) (const 1) (const 0)
  -- assemble
  have hite := Primrec.ite (α := LitDigitArg)
    (c := fun q => q.2.2 < q.1.1) (nat_lt.comp pc pl) hvar hclause
  exact hite.of_eq fun q => by simp only [rawLitDigit]

/-- Bundled argument type for the literal numbers: `((ℓ, φ), (i, b))`. -/
private abbrev LitNumArg : Type := (ℕ × RawFormula) × ℕ × Bool

private theorem rawLitNum_primrec :
    Primrec fun q : LitNumArg => rawLitNum q.1.1 q.1.2 q.2.1 q.2.2 := by
  have hrange : Primrec fun q : LitNumArg => List.range (q.1.1 + q.1.2.length) :=
    list_range.comp (nat_add.comp (fst.comp fst) (list_length.comp (snd.comp fst)))
  have hdig : Primrec₂ fun (q : LitNumArg) (c : ℕ) =>
      rawLitDigit q.1.1 q.1.2 q.2.1 q.2.2 c := by
    have hre : Primrec fun p : LitNumArg × ℕ => ((p.1.1, (p.1.2, p.2)) : LitDigitArg) :=
      Primrec.pair (fst.comp fst) (Primrec.pair (snd.comp fst) snd)
    exact Primrec₂.mk (rawLitDigit_primrec.comp hre)
  exact (fromDigits_primrec.comp (list_map hrange hdig)).of_eq fun q => by
    simp [rawLitNum]

private theorem rawSlackNum_primrec :
    Primrec fun q : ℕ × ℕ × ℕ => rawSlackNum q.1 q.2.1 q.2.2 := by
  have hrange : Primrec fun q : ℕ × ℕ × ℕ => List.range (q.1 + q.2.1) :=
    list_range.comp (nat_add.comp fst (fst.comp snd))
  have hdig : Primrec₂ fun (q : ℕ × ℕ × ℕ) (c : ℕ) => rawSlackDigit q.1 q.2.2 c := by
    have hi : Primrec fun p : (ℕ × ℕ × ℕ) × ℕ =>
        if p.2 = p.1.1 + p.1.2.2 then (1 : ℕ) else 0 :=
      Primrec.ite
        (Primrec.eq.comp snd (nat_add.comp (fst.comp fst) (snd.comp (snd.comp fst))))
        (const 1) (const 0)
    exact Primrec₂.mk (hi.of_eq fun p => by simp [rawSlackDigit])
  exact (fromDigits_primrec.comp (list_map hrange hdig)).of_eq fun q => by
    simp [rawSlackNum]

private theorem rawTarget_primrec : Primrec₂ rawTarget := by
  have hrange : Primrec fun q : ℕ × ℕ => List.range (q.1 + q.2) :=
    list_range.comp (nat_add.comp fst snd)
  have hdig : Primrec₂ fun (q : ℕ × ℕ) (c : ℕ) => rawTargetDigit q.1 c := by
    have hi : Primrec fun p : (ℕ × ℕ) × ℕ => if p.2 < p.1.1 then (1 : ℕ) else 3 :=
      Primrec.ite (nat_lt.comp snd (fst.comp fst)) (const 1) (const 3)
    exact Primrec₂.mk (hi.of_eq fun p => by simp [rawTargetDigit])
  exact Primrec₂.mk ((fromDigits_primrec.comp (list_map hrange hdig)).of_eq
    fun q => by simp [rawTarget])

/-- **The reduction is primitive recursive.**  With the output-size bounds
(`length_reduceRaw`, `reduceRaw_mem_lt`), this pins down the computability
content of the reduction available without a poly-time framework. -/
theorem reduceRaw_primrec : Primrec₂ reduceRaw := by
  have pk : Primrec fun a : ℕ × RawFormula => a.2.length := list_length.comp snd
  -- the literal-number block
  have hlitpair : Primrec₂ fun (a : ℕ × RawFormula) (i : ℕ) =>
      [rawLitNum a.1 a.2 i true, rawLitNum a.1 a.2 i false] := by
    have h1 : Primrec fun p : (ℕ × RawFormula) × ℕ => rawLitNum p.1.1 p.1.2 p.2 true :=
      rawLitNum_primrec.comp (Primrec.pair fst (Primrec.pair snd (const true)))
    have h2 : Primrec fun p : (ℕ × RawFormula) × ℕ => rawLitNum p.1.1 p.1.2 p.2 false :=
      rawLitNum_primrec.comp (Primrec.pair fst (Primrec.pair snd (const false)))
    exact Primrec₂.mk (list_cons.comp h1 (list_cons.comp h2 (const [])))
  have hpart1 : Primrec fun a : ℕ × RawFormula =>
      (List.range a.1).flatMap fun i =>
        [rawLitNum a.1 a.2 i true, rawLitNum a.1 a.2 i false] :=
    list_flatMap (list_range.comp fst) hlitpair
  -- the slack block
  have hslackpair : Primrec₂ fun (a : ℕ × RawFormula) (j : ℕ) =>
      [rawSlackNum a.1 a.2.length j, rawSlackNum a.1 a.2.length j] := by
    have h1 : Primrec fun p : (ℕ × RawFormula) × ℕ =>
        rawSlackNum p.1.1 p.1.2.length p.2 :=
      rawSlackNum_primrec.comp (Primrec.pair (fst.comp fst)
        (Primrec.pair (list_length.comp (snd.comp fst)) snd))
    exact Primrec₂.mk (list_cons.comp h1 (list_cons.comp h1 (const [])))
  have hpart2 : Primrec fun a : ℕ × RawFormula =>
      (List.range a.2.length).flatMap fun j =>
        [rawSlackNum a.1 a.2.length j, rawSlackNum a.1 a.2.length j] :=
    list_flatMap (list_range.comp pk) hslackpair
  -- target and assembly
  have htgt : Primrec fun a : ℕ × RawFormula => rawTarget a.1 a.2.length :=
    rawTarget_primrec.comp fst pk
  have hall : Primrec fun a : ℕ × RawFormula =>
      ((List.range a.1).flatMap
          (fun i => [rawLitNum a.1 a.2 i true, rawLitNum a.1 a.2 i false])
        ++ (List.range a.2.length).flatMap
          (fun j => [rawSlackNum a.1 a.2.length j, rawSlackNum a.1 a.2.length j]),
       rawTarget a.1 a.2.length) :=
    Primrec.pair (list_append.comp hpart1 hpart2) htgt
  exact Primrec₂.mk (hall.of_eq fun a => by simp [reduceRaw])
