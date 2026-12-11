/-!
# Structural faults in the rule books of the National Health Insurance

`scripts/nhi.py` reads three documents of 全民健康保險:

* 藥品給付規定 (附件六 of 全民健康保險藥物給付項目及支付標準), the rules for drugs;
* 特殊材料給付規定 (附件七), the rules for medical devices;
* 醫療服務給付項目及支付標準, the fee schedule, from the open data of the insurer.

The documents cite each other by code and by number. `TaiwanLaw/NhiFaults.lean`, which the script
writes, holds what the script read: the codes, the section numbers, the dates and the citations.
The theorems there recompute, from these lists only, which citations point at nothing.

Two kinds of theorem are in that file. A theorem `f_…` proves one fault. The other theorems are
about every citation of one kind: they give the full list of the citations that fail, so they also
prove that all the others succeed.

Lean checks the lists as the script read them. The two rule books exist only as PDF, and the
script reads the text layer of the PDF. Lean cannot find an error that the script makes when it
reads a document, because the same script writes the data that Lean checks.
-/

namespace TaiwanLaw.Nhi

/-! ## Codes -/

/-- The place of a character in the alphabet of the codes: `0`–`9`, `A`–`Z`, `-` and `.`.
No character has the place 0, so codes of different lengths get different numbers. -/
def digit (ch : Char) : Nat :=
  if ch.isDigit then ch.toNat - 47
  else if ch.isUpper then ch.toNat - 54
  else if ch == '-' then 37 else 38

/-- A code as a number in base 39. -/
def encode (s : String) : Nat := s.foldl (fun n ch => n * 39 + digit ch) 0

/-- `c! "01035B"` is the number of the code 01035B. Lean computes the number when it reads the
file, so the theorems can name codes as text and the kernel compares numbers. -/
macro "c!" s:str : term => pure (Lean.Syntax.mkNumLit (toString (encode s.getString)))

/-- A part of a list of codes, with a lower and an upper bound for its codes. The bounds let the
kernel skip a part without reading it. -/
structure Chunk where
  lo : Nat
  hi : Nat
  codes : List Nat

/-- The bounds of the chunk hold for each of its codes. -/
def Chunk.ok (k : Chunk) : Bool := k.codes.all fun x => k.lo ≤ x && x ≤ k.hi

/-- All the codes of a list of chunks. -/
def codes (ks : List Chunk) : List Nat := ks.flatMap (·.codes)

/-- Is the code in one of the chunks? Only a chunk whose bounds allow the code is read. -/
def listed (ks : List Chunk) (c : Nat) : Bool :=
  ks.any fun k => k.lo ≤ c && c ≤ k.hi && k.codes.contains c

/-- When the bounds hold, `listed` is the same as a search through all the codes. -/
theorem listed_iff (ks : List Chunk) (h : ks.all Chunk.ok = true) (c : Nat) :
    listed ks c = true ↔ c ∈ codes ks := by
  simp only [listed, codes, List.any_eq_true, List.mem_flatMap, Bool.and_eq_true,
    decide_eq_true_eq, List.contains_iff_mem]
  constructor
  · rintro ⟨k, hk, -, hc⟩
    exact ⟨k, hk, hc⟩
  · rintro ⟨k, hk, hc⟩
    have hok := List.all_eq_true.mp h k hk
    have hb := List.all_eq_true.mp hok c hc
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hb
    exact ⟨k, hk, hb, hc⟩

/-- The cited codes that the chunks do not have, in the order of the citations. -/
def missing (ks : List Chunk) (cited : List (List Nat)) : List Nat :=
  cited.flatMap fun xs => xs.filter fun c => !listed ks c

/-- Each code of `missing` is cited and is not one of the codes; each cited code that is not in
`missing` is one of the codes. -/
theorem mem_missing (ks : List Chunk) (h : ks.all Chunk.ok = true) (cited : List (List Nat))
    (c : Nat) : c ∈ missing ks cited ↔ c ∈ cited.flatten ∧ c ∉ codes ks := by
  have hl := listed_iff ks h c
  simp only [missing, List.mem_flatMap, List.mem_filter, List.mem_flatten, Bool.not_eq_true',
    ← Bool.not_eq_true, hl]
  constructor
  · rintro ⟨xs, hxs, hc, hn⟩
    exact ⟨⟨xs, hxs, hc⟩, hn⟩
  · rintro ⟨⟨xs, hxs, hc⟩, hn⟩
    exact ⟨xs, hxs, hc, hn⟩

/-- The cited codes that are found: with `missing`, a proof that all the others are found. -/
theorem resolved {ks : List Chunk} {cited : List (List Nat)} {out : List Nat}
    (h : ks.all Chunk.ok = true) (hm : missing ks cited = out) {c : Nat}
    (hc : c ∈ cited.flatten) (hn : c ∉ out) : c ∈ codes ks :=
  Decidable.byContradiction fun hx => hn (hm ▸ (mem_missing ks h cited c).mpr ⟨hc, hx⟩)

/-! ## Numbered sections and lists -/

/-- A section number of the drug rules as a number in base 1000: 9.85.1 is 9 085 001. No part of
a section number is 0, so different section numbers get different numbers. -/
def sectionNumber (s : String) : Nat :=
  (s.splitOn ".").foldl (fun n part => n * 1000 + part.toNat!) 0

/-- `sec! "9.85.1"` is the number of section 9.85.1. -/
macro "sec!" s:str : term => pure (Lean.Syntax.mkNumLit (toString (sectionNumber s.getString)))

/-- The section one level up: 9.85 for 9.85.1. -/
def parent (s : Nat) : Nat := s / 1000

/-- The sections of three or more levels whose parent is absent: 5.4.1.1 with no 5.4.1.
The parent of a section of two levels is a 節, which is not a numbered section. -/
def orphans (ks : List Chunk) : List Nat :=
  ks.flatMap fun k => k.codes.filter fun s => 1000000 ≤ s && !listed ks (parent s)

/-- The labels of a list are 1, 2, 3, … in order. -/
def ordered (labels : List Nat) : Bool := labels == List.range' 1 labels.length

/-- A 附表 of the drug rules: `(26, 3, 0)` is 附表二十六之三, `(2, 0, 4)` is 附表二-D. -/
abbrev Table := Nat × Nat × Nat

/-- A citation finds a 附表 when the 附表 has that label. A citation with no letter also finds
the 附表 that divide the cited one: 附表二 finds 附表二-A, and 附表二十六 finds 附表二十六之一. -/
def finds (tables : List Table) (ref : Table) : Bool :=
  tables.any fun t => t == ref || (ref.2.2 == 0 && t.1 == ref.1 && (ref.2.1 == 0 || t.2.1 == ref.2.1))

/-- The citations that find no 附表. -/
def lost (tables cited : List Table) : List Table := cited.filter fun t => !finds tables t

/-! ## Dates -/

/-- A date of the 民國 calendar: `(94, 5, 1)` is 094/05/01. -/
abbrev Date := Nat × Nat × Nat

def Date.lt (a b : Date) : Bool :=
  a.1 < b.1 || (a.1 == b.1 && (a.2.1 < b.2.1 || (a.2.1 == b.2.1 && a.2.2 < b.2.2)))

/-- One version of a device rule: its class code, its first day and its last day. -/
abbrev Version := Nat × Date × Date

/-- The versions that stop before they start. -/
def backwards (parts : List (List Version)) : List Version :=
  parts.flatMap fun vs => vs.filter fun v => v.2.2.lt v.2.1

end TaiwanLaw.Nhi
