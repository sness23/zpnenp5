---
tags: [subset-sum, formalization, lean, roadmap, np-complete]
aliases: [Poly-Time Roadmap]
---

# Roadmap: Full NP-Completeness of Subset Sum in Lean

**Goal:** upgrade this repo's [[Lean Formalization of the Reduction]] (`satisfiable_iff_subsetSum`, done, sorry-free) into a genuine

```lean
theorem subsetSum_NPComplete : NPComplete subsetSumLang
```

with real definitions of P, NP, and `≤ₚ` over an honest cost model. This note records the verified prior-art inventory (research pass 2026-07-01, all claims checked against primary repos/papers) and the staged plan.

> **Deep-dive companion:** the full research dossier (9 notes, ~1,100 lines — per-ecosystem architecture details, module/theorem names, LOC counts, flag-resolution log, consolidated sources) lives in the docs vault at `~/data/vaults/docs/RESEARCH-polytime-proof-assistants-2026-07/` (start at `00_INDEX.md`). This note is the decision summary; that folder is the evidence.

## Where every ecosystem landed (the short version)

| | Isabelle `poly-reductions` | Isabelle `Cook_Levin` (Balbach) | Coq (Saarland) | **Lean (all efforts)** |
|---|---|---|---|---|
| Model | IMP while-language family (nat-registers → bit-level IMP⁻) | multi-tape TMs | weak CBV λ-calculus **L** | TM2 stub; Kolichala's `ptree` code model; CSLib `TimeM` |
| Programming layer | HOL functions → `compile_nat` → **`by cook`** (proof-producing compiler) | **hand-composed TMs** (~56.5k LOC, "notoriously tedious") | Coq functions → **`extract`** (MetaCoq, push-button correctness) | none mature |
| Poly reduction def | `ispolyred` in NREST: time poly **+ output-size poly** | `≤p` via big-oh-poly TM | Def over L, also with explicit output-size clause | scaffolds only |
| Flagship | ~27 Karp-style poly reductions (incl. XC→SS!) | `NP_complete_SAT` end-to-end | **Cook–Levin + Time Hierarchy** | — |
| Model ↔ TM | quadratic-time, constant-space simulation (arXiv:2503.02975) | native | time direction **mechanized** (ITP 2021); space paper-only | unproven everywhere |

**The four architecture lessons, unanimous across ecosystems:**
1. **Never hand-write machine programs.** Balbach's heroic ~56,518-line TM development is the cautionary tale; the scalable systems built a certifying translation from the prover's own functional language (`by cook`, `extract`).
2. **Separate correctness from cost** (`is_reduction` vs `ispolyred`; `computable` vs `computableTime`). Our repo already follows this: the correctness iff is done independently.
3. **Make output-size polynomiality explicit** — both Coq's Def 2(iii) and Isabelle's `ispolyred` carry it, because their models aren't space-reasonable for free.
4. **The unary trap:** mathlib's `Partrec`/`Primrec` runs over unary-coded ℕ, which cannot honestly encode binary inputs for *poly-time* purposes (Zulip: Bailey, Kolichala). Any Lean framework needs a binary/tree data domain. This is exactly why Kolichala built `ptree`.

## What Lean actually has today (verified)

