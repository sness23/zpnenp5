/-
Copyright (c) 2026 sness. All rights reserved.
Released under Apache 2.0 license.

# PTime.Encode — encodings of data types into `PTree`

`PolyCodable α` packages an injective encoding of `α` into binary trees.
`PolyTimeFun₁`/`PolyTimeFun₂` lift `PolyTimeFun` to encoded types: `f` is
poly-time iff *some* poly-time tree function agrees with `f` on encodings
(behaviour off the image of `encode` is unconstrained).

Design notes:
* `decode` is specification-level (it gives injectivity and, later, languages
  and certificates). No poly-time condition is imposed on it by the class;
  where M3 needs poly-time decodability it is provided per type.
* Encodings are aligned so that constructors are free: `encode (a, b)` and
  `encode (a :: l)` are literally `node` of the component encodings, hence
  `Prod.mk` and `List.cons` are computed by `Code.id`.
* ℕ is encoded in **binary** (little-endian bits along a right spine), per the
  "unary trap" lesson from the research pass — `encode n` has size Θ(log n).
-/
import PTime.Polytime

namespace PTime

/-- An injective encoding of `α` into `PTree`, with a specification-level
decoder witnessing injectivity. -/
class PolyCodable (α : Type*) where
  /-- encode a value as a binary tree -/
  encode : α → PTree
  /-- specification-level decoder -/
  decode : PTree → Option α
  /-- decoding inverts encoding -/
  decode_encode : ∀ a, decode (encode a) = some a

export PolyCodable (encode decode decode_encode)

variable {α β γ : Type*}

theorem encode_injective (α : Type*) [PolyCodable α] :
    Function.Injective (encode : α → PTree) := by
  intro a b h
  have ha := decode_encode a
  rw [h, decode_encode] at ha
  exact (Option.some.inj ha).symm

instance : PolyCodable PTree where
  encode := id
  decode := some
  decode_encode _ := rfl

instance : PolyCodable Unit where
  encode _ := .nil
  decode _ := some ()
  decode_encode _ := rfl

/-! ## Booleans -/

/-- `false ↦ nil`, `true ↦ node nil nil`. -/
def encodeBool (b : Bool) : PTree := if b then .node () .nil .nil else .nil

def decodeBool : PTree → Option Bool
  | .nil => some false
  | .node _ _ _ => some true

instance : PolyCodable Bool where
  encode := encodeBool
  decode := decodeBool
  decode_encode b := by cases b <;> rfl

/-! ## Pairs -/

def encodePair [PolyCodable α] [PolyCodable β] (p : α × β) : PTree :=
  .node () (encode p.1) (encode p.2)

def decodePair [PolyCodable α] [PolyCodable β] : PTree → Option (α × β)
  | .nil => none
  | .node _ l r =>
    match (decode l : Option α), (decode r : Option β) with
    | some a, some b => some (a, b)
    | _, _ => none

instance [PolyCodable α] [PolyCodable β] : PolyCodable (α × β) where
  encode := encodePair
  decode := decodePair
  decode_encode p := by simp [encodePair, decodePair, decode_encode]

/-! ## Lists -/

def encodeList [PolyCodable α] : List α → PTree
  | [] => .nil
  | a :: l => .node () (encode a) (encodeList l)

def decodeList [PolyCodable α] : PTree → Option (List α)
  | .nil => some []
  | .node _ l r =>
    match (decode l : Option α), decodeList r with
    | some a, some as => some (a :: as)
    | _, _ => none

instance [PolyCodable α] : PolyCodable (List α) where
  encode := encodeList
  decode := decodeList
  decode_encode l := by
    induction l with
    | nil => rfl
    | cons a l ih => simp [encodeList, decodeList, decode_encode, ih]

/-! ## Binary naturals -/

/-- Binary encoding of `ℕ`: `0 ↦ nil`; otherwise a `node` carrying the low bit
(`nil` = 0, `node nil nil` = 1) and the encoding of `n / 2`. Little-endian
bits along the right spine; size Θ(log n). -/
def encodeNat : ℕ → PTree
  | 0 => .nil
  | n + 1 =>
    .node () (if (n + 1) % 2 = 1 then .node () .nil .nil else .nil)
      (encodeNat ((n + 1) / 2))
termination_by n => n
decreasing_by exact Nat.div_lt_self (Nat.succ_pos _) Nat.one_lt_two

def decodeNatAux : PTree → ℕ
  | .nil => 0
  | .node _ b rest => (if b = Tree.nil then 0 else 1) + 2 * decodeNatAux rest

theorem decodeNatAux_encodeNat : ∀ n : ℕ, decodeNatAux (encodeNat n) = n
  | 0 => by simp [encodeNat, decodeNatAux]
  | m + 1 => by
    have ih := decodeNatAux_encodeNat ((m + 1) / 2)
    rw [encodeNat, decodeNatAux, ih]
    rcases Nat.mod_two_eq_zero_or_one (m + 1) with h | h
    · rw [h]
      simp
      omega
    · rw [h]
      simp
      omega
termination_by n => n
decreasing_by exact Nat.div_lt_self (Nat.succ_pos _) Nat.one_lt_two

instance : PolyCodable ℕ where
  encode := encodeNat
  decode t := some (decodeNatAux t)
  decode_encode n := by rw [decodeNatAux_encodeNat]

/-! ## Poly-time functions between encoded types -/

