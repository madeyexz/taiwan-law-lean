/-!
# Structural faults in Taiwan's statutes

`scripts/statutes.py` reads every law and regulation in force in the Laws & Regulations Database
(全國法規資料庫) and finds references that point at nothing: a repealed law, an article that does
not exist or is deleted, or a paragraph (項), item (款) or sub-item (目) that the article does not
have. It also finds lists numbered out of order. `TaiwanLaw/StatuteFaults.lean`, which the script
writes, proves each of these faults with `decide` from the structure of the laws involved.

A reference often allows more than one reading. A bare 第五條 in a regulation may mean its own
article 5 or article 5 of a law named earlier in the sentence. The script lists every reading,
and a fault is proved only when every reading fails.

What Lean checks is the structure as the database prints it. Whether a fault matters, or is an
artefact of how the text was split into paragraphs, is a question for a reader; the website shows
which faults a second reading confirmed.
-/

namespace TaiwanLaw.Statutes

/-- An article number: `(15, 1)` is 第十五條之一, `(15, 0)` is 第十五條. -/
abbrev Key := Nat × Nat

/-- The structure of one law, as far as the proofs need it. -/
structure Law where
  repealed : Bool := false
  /-- Articles `第 n 條` for `lo ≤ n ≤ hi`, as `(lo, hi)`. -/
  runs : List (Nat × Nat) := []
  /-- Articles `第 n 條之 k` with `k > 0`. -/
  inserted : List Key := []
  /-- Articles whose text is 「（刪除）」. -/
  deleted : List Key := []
  /-- For each article a reference reaches: its paragraphs, each the list of its items, each the
  number of its sub-items. `[[0, 3], []]` is two paragraphs; the first has two items, and its
  second item has three sub-items. -/
  shapes : List (Key × List (List Nat)) := []

def Law.has (l : Law) : Key → Bool
  | (n, 0) => l.runs.any fun (lo, hi) => lo ≤ n && n ≤ hi
  | k => l.inserted.contains k

def Law.shape (l : Law) (k : Key) : Option (List (List Nat)) :=
  (l.shapes.find? (·.1 == k)).map (·.2)

/-- What a reference points at. -/
inductive Loc where
  /-- 第 n 條之 k; `range` when it ends a range (第三條至第八條), which may end at a deleted article. -/
  | art (n k : Nat) (range : Bool)
  | para (n k p : Nat)
  | item (n k p i : Nat)
  | sub (n k p i s : Nat)
  /-- 前 back 項 (or 款, 條) written in paragraph (or item, article) number `pos`. -/
  | prev (back pos : Nat)
  /-- The labels of a list of items or sub-items, in order. -/
  | labels (xs : List Nat)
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
  | .labels xs => if xs == List.range' 1 xs.length then none else some .itemNumbering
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
    else if l.deleted.contains (n, k) then whenDeleted
    else match l.shape (n, k) with
      | some ps => live ps
      | none => none

/-- A fault is proved when the reference has at least one reading, every reading fails, and the
first reading (the one the website names) fails in the way the fault says. -/
def proved (kind : Kind) (readings : List (Law × Loc)) : Bool :=
  match readings with
  | [] => false
  | (l, x) :: _ => fault l x == some kind && readings.all fun (l, x) => (fault l x).isSome

end TaiwanLaw.Statutes
