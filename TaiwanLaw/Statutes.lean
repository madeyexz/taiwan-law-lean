import TaiwanLaw.StatuteText

/-!
# Structural faults in Taiwan's statutes

`scripts/statutes.py` reads every law and regulation in force in the Laws & Regulations Database
(全國法規資料庫) and finds references that point at nothing: a repealed law, an article that does
not exist or is deleted, or a paragraph (項), item (款) or sub-item (目) that the article does not
have. It also finds lists numbered out of order. `TaiwanLaw/StatuteFaults.lean`, which the script
writes, has the text of the articles involved as the database prints it. Lean reads the
paragraphs, items and sub-items from that text (`TaiwanLaw/StatuteText.lean`) and proves each
fault with `decide`.

A reference often allows more than one reading. A bare 第五條 in a regulation may mean its own
article 5 or article 5 of a law named earlier in the sentence. The script lists every reading,
and a fault is proved only when every reading fails.

The script finds the candidates among about 254,000 references, and it decides what a citing
sentence points at. Lean does not trust the structure that the script reads: it reads the cited
text itself. `fault_art_none_iff`, `fault_para_iff` and `proved_sound` say what a proved fault means, for every law and
every location. This is a formal model of how articles are divided and cited. It is not a model
of what the laws mean.

What Lean checks is the structure as the database prints it. Whether a fault matters, or is an
artefact of how the text was split into paragraphs, is a question for a reader; the website shows
which faults a second reading confirmed.
-/

namespace TaiwanLaw.Statutes

/-- An article number: `(15, 1)` is 第十五條之一, `(15, 0)` is 第十五條. -/
abbrev Key := Nat × Nat

/-- One law, as far as the proofs need it. The name, the status and the article numbers are
fields of the database. The text is the text of the database, one line each. -/
structure Law where
  name : Text := []
  repealed : Bool := false
  /-- Articles `第 n 條` for `lo ≤ n ≤ hi`, as `(lo, hi)`. -/
  runs : List (Nat × Nat) := []
  /-- Articles `第 n 條之 k` with `k > 0`. -/
  inserted : List Key := []
  /-- The lines of each article that a proof reads. -/
  texts : List (Key × List Text) := []

def Law.has (l : Law) : Key → Bool
  | (n, 0) => l.runs.any fun (lo, hi) => lo ≤ n && n ≤ hi
  | k => l.inserted.contains k

def Law.lines (l : Law) (k : Key) : Option (List Text) := l.texts.lookup k

/-- The article, read from its lines. -/
def Law.article (l : Law) (k : Key) : Option Parsed := (l.lines k).map parse

/-- The article is 「（刪除）」. -/
def Law.deleted (l : Law) (k : Key) : Bool := ((l.lines k).map isDeleted).getD false

/-- The paragraphs, items and sub-items of an article. An article with a table has none: the
lines of a table are not paragraphs. -/
def Law.shape (l : Law) (k : Key) : Option (List (List Nat)) :=
  (l.article k).bind fun p => if p.table then none else some p.shape

/-- What a reference points at. -/
inductive Loc where
  /-- 第 n 條之 k; `range` when it ends a range (第三條至第八條), which may end at a deleted article. -/
  | art (n k : Nat) (range : Bool)
  | para (n k p : Nat)
  | item (n k p i : Nat)
  | sub (n k p i s : Nat)
  /-- 前 back 項 (or 款, 條) written in paragraph (or item, article) number `pos`. -/
  | prev (back pos : Nat)
  /-- The labels of the items of paragraph `p` of 第 n 條之 k, read from its text. -/
  | itemLabels (n k p : Nat)
  /-- The labels of the sub-items of item `i` (by position) of paragraph `p`, read from its text. -/
  | subLabels (n k p i : Nat)
  /-- Chapter headings (level 0 編, 1 章, 2 節; number; 之一) before a heading, and the heading. -/
  | chapter (before : List (Nat × Nat × Bool)) (heading : Nat × Nat × Bool)

inductive Kind where
  | repealedLaw | noArticle | deletedArticle | noParagraph | noItem | noSubitem
  | noPrevious | itemNumbering | chapterNumbering
  deriving DecidableEq, Repr

/-- The last number seen at each level after a run of chapter headings. -/
def chapterState (hs : List (Nat × Nat × Bool)) : Nat × Nat × Nat :=
  hs.foldl (fun (a, b, _) (lvl, k, _) =>
    match lvl with
    | 0 => (k, 0, 0)
    | 1 => (a, k, 0)
    | _ => (a, b, k)) (0, 0, 0)

/-- A heading is in order when it is the next number at its level, or repeats the number with 之一. -/
def chapterOk (st : Nat × Nat × Nat) : Nat × Nat × Bool → Bool
  | (lvl, k, sub) =>
    let last := match lvl with | 0 => st.1 | 1 => st.2.1 | _ => st.2.2
    if sub then k == last else k == last + 1

/-- `1 ≤ i ≤ n`: the `i`th of `n` things exists. -/
def within (i n : Nat) : Bool := 1 ≤ i && i ≤ n