- **`Turing.TM2ComputableInPolyTime`** (mathlib, Spelier & van Gent 2020): the definition exists; the only theorem ever proven with it is that **the identity function** is poly-time. No composition, no classes. Effectively an unused leaf.
- **`Primrec`/`Partrec`/`Nat.Partrec.Code`** (Carneiro, ITP 2019): mature and excellent — pairing, list closure, universal machine, s-m-n, fixed points. Computability, not complexity — but `Turing.ToPartrec.Code` + `TMToPartrec` give a code-model-to-TM2 bridge we can hope to time-annotate later.
- **Kolichala's Lean 3 repos** (never merged, no paper):
  - `lean_complexity_theory_polytime_trees` — the most polished: data domain `ptree` (unlabeled binary trees, dodging the unary trap), a Kleene-style `code` inductive (`left/right/nil/id/node/comp/case/fix`) modeled on mathlib's `ToPartrec.Code`, `time_bound`, `polytime c := ∃ p : polynomial ℕ, time_bound c p.eval`, typeclasses **`polycodable`** / **`polytime_fun`**, a **`polyfun`** tactic, and poly-time list/binary-arithmetic libraries.
  - `circuits` — "Towards Cook–Levin in Lean": `tencodable` over `Tree Unit`, **three provably equivalent models** (Cobham-style tree recursion ≡ list-based `polytime'` ≡ circuits WIP), `@[complexity]` attribute. Unfinished; explicit TODOs at Cook–Levin and TM equivalence.
- **CSLib** (arXiv:2602.04846; leanprover org, de Moura among authors): the emerging official CS library. Has a `TimeM` cost monad (manual, trusted `tick`s) **and** — verified by direct source inspection — `PolyTimeComputable` on deterministic single-tape TMs **with `.id` and `.comp` (composition) proofs** (`Cslib/Computability/Machines/Turing/SingleTape/Deterministic.lean`). That composition proof already exceeds mathlib's dormant stub, making CSLib the most active locus for machine-model poly-time in Lean 4. Still no complexity classes (no P/NP anywhere). Strategically important: the natural upstream home and invariance-target for our framework.
- **LeanMillenniumPrizeProblems**: `Millennium.InP`/`InNP`/`PolyTimeReducible`/`NPComplete` over TM2 — statement scaffolding only; useful as a definitional comparison target.
- **Simas 2026** (arXiv:2601.15571): **confirmed not prior art** by inspection of the Zenodo Lean sources — its `PolyReduction.poly_time` field contains only *output-size* bounds (no time semantics; uncomputable functions qualify); mathlib's `PolyTime` appears only as an *hypothesis*, never witnessed; the v1 artifact had placeholder theorems (`: True := trivial`). The March version honestly declares the gap ("proving that a specific function is polynomial-time computable on an actual Turing machine is an open problem in formal verification"). Heavy title/version churn (6 titles); cite by version if at all.
- **Cobham precedent** (Coq, not Lean): Heraud & Nowak ITP 2011 mechanized Cobham ≡ Bellantoni–Cook — but **not** Cobham ≡ TM-P (cited to a textbook). A machine-free definition is viable, with that same honest caveat.

**Bottom line:** no Cook–Levin, no NP-completeness, no usable P/NP theory exists in Lean 4. The best design DNA available is Kolichala's (Lean 3, unported); the best institutional lever is CSLib.

## The architecture decision

**Recommendation: the "Kolichala-modernized" path** — a `ptree`-style code model in Lean 4, because:

1. It's Lean-native and already half-designed: port `ptree` → mathlib's existing `Tree Unit`, `code` → a time-annotated cousin of mathlib's `Turing.ToPartrec.Code`.
2. It keeps the door open to the TM connection: mathlib **already** proves TM2 simulates `ToPartrec.Code` (computability); upgrading that simulation with time-accounting is the invariance route (hard, but a scaffold exists — unlike starting from IMP or L in Lean).
3. It sidesteps the unary trap by construction.
4. The `polyfun`/`@[complexity]` tactic sketches show the automation story (our analogue of `by cook`/`extract`) is workable incrementally — we don't need a full metaprogram compiler on day one; typeclass + tactic closure lemmas carry the Karp-reduction workload (Isabelle's Karp21 proves 27 reductions poly with exactly this granularity of primitive).
5. Definitions of P/NP/≤ₚ over the code model mirror Gäher–Kunze's shape (verifier-based NP, explicit output-size clause) — the design that's been through peer review twice.

