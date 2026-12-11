/-!
# References to the elements and references to the consequences

A provision often does not state its own result. It says that other rules apply:
「依關於不當得利之規定」, 「準用第…條之規定」. Doctrine separates two kinds of such a reference.

* 構成要件準用 (Rechtsgrundverweisung): the claim exists only when the facts also meet the
  elements of the rules referred to.
* 法律效果準用 (Rechtsfolgenverweisung): the elements that the provision itself states are
  sufficient, and only the consequences come from the rules referred to.

This file gives the two kinds a meaning and proves how they relate. It then records four
provisions of 民法 that use the same words, 「依關於不當得利之規定」, and that the Supreme Court
and writers put in different kinds. The last theorem says that no rule that looks only at the
words can give these four classifications. The checker in `scripts/statutes.py` looks only at
words and structure, so it cannot tell the two kinds apart.

The classifications are data from the sources named below. Lean does not check that a source
says what this file records, and it does not decide the kind of any other provision.
-/

namespace TaiwanLaw.ReferenceKinds

/-- The kind of a reference. -/
inductive Kind where
  /-- 構成要件準用: the elements of the rules referred to must also be met. -/
  | elements
  /-- 法律效果準用: only the consequences come from the rules referred to. -/
  | consequence
  deriving DecidableEq, Repr

/-- A provision that refers to other rules. -/
structure Reference (Facts : Type) where
  /-- The elements that the provision itself states. -/
  own : Facts → Prop
  /-- The elements of the rules that it refers to. -/
  target : Facts → Prop

variable {Facts : Type}

/-- The claim exists on these facts when the reference is read as this kind. -/
def Reference.applies (r : Reference Facts) : Kind → Facts → Prop
  | .elements, f => r.own f ∧ r.target f
  | .consequence, f => r.own f

/-- A claim under the reading 構成要件準用 is also a claim under the reading 法律效果準用. -/
theorem consequence_of_elements (r : Reference Facts) (f : Facts) :
    r.applies .elements f → r.applies .consequence f :=
  And.left

/-- The two readings give different answers on exactly the facts that meet the elements of the
provision and do not meet the elements of the rules referred to. -/
theorem differ_iff (r : Reference Facts) (f : Facts) :
    (r.applies .consequence f ∧ ¬ r.applies .elements f) ↔ (r.own f ∧ ¬ r.target f) :=
  ⟨fun ⟨ho, hn⟩ => ⟨ho, fun ht => hn ⟨ho, ht⟩⟩, fun ⟨ho, hn⟩ => ⟨ho, fun h => hn h.2⟩⟩

/-- The kind makes no difference on any facts exactly when the elements of the provision already
include the elements of the rules referred to. This is the reason that writers give for 民法
第 266 條第 2 項 and 第 419 條第 2 項: the provision itself shows that the legal ground is gone. -/
theorem same_iff_included (r : Reference Facts) :
    (∀ f, r.applies .elements f ↔ r.applies .consequence f) ↔ (∀ f, r.own f → r.target f) :=
  ⟨fun h f ho => ((h f).mpr ho).2, fun h f => ⟨And.left, fun ho => ⟨ho, h f ho⟩⟩⟩

/-! ## Unjust enrichment: a case where the kind decides the result -/

/-- The facts that 民法第 179 條 and 第 816 條 ask about. -/
structure Enrichment where
  /-- 一方受利益 -/
  benefit : Bool
  /-- 致他方受損害 -/
  loss : Bool
  /-- 有法律上之原因 -/
  ground : Bool
  /-- The loss came from 添附 (第 811 條 to 第 815 條). -/
  accession : Bool

/-- 民法第 179 條: a benefit, a loss of another person, and no legal ground. -/
def unjust (f : Enrichment) : Prop := f.benefit = true ∧ f.loss = true ∧ f.ground = false

/-- 民法第 816 條: 因前五條之規定而受損害者，得依關於不當得利之規定，請求償還價額。 -/
def accession : Reference Enrichment where
  own f := f.accession = true ∧ f.loss = true
  target := unjust

/-- The facts of 最高法院 104 年度台上字第 1356 號, in a simple form: asphalt became part of the
land by 添附, and the party that got the benefit got it under its contract with the builder. -/
def paving : Enrichment := { benefit := true, loss := true, ground := true, accession := true }

/-- Read as 法律效果準用, 第 816 條 gives a claim on these facts. -/
theorem paving_consequence : accession.applies .consequence paving := by
  simp [Reference.applies, accession, paving]

/-- Read as 構成要件準用, it gives none: the benefit has a legal ground. The Supreme Court read
第 816 條 this way, and the claim failed. -/
theorem paving_elements : ¬ accession.applies .elements paving := by
  simp [Reference.applies, accession, unjust, paving]

/-! ## The same words, two kinds -/

/-- A provision, the words of its reference, and the kind that the source gives it. -/
structure Provision where
  article : String
  words : String
  kind : Kind
  source : String
  deriving DecidableEq

/-- The four provisions of 民法 below have these words. -/
def words : String := "依關於不當得利之規定"

/-- 「須具備不當得利請求權之構成要件」 -/
def art197 : Provision :=
  ⟨"民法第 197 條第 2 項", words, .elements, "最高法院 110 年度台上字第 3048 號、106 年度台上字第 1062 號"⟩

/-- 「係指法律構成要件之準用，非僅指法律效果而言」 -/
def art816 : Provision :=
  ⟨"民法第 816 條", words, .elements, "最高法院 104 年度台上字第 1356 號"⟩

/-- 「僅在於準用不當得利之法律效力，不需要及於其構成要件」 -/
def art266 : Provision :=
  ⟨"民法第 266 條第 2 項", words, .consequence,
   "黃茂榮，不當得利的概念及構成要件（二），植根雜誌第 27 卷第 5 期；王澤鑑，不當得利"⟩

/-- The same passage as for 第 266 條第 2 項. -/
def art419 : Provision :=
  ⟨"民法第 419 條第 2 項", words, .consequence,
   "黃茂榮，不當得利的概念及構成要件（二），植根雜誌第 27 卷第 5 期；王澤鑑，不當得利"⟩

def provisions : List Provision := [art197, art816, art266, art419]

/-- No function from the words of a reference to its kind gives the kinds of these four
provisions. A checker that reads only the words cannot classify them. -/
theorem words_do_not_decide : ¬ ∃ g : String → Kind, ∀ p ∈ provisions, g p.words = p.kind := by
  intro ⟨g, h⟩
  have a : g words = Kind.elements := h art816 (by simp [provisions])
  have b : g words = Kind.consequence := h art266 (by simp [provisions])
  exact absurd (a.symm.trans b) (by decide)

end TaiwanLaw.ReferenceKinds
