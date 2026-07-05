/-
Copyright (c) 2026. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: sness
-/
import Mathlib

/-!
# 3SAT → Subset Sum: basic definitions

This file sets up the classic Sipser/CLRS reduction from 3SAT to SUBSET-SUM.

A 3CNF formula with `ℓ` variables and `k` clauses is turned into a family of
numbers, each of which we represent first as a *digit vector* over the column
type `Col ℓ k = Fin ℓ ⊕ Fin k` (one digit column per variable, one per clause):

* one number per **literal** `l` (the textbook `yᵢ`/`zᵢ`): digit 1 in the
  column of `l.var`, and digit 1 in the column of every clause containing `l`;
* two **slack** numbers per clause `j` (the textbook `gⱼ`/`hⱼ`): digit 1 in
  clause column `j` only.

The target has digit 1 in every variable column and 3 in every clause column.

The point of the digit-vector representation is that the whole combinatorial
argument happens columnwise; the passage to actual natural numbers (base 10,
no carries) is isolated in `SubsetSum.Encode`.

## Main definitions

* `Lit`, `Clause`, `Formula`, `Assignment`, `Formula.Satisfiable` — 3CNF syntax
  and semantics (a clause is exactly three literal slots, repetitions allowed)
* `Col`, `Idx` — digit columns and indices of the constructed numbers
* `vecNum`, `vecTarget` — the constructed digit vectors and the target vector
* `HitsTarget` — the vector-level subset-sum equation
-/

/-- A literal over `ℓ` propositional variables: a variable index together with
a polarity (`pos = true` is the literal `xᵢ`, `pos = false` is `¬xᵢ`). -/
@[ext]
structure Lit (ℓ : ℕ) where
  /-- The index of the underlying propositional variable. -/
  var : Fin ℓ
  /-- The polarity: `true` for a positive literal, `false` for a negated one. -/
  pos : Bool
  deriving DecidableEq, Fintype

/-- A 3-clause: exactly three literal slots (repetitions allowed). -/
abbrev Clause (ℓ : ℕ) := Fin 3 → Lit ℓ

/-- A 3CNF formula with `ℓ` variables and `k` clauses. -/
abbrev Formula (ℓ k : ℕ) := Fin k → Clause ℓ

/-- A truth assignment for `ℓ` variables. -/
abbrev Assignment (ℓ : ℕ) := Fin ℓ → Bool

variable {ℓ k : ℕ}

/-- The assignment `a` makes the literal `l` true. -/
def Lit.Holds (a : Assignment ℓ) (l : Lit ℓ) : Prop :=
  a l.var = l.pos

instance (a : Assignment ℓ) : DecidablePred (Lit.Holds a) := fun l =>
  inferInstanceAs (Decidable (a l.var = l.pos))

/-- The assignment `a` satisfies the clause `c`: some slot holds a true literal. -/
def Clause.Sat (a : Assignment ℓ) (c : Clause ℓ) : Prop :=
  ∃ s : Fin 3, (c s).Holds a

instance (a : Assignment ℓ) (c : Clause ℓ) : Decidable (c.Sat a) :=
  inferInstanceAs (Decidable (∃ s : Fin 3, (c s).Holds a))

/-- The assignment `a` satisfies the formula `φ`. -/
def Formula.Sat (a : Assignment ℓ) (φ : Formula ℓ k) : Prop :=
  ∀ j, (φ j).Sat a

instance (a : Assignment ℓ) (φ : Formula ℓ k) : Decidable (φ.Sat a) :=
  inferInstanceAs (Decidable (∀ j, (φ j).Sat a))

/-- The formula `φ` is satisfiable. -/
def Formula.Satisfiable (φ : Formula ℓ k) : Prop :=
  ∃ a, φ.Sat a

/-- The finite set of (at most three) distinct literals occurring in a clause. -/
def Clause.lits (c : Clause ℓ) : Finset (Lit ℓ) :=
  Finset.univ.image c

@[simp]
theorem Clause.mem_lits {c : Clause ℓ} {l : Lit ℓ} : l ∈ c.lits ↔ ∃ s, c s = l := by
  simp [Clause.lits]

theorem Clause.card_lits_le (c : Clause ℓ) : c.lits.card ≤ 3 := by
  simpa [Clause.lits] using Finset.card_image_le (s := (Finset.univ : Finset (Fin 3))) (f := c)

/-- Digit columns of the construction: one per variable, then one per clause. -/
abbrev Col (ℓ k : ℕ) := Fin ℓ ⊕ Fin k

/-- Indices of the constructed numbers: one number per literal (the textbook
`yᵢ` and `zᵢ`), plus two slack numbers per clause (the textbook `gⱼ`, `hⱼ`,
tagged by a `Bool`). -/
abbrev Idx (ℓ k : ℕ) := Lit ℓ ⊕ (Fin k × Bool)

/-- The digit vector of each constructed number. -/
def vecNum (φ : Formula ℓ k) : Idx ℓ k → Col ℓ k → ℕ
  | .inl l, .inl i => if l.var = i then 1 else 0
  | .inl l, .inr j => if l ∈ (φ j).lits then 1 else 0
  | .inr _, .inl _ => 0
  | .inr (j, _), .inr j' => if j = j' then 1 else 0

/-- The target digit vector: 1 in every variable column, 3 in every clause column. -/
def vecTarget (ℓ k : ℕ) : Col ℓ k → ℕ
  | .inl _ => 1
  | .inr _ => 3

/-- The vector-level subset-sum equation: the chosen indices `S` produce
exactly the target digit in every column. -/
def HitsTarget (φ : Formula ℓ k) (S : Finset (Idx ℓ k)) : Prop :=
  ∀ c, ∑ x ∈ S, vecNum φ x c = vecTarget ℓ k c

-- Instance smoke tests: the index and column types are finite with
-- decidable equality, as the rest of the development assumes.
example : Fintype (Idx ℓ k) := inferInstance
example : DecidableEq (Idx ℓ k) := inferInstance
example : Fintype (Col ℓ k) := inferInstance