/-- `f : α → β` is polynomial-time computable relative to the encodings:
some poly-time tree function agrees with `f` on encoded inputs. -/
def PolyTimeFun₁ [PolyCodable α] [PolyCodable β] (f : α → β) : Prop :=
  ∃ F : PTree → PTree, PolyTimeFun F ∧ ∀ a, F (encode a) = encode (f a)

/-- Binary version, via the pair encoding. -/
def PolyTimeFun₂ [PolyCodable α] [PolyCodable β] [PolyCodable γ]
    (f : α → β → γ) : Prop :=
  PolyTimeFun₁ fun p : α × β => f p.1 p.2

theorem polyTimeFun₁_id [PolyCodable α] : PolyTimeFun₁ (fun a : α => a) :=
  ⟨fun x => x, polyTimeFun_id, fun _ => rfl⟩

theorem polyTimeFun₁_const [PolyCodable α] [PolyCodable β] (b : β) :
    PolyTimeFun₁ (fun _ : α => b) :=
  ⟨fun _ => encode b, polyTimeFun_const _, fun _ => rfl⟩

theorem PolyTimeFun₁.comp [PolyCodable α] [PolyCodable β] [PolyCodable γ]
    {g : β → γ} {f : α → β} (hg : PolyTimeFun₁ g) (hf : PolyTimeFun₁ f) :
    PolyTimeFun₁ (fun a => g (f a)) := by
  obtain ⟨G, hG, hGe⟩ := hg
  obtain ⟨F, hF, hFe⟩ := hf
  refine ⟨fun x => G (F x), hG.comp hF, fun a => ?_⟩
  show G (F (encode a)) = encode (g (f a))
  rw [hFe, hGe]

theorem polyTimeFun₁_fst [PolyCodable α] [PolyCodable β] :
    PolyTimeFun₁ (fun p : α × β => p.1) :=
  ⟨treeLeft, polyTimeFun_left, fun _ => rfl⟩

theorem polyTimeFun₁_snd [PolyCodable α] [PolyCodable β] :
    PolyTimeFun₁ (fun p : α × β => p.2) :=
  ⟨treeRight, polyTimeFun_right, fun _ => rfl⟩

/-- Pairing of poly-time functions. -/
theorem PolyTimeFun₁.pair [PolyCodable α] [PolyCodable β] [PolyCodable γ]
    {f : α → β} {g : α → γ} (hf : PolyTimeFun₁ f) (hg : PolyTimeFun₁ g) :
    PolyTimeFun₁ (fun a => (f a, g a)) := by
  obtain ⟨F, hF, hFe⟩ := hf
  obtain ⟨G, hG, hGe⟩ := hg
  refine ⟨fun x => Tree.node () (F x) (G x), hF.node hG, fun a => ?_⟩
  show Tree.node () (F (encode a)) (G (encode a)) = _
  rw [hFe, hGe]
  rfl

/-- `PolyTimeFun₁` respects pointwise equality of functions. -/
theorem PolyTimeFun₁.congr [PolyCodable α] [PolyCodable β] {f g : α → β}
    (h : PolyTimeFun₁ f) (hfg : ∀ a, f a = g a) : PolyTimeFun₁ g := by
  obtain ⟨F, hF, hFe⟩ := h
  exact ⟨F, hF, fun a => by rw [hFe, hfg]⟩

/-- Applying a binary poly-time function to two poly-time arguments. -/
theorem PolyTimeFun₂.comp₂ {δ : Type*}
    [PolyCodable α] [PolyCodable β] [PolyCodable γ] [PolyCodable δ]
    {f : β → γ → δ} {g : α → β} {h : α → γ}
    (hf : PolyTimeFun₂ f) (hg : PolyTimeFun₁ g) (hh : PolyTimeFun₁ h) :
    PolyTimeFun₁ (fun a => f (g a) (h a)) :=
  PolyTimeFun₁.comp (g := fun p : β × γ => f p.1 p.2) hf (hg.pair hh)

/-- `Prod.mk` is computed by the identity code (aligned encodings). -/
theorem polyTimeFun₂_mk [PolyCodable α] [PolyCodable β] :
    PolyTimeFun₂ (fun (a : α) (b : β) => (a, b)) :=
  ⟨fun x => x, polyTimeFun_id, fun _ => rfl⟩

/-- `List.cons` is computed by the identity code (aligned encodings). -/
theorem polyTimeFun₂_cons [PolyCodable α] :
    PolyTimeFun₂ (fun (a : α) (l : List α) => a :: l) :=
  ⟨fun x => x, polyTimeFun_id, fun _ => rfl⟩

/-- Smoke test: swapping a pair is poly-time, by pairing the projections. -/
example [PolyCodable α] [PolyCodable β] :
    PolyTimeFun₁ (fun p : α × β => (p.2, p.1)) :=
  PolyTimeFun₁.pair polyTimeFun₁_snd polyTimeFun₁_fst

/-! ## Concrete sanity checks -/

/-- `5 = 101₂` encodes as bits `[1,0,1]` (little-endian) on a right spine. -/
example : encodeNat 5 =
    .node () (.node () .nil .nil)
      (.node () .nil (.node () (.node () .nil .nil) .nil)) := by
  decide +kernel

example : decodeNatAux (encodeNat 37) = 37 := by decide +kernel

example : (decode (encode [true, false]) : Option (List Bool)) = some [true, false] :=
  decode_encode _

end PTime
