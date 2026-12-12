import TaiwanLaw.Statutes

/-! Direct references and content checks. Resolving the name of a law is separate. -/
namespace TaiwanLaw.Tax
open Statutes

structure Citation where
  n : Nat
  k : Nat
  para : Option Nat
  item : Option Nat
  deriving DecidableEq, Repr, Lean.ToJson

def readWithRest (s : Text) : Option (Citation × Text) := do
  let some (.art n k, rest) := tok? s | none
  let (p, rest) := match tok? rest with
    | some (.para p, more) => (some p, more)
    | _ => (none, rest)
  let (i, rest) := match tok? rest with
    | some (.item i, more) => (some i, more)
    | _ => (none, rest)
  return (⟨n, k, p, i⟩, rest)

def problem (c : Citation) (lines : List Text) : Option String := Id.run do
  if isDeleted lines then return some "deleted"
  if c.para.isNone && c.item.isNone then return none
  let p := parse lines
  if p.table then return none
  if let some n := c.para then
    if n > p.paras.length then return some "paragraph"
  if let some i := c.item then
    let groups := match c.para with
      | some n => [p.itemLabels[n-1]?.getD []]
      | none => p.itemLabels
    if !groups.any (·.contains i) then return some "item"
  return none

/-- A named citation may continue with another item in the same paragraph. -/
def listedItems : Nat → Text → List Nat
  | fuel+1, sep :: more =>
    if [zc!"、", zc!"及", zc!"或", zc!"與"].contains sep then
      match tok? more with
      | some (.item i, rest) => i :: listedItems fuel rest
      | _ => []
    else []
  | _, _ => []

def citations (s : Text) : List Citation := Id.run do
  let some (c, rest) := readWithRest s | return []
  if c.item.isNone then return [c]
  return c :: (listedItems 16 rest).map fun i => {c with item := some i}

/-- An unqualified item may occur in several paragraphs. Keep every match. -/
def selected (c : Citation) (p : Parsed) : List Text := Id.run do
  let ps := match c.para with
    | some n => p.paras.reverse[n-1]?.toList
    | none => p.paras.reverse
  return ps.flatMap fun q => match c.item with
    | some i => (q.items.filter (·.label == i)).map (flat ·.text)
    | none => flat q.text :: q.items.reverse.map (flat ·.text)

/-- A keyword exists in the same article but not at the cited location. -/
def elsewhere (c : Citation) (word : Text) (lines : List Text) : Bool :=
  let p := parse lines
  let here := selected c p
  !p.table && !here.isEmpty && !word.isEmpty && !here.any (isInfix word) && p.nodes.any (isInfix word)

example : elsewhere ⟨1,0,some 1,none⟩ (zt!"定之") [zt!"正文。",zt!"由財政部定之。"] := by decide +kernel
example : ¬ elsewhere ⟨1,0,some 1,none⟩ (zt!"但") [zt!"如下：",zt!"一、甲。但乙除外。",zt!"但書"] := by decide +kernel
example : elsewhere ⟨1,0,some 1,some 2⟩ (zt!"但") [zt!"如下：",zt!"一、但書",zt!"二、乙"] := by decide +kernel
example : ¬ elsewhere ⟨1,0,some 3,none⟩ (zt!"但") [zt!"但書"] := by decide +kernel

/-- Does the named reference occur with exactly these locators? Used by the kernel witnesses. -/
def cites (title : Text) (c : Citation) (lines : List Text) : Bool :=
  lines.any fun line => anySuffix (fun s =>
    match dropPrefix? title s with
    | some rest => (citations (rest.take 96)).contains c
    | none => false) line

example : citations (zt!"第十二條第一項第一款、第六款及第七款、第二項第三款") =
    [⟨12,0,some 1,some 1⟩, ⟨12,0,some 1,some 6⟩, ⟨12,0,some 1,some 7⟩] := by decide +kernel

example : cites (zt!"所得稅法") ⟨66, 3, none, none⟩ [zt!"依所得稅法第六十六條之三規定"] := by decide +kernel
example : ¬ cites (zt!"所得稅法") ⟨66, 0, none, none⟩ [zt!"所得稅法第六十六條之三"] := by decide +kernel
example : problem ⟨5, 0, some 1, some 2⟩ [zt!"如下：", zt!"一、甲", zt!"二、乙"] = none := by decide +kernel

end TaiwanLaw.Tax