Fallback/complement: state the *final* theorems parametrically over a `ComplexityModel` structure so that if CSLib ships an official framework, we instantiate rather than rewrite. CSLib's existing `PolyTimeComputable` (single-tape TM, with composition) is both the natural invariance target for M5(a) and a candidate collaboration point — proving *concrete* functions poly-time on raw TMs is exactly the Balbach trap, so the division of labor would be: our tree/code layer for proving, their TM layer for grounding.

## The staged plan (mirrors the session task list)

**M1 — Beachhead (no framework needed). ✅ DONE (2026-07-01).** Re-expressed the reduction as `reduceRaw : ℕ → RawFormula → List ℕ × ℕ` on plain data (`SubsetSum/Raw.lean`), proved agreement with the abstract construction and the fully list-level `satisfiable_iff_sublistSum` ("satisfiable ⟺ some *sublist* of the output sums to the target", `SubsetSum/RawAgree.lean`), proved `reduceRaw_primrec : Primrec₂ reduceRaw` (`SubsetSum/RawPrimrec.lean`), and the output-size bounds (`2ℓ + 2k` numbers, each `< 10^(ℓ+k)`). All sorry-free, standard axioms only. Net theorem: *the reduction is a primitive recursive function with polynomially bounded output.* *(Primrec over unary ℕ is honest here: primitive recursiveness isn't a timing claim; the unary trap only bites poly-time.)*

**M2 — PTime MVP. 🟡 BEACHHEAD LANDED (2026-07-02).** Port/modernize the `polytime_trees` design: `Tree Unit` encodings (`PolyCodable`), time-bounded `code` evaluation, `PolyTime` predicate, closure lemmas (comp, pairing, `List.map`/`foldr` with size bounds), `polyfun`-style tactic. Success criterion: `PolyTimeFun reduce`. This is the single biggest engineering item before the stretch goals.
*Landed so far* (`PTime/` lib, sorry-free, standard axioms): `PTree := Tree Unit`; `Code` inductive (`nil/id/left/right/node/comp/cond/fix`); **big-step cost semantics `EvalTime c x y t` as an inductive Prop** (Isabelle `big_step_t` style — chosen over Kolichala's fuel/`Part` for zero termination bookkeeping); `EvalTime.deterministic` (result + cost); `TimeBound`/`PolyBounded` (monomial form `∃ c k, T n ≤ c*(n+1)^k`)/`PolyTime`/`PolySizeFun`/`PolyTimeFun` (time **and** output-size, per Gäher–Kunze (iii)); `polyTimeFun_id/const_nil/left/right`; and **`PolyTimeFun.comp`** — composition closure, with the through-the-monomial-bound monotonicity trick. *Second increment (same day):* `Code.const`/`polyTimeFun_const`, `PolyTimeFun.node` (pairing), `PolyTimeFun.cond` (case split), `PolyBounded.mul`/`.monom_comp`, and **`PolyTimeFun.fix`** — closure under the loop combinator via a spec-level transcript relation `FixReaches F m x z k` (`PTime/Fix.lean`; hypotheses: poly-time body + poly iteration bound + poly state-size bound; loop output size derived for free via `FixReaches.out_size`). *Third increment:* **`PTime/Encode.lean`** — `PolyCodable` typeclass (spec-level `decode`, `encode_injective`); instances for `PTree`/`Unit`/`Bool`/pairs/lists/**binary ℕ** (little-endian bit spine, Θ(log n), WF roundtrip proof); `PolyTimeFun₁`/`PolyTimeFun₂` lifted via agreement-on-encodings; `id`/`const`/`fst`/`snd`/`comp`/`pair` lemmas; aligned encodings make `Prod.mk` and `List.cons` computable by `Code.id`; kernel-checked encoding examples. *Fourth increment:* `Code.cond` refactored to **left-subtree dispatch** (loop bodies must test a component; mirrors Kolichala's `case`); concrete `decide +kernel` sanity checks added to `Encode.lean` (correcting the previous increment's report, which claimed them in-file while they were scratch-only); `PolyTimeFun₁.congr`, `PolyTimeFun₂.comp₂`; and **`PTime/List.lean`** — `fixReaches_of_measure` (measure-parameterized transcript builder), `revAppendT`/`revAppendStep` with `polyTimeFun_revAppendT` via `PolyTimeFun.fix`, and lifted **`polyTimeFun₂_reverseAux` / `polyTimeFun₁_reverse` / `polyTimeFun₂_append`** — the first end-to-end poly-time list operations. *Fifth increment:* **`PTime/NatBits.lean`** — the spec layer of binary addition: `natBits` (little-endian canonical bits), **`encodeNat_eq`** (a number *is* its bit list under the aligned encodings), ripple-carry `bitsAdd`, and the mathematical core **`bitsAdd_natBits : bitsAdd c (natBits m) (natBits n) = natBits (m + n + c.toNat)`**. *Sixth increment:* **`PolyTimeFun.condOn`** (dispatch on any poly-computed discriminee — kills state-rotation plumbing) and **`PTime/NatAdd.lean` stage 1**: `headOr`/`tailOr`, the full-adder table `addBits3`, the loop body `addStep` (halts with state unchanged; poly proofs are pure combinator chains, first-try compile), and semantic step lemmas `addStep_halt/flush/left/right/both` mirroring `bitsAdd`'s equations. Pow skipped (reduceRaw is Horner: add/mul suffice). *Seventh increment:* **`polyTimeFun₂_add : PolyTimeFun₂ (· + ·)` — binary addition is polynomial-time, end to end** (junk-input transcript via the weighted measure `μAdd = 2(|xs|+|ys|)+|c|` with only 3 decrease cases; fuel-based total `addLoopT`; semantic spec `acc = (bitsAdd c xs ys).reverseAux acc`; assembly through `PolyTimeFun.fix` + `reverseT`; correctness chains `encodeNat_eq → addLoopT_spec → revAppendT_encode → bitsAdd_natBits`). *Eighth increment:* `ofBits`/`ofBits_natBits`; **`PTime/NatMul.lean` stage 1** — `shiftT` (guarded doubling), **`mulStep` whose body calls `addT`** (loop bodies compose with proven poly functions), semantic step lemmas, and the value spec `mulAccVal_natBits : mulAccVal (natBits m) n 0 = m * n`. ⚠️ Stage-2 prerequisite identified: junk-input analysis needs an *additive* `addT` size bound — provable via the monotone potential `Φ(s) = |s| + |carry|` on the addition loop (multiplicative bounds iterate to 13^k junk blowup). Remaining: mult stage 2 (Φ-lemma → `addT_size` → transcripts → `polyTimeFun₂_mul`), `List.map` closure, `PolyCodable RawFormula`, `polyfun` tactic, acceptance test `PolyTimeFun₁ reduceRaw`. Design details: `ARCH-lean-polytime-framework.md` (docs vault). Reference clones in `ref/`.

**M3 — Classes and the reduction.** `Language`, verifier-based `InNP` (with poly-size certificates), `≤ₚ` (with output-size clause), `NPComplete`; prove `subsetSum ∈ NP` (verifier sums the certificate subset — needs poly-time binary addition from M2's library) and `threeSat ≤ₚ subsetSum` (M1's function + M2's proof + the existing correctness iff).

**M4 — The honest waypoint.** `theorem subsetSum_NPComplete_of_threeSat_NPHard : NPHard threeSat → NPComplete subsetSum`. This conditional form is exactly how Isabelle's Karp21 shipped for years (Kreuzer's AFP lattice-hardness entry *still* cites it as an assumption) — a publishable, respectable milestone.

**M5 — The endgame (community-scale, independent halves).**
(a) *Invariance:* time-annotate mathlib's `ToPartrec.Code` ↔ TM2 simulation → our PTime = TM-P. Coq needed a POPL paper for the analogous result; budget accordingly.
(b) *Cook–Levin in Lean:* never attempted. Two published routes to choose from: Balbach's oblivious-TM/Arora–Barak (all-in-one-model, brutal) vs Gäher–Kunze's "compute in the nice model, use TMs only as the local-step intermediate" (the better fit for our architecture). Either half makes M4 unconditional.

## Reusable assets spotted in the research

- Isabelle's **`Karp21/XC_To_SS_Poly`-style split** (correctness file + `_Poly` file per reduction) — we already mirror it; keep doing so.
- Isabelle's `ispolyred` **composition theorem** (`ispolyred_trans`) — port its statement shape early; it's what makes a reduction *library* out of reduction *files*.
- Gäher–Kunze's **NP definition** (Def 4) and poly-time definition with clause (iii) — copy the shape verbatim.
- Balbach's **verifier-based NP** (no nondeterministic TMs anywhere) — independent confirmation that skipping NTMs is the right call.
- mathlib's `Encoding`/`FinEncoding` + Kolichala's `polycodable` — merge into one `PolyCodable` design.

## Key risks

1. **M2 scope creep** — the tactic can rathole; Isabelle's `cook` and Coq's `extract` each took person-years. Mitigation: hand-prove closure lemmas first, automate only what M3 actually needs.
2. **Model regret** — if CSLib ships classes over a different model, we'd be off-standard. Mitigation: parametric final statements (above).
3. **Time-bound synthesis pain** — Coq's experience: users supply closed-form bounds, tools check recurrences. Plan for semi-automatic, not automatic.
4. **Lean 3 → 4 porting friction** on Kolichala's code — treat his repos as *design documents*, not diffs.

## Sources

Isabelle: [poly-reductions repo](https://github.com/rosskopfs/poly-reductions) · [arXiv:2503.02975](https://arxiv.org/abs/2503.02975) (HOL→IMP, quadratic-time/constant-space TM simulation) · [NREST AFP entry](https://www.isa-afp.org/entries/NREST.html) · [Cook_Levin AFP](https://www.isa-afp.org/entries/Cook_Levin.html) (~56.5k LOC; full proof document is 875 pages).
Coq: Forster–Kunze [certifying extraction, ITP 2019](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITP.2019.17) · Forster–Kunze–Roth POPL 2020 [arXiv:1902.07515](https://arxiv.org/abs/1902.07515) · [time-invariance mechanization, ITP 2021](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITP.2021.19) · Gäher–Kunze [Cook–Levin, ITP 2021](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITP.2021.20) · [coq-library-complexity](https://github.com/uds-psl/coq-library-complexity).
Lean: [polytime_trees](https://github.com/prakol16/lean_complexity_theory_polytime_trees) · [circuits](https://github.com/prakol16/circuits) · [mathlib TM2ComputableInPolyTime](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Computability/TMComputable.html) · Carneiro [arXiv:1810.08380](https://arxiv.org/abs/1810.08380) · [CSLib](https://github.com/leanprover/cslib) / [arXiv:2602.04846](https://arxiv.org/abs/2602.04846) · [LeanMillenniumPrizeProblems](https://github.com/lean-dojo/LeanMillenniumPrizeProblems) · [Zulip "Computational Complexity Theory" thread](https://leanprover-community.github.io/archive/stream/113488-general/topic/Computational.20Complexity.20Theory.html).
Cobham: Heraud & Nowak, ITP 2011 [arXiv:1102.5495](https://arxiv.org/abs/1102.5495) (Cobham ≡ Bellantoni–Cook mechanized; Cobham ≡ TM-P **not** mechanized).

## Related

- [[Lean Formalization of the Reduction]] — the completed core this builds on
- [[Formalized Proofs of NP-Completeness]] — the cross-assistant landscape
- [[Cook-Levin Theorem]] — what M5(b) would mechanize
