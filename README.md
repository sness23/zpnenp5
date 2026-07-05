# zpnenp5 — Subset Sum: NP-Completeness, Notes & Lean Formalization

Two things live in this repository:

1. **An Obsidian vault** (30 interlinked notes) on the subset sum problem: every known NP-completeness proof route, the modern algorithmic state of the art (2017–2026), SETH lower bounds, cryptography, phase transitions, and the formalization landscape. **Start at `Subset Sum MOC.md`.**

2. **A Lean 4 formalization** (`SubsetSum/`) of the correctness of the classic 3SAT → SUBSET-SUM reduction — sorry-free, standard axioms only, on Lean 4.28 / mathlib v4.28.0. To our knowledge the first Lean formalization of this reduction (Isabelle/HOL's Karp21 project is the only prior mechanization, via Karp's Exact Cover route).

Plus the beginnings of a third: **`PTime/`, a polynomial-time computability framework for Lean 4** (Milestone 2 of the roadmap) — a `Tree Unit` code model with a step-counted big-step cost semantics, `PolyTimeFun`, and closure under composition. Also sorry-free on standard axioms. Design rationale: `06-formalizations/Roadmap - Full NP-Completeness in Lean.md` and `ARCH-lean-polytime-framework.md` in the docs vault.

## The main theorem

```lean
theorem satisfiable_iff_subsetSum (φ : Formula ℓ k) :
    φ.Satisfiable ↔ ∃ S : Finset (Idx ℓ k), ∑ x ∈ S, numOf φ x = targetOf ℓ k
```

## Build

```bash
lake exe cache get
lake build
```

## Lean library layout

| File | Content |
|---|---|
| `SubsetSum/Defs.lean` | 3CNF syntax/semantics; digit vectors; the construction |
| `SubsetSum/ColSum.lean` | column-sum closed forms + the no-carry bounds (≤2 / ≤5) |
| `SubsetSum/Forward.lean` | satisfying assignment → subset hitting the target |
| `SubsetSum/Backward.lean` | subset hitting the target → decoded satisfying assignment |
| `SubsetSum/Encode.lean` | base-10 encoding: linearity + bounded injectivity ("no carries") |
| `SubsetSum/Main.lean` | the main iff over ℕ + a `decide`-checked worked example |
| `SubsetSum/Raw.lean` | the reduction as a plain function on data (`reduceRaw`) + polynomial output-size bounds |
| `SubsetSum/RawAgree.lean` | `reduceRaw` agrees with the abstract construction; list-level `satisfiable_iff_sublistSum` |
| `SubsetSum/RawPrimrec.lean` | `reduceRaw_primrec : Primrec₂ reduceRaw` — the reduction is primitive recursive |

The `Raw*` files are Milestone 1 of the larger project of proving full NP-completeness in Lean (see `06-formalizations/Roadmap - Full NP-Completeness in Lean.md`): *the reduction is a primitive recursive function with polynomially bounded output* — everything short of poly-time that today's mathlib can express.

| File | Content |
|---|---|
| `PTime/Code.lean` | `PTree := Tree Unit`; `Code` (Kleene-style, with `fix`); big-step cost semantics `EvalTime c x y t`; determinism (result + cost); `Code.const` |
| `PTime/Polytime.lean` | `PolyBounded` (+ `add`/`mul`/`comp`/`monom_comp`), `PolyTime`, `PolySizeFun`, `PolyTimeFun`; basic functions; **`PolyTimeFun.comp`**, **`.node`**, **`.cond`**, `polyTimeFun_const` |
| `PTime/Encode.lean` | `PolyCodable` typeclass; instances for `Bool`, pairs, lists, **binary ℕ**; `PolyTimeFun₁`/`PolyTimeFun₂` on encoded types (`comp`, `pair`, projections; `Prod.mk`/`List.cons` computed by `Code.id`) |
| `PTime/Fix.lean` | **`PolyTimeFun.fix`** — closure under the loop combinator, via the spec-level transcript `FixReaches` (poly iteration bound + poly state-size bound) |
| `PTime/List.lean` | `fixReaches_of_measure` (transcript builder); the `revAppendT` loop; **`polyTimeFun₂_reverseAux`**, **`polyTimeFun₁_reverse`**, **`polyTimeFun₂_append`** — first end-to-end poly-time list operations |
| `PTime/NatBits.lean` | Spec layer for binary arithmetic: `natBits`, **`encodeNat_eq`** (a number is its bit list), ripple-carry `bitsAdd`, and **`bitsAdd_natBits`** (bit-list addition computes ℕ addition) |
| `PTime/NatAdd.lean` | **`polyTimeFun₂_add : PolyTimeFun₂ (· + ·)`** — binary addition end to end: full-adder table `addBits3`, loop body `addStep` (combinator proofs via **`PolyTimeFun.condOn`**), junk-input termination measure, semantic transcript, and assembly through `PolyTimeFun.fix` |
| `PTime/NatMul.lean` | Multiplication stage 1: `shiftT` (guarded doubling), `mulStep` — a loop body that **reuses `addT`** — with semantic step lemmas and the value spec `mulAccVal_natBits` |

`ref/` holds shallow reference clones studied for the design (Kolichala's `polytime_trees` and `circuits`, Isabelle's `poly-reductions`, CSLib) — design documents, not dependencies.

## Vault layout

```
01-foundations/            definitions, Cook–Levin, Karp's 21, weak vs strong NPC
02-np-completeness-proofs/ all reduction routes + worked example + textbook survey
03-algorithms/             Bellman → Õ(n+t) → 2^{n/2} → representation → quantum
04-lower-bounds/           SETH / fine-grained lower bounds
05-cryptography/           Merkle–Hellman, LLL attacks, density, phase transitions
06-formalizations/         Isabelle/Coq/Lean landscape + this repo's contribution
07-open-problems/          the live frontier
99-sources/                full bibliography
```