/-- The fault at a location, or `none` when it exists and is in force. The same function as
`check_loc` in `scripts/statutes.py`. -/
def fault (l : Law) : Loc → Option Kind
  | .prev back pos => if pos ≤ back then some .noPrevious else none
  | .itemLabels n k p =>
      match (l.article (n, k)).map (·.itemLabels.getD (p - 1) []) with
      | some xs => if xs == List.range' 1 xs.length then none else some .itemNumbering
      | none => none
  | .subLabels n k p i =>
      match (l.article (n, k)).map (fun a => (a.subLabels.getD (p - 1) []).getD (i - 1) []) with
      | some xs => if xs == List.range' 1 xs.length then none else some .itemNumbering
      | none => none
  | .chapter before h => if chapterOk (chapterState before) h then none else some .chapterNumbering
  | .art n k range => article n k (if range then none else some .deletedArticle) fun _ => none
  | .para n k p => article n k (some .deletedArticle) fun ps =>
      if within p ps.length then none else some .noParagraph
  | .item n k p i => article n k (some .deletedArticle) fun ps =>
      if !within p ps.length then some .noParagraph
      else if within i (ps.getD (p - 1) []).length then none else some .noItem
  | .sub n k p i s => article n k (some .deletedArticle) fun ps =>
      let items := ps.getD (p - 1) []
      if !within p ps.length then some .noParagraph
      else if !within i items.length then some .noItem
      else if within s (items.getD (i - 1) 0) then none else some .noSubitem
where
  /-- The checks every article reference shares; `live` checks the shape of an article in force.
  An article the data gives no shape for has no fault, so a proof cannot rest on missing data. -/
  article (n k : Nat) (whenDeleted : Option Kind) (live : List (List Nat) → Option Kind) : Option Kind :=
    if l.repealed then some .repealedLaw
    else if !l.has (n, k) then some .noArticle
    else if l.deleted (n, k) then whenDeleted
    else match l.shape (n, k) with
      | some ps => live ps
      | none => none

/-- A fault is proved when the reference has at least one reading, every reading fails, and the
first reading (the one the website names) fails in the way the fault says. -/
def proved (kind : Kind) (readings : List (Law × Loc)) : Bool :=
  match readings with
  | [] => false
  | (l, x) :: _ => fault l x == some kind && readings.all fun (l, x) => (fault l x).isSome

/-! ## Faults that depend on words

The three checks below read the text of the citing article. -/

/-- The terms that the lists of definitions in the given articles define, in order. -/
def Law.defs (l : Law) (keys : List Key) : List (Text × Text) :=
  (keys.filterMap l.article).map (·.defs) |>.flatten

/-- The text of each paragraph and item of an article. -/
def Law.nodes (l : Law) (k : Key) : List Text := ((l.article k).map (·.nodes)).getD []

/-- The article names a repealed law as if it were in force: `target` is repealed, `written` is
its name or the part of its name that the article writes, and some paragraph or item of the
article has `written` in a clause with no transitional word. -/
def namesRepealed (target : Law) (written : Text) (nodes : List Text) : Bool :=
  target.repealed && !written.isEmpty && isInfix written target.name && nodes.any (namesInForce written)

/-- The article has the text `bad`, which is not a chain of locators, and `good` is. -/
def hasMissingWord (lines : Option (List Text)) (bad good : Text) : Bool :=
  missingWord bad good && isInfix bad ((lines.getD []).flatten)

/-! ## What a proved fault means

The theorems below hold for every law and every location. They do not depend on the data. -/

/-- A proved fault has at least one reading, no reading points at something that exists, and
the first reading fails in the stated way. -/
theorem proved_sound {kind : Kind} {readings : List (Law × Loc)} (h : proved kind readings = true) :
    (∃ l x rest, readings = (l, x) :: rest ∧ fault l x = some kind) ∧
    ∀ r ∈ readings, fault r.1 r.2 ≠ none := by
  cases readings with
  | nil => simp [proved] at h
  | cons r rest =>
    obtain ⟨l, x⟩ := r
    simp only [proved, Bool.and_eq_true, beq_iff_eq, List.all_eq_true] at h
    refine ⟨⟨l, x, rest, rfl, h.1⟩, fun r hr => ?_⟩
    have := h.2 r hr
    intro hn
    simp [hn] at this

/-- A reference to an article has no fault exactly when the law is in force, the article number
exists, and the article is not deleted (the end of a range may be deleted). -/
theorem fault_art_none_iff (l : Law) (n k : Nat) (range : Bool) :
    fault l (.art n k range) = none ↔
      l.repealed = false ∧ l.has (n, k) = true ∧ (l.deleted (n, k) = true → range = true) := by
  cases hr : l.repealed <;> cases hh : l.has (n, k) <;> cases hd : l.deleted (n, k) <;>
    cases range <;> cases hs : l.shape (n, k) <;> simp [fault, fault.article, hr, hh, hd, hs]

/-- A reference to paragraph `p` of an article in force whose text Lean has: the fault is
"no such paragraph" exactly when the text has fewer than `p` paragraphs (or `p` is 0). -/
theorem fault_para_iff {l : Law} {n k p : Nat} {ps : List (List Nat)} (hr : l.repealed = false)
    (hh : l.has (n, k) = true) (hd : l.deleted (n, k) = false) (hs : l.shape (n, k) = some ps) :
    fault l (.para n k p) = some .noParagraph ↔ p = 0 ∨ ps.length < p := by
  simp only [fault, fault.article, hr, hh, hd, hs, within]
  by_cases h : 1 ≤ p ∧ p ≤ ps.length
  · simp [h.1, h.2]; omega
  · have : ¬ (1 ≤ p ∧ p ≤ ps.length) := h
    simp only [Bool.false_eq_true, ↓reduceIte, Bool.not_true, Bool.and_eq_true,
      decide_eq_true_eq, this, true_iff]
    omega

/-- A reference never has a fault for lack of data: when Lean has no text of the article, and
the law is in force and has the article number, `fault` reports nothing. -/
theorem fault_none_of_no_text {l : Law} {n k p : Nat} (hr : l.repealed = false)
    (hh : l.has (n, k) = true) (ht : l.lines (n, k) = none) : fault l (.para n k p) = none := by
  simp [fault, fault.article, hr, hh, Law.deleted, Law.shape, Law.article, ht]

end TaiwanLaw.Statutes
