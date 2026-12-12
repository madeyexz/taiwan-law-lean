import Lean
import TaiwanLaw.Basic

/-!
# Reading the text of a statute

The Laws & Regulations Database prints an article as lines of text. This file reads those lines
in Lean: Chinese numerals, the paragraphs (項), items (款) and sub-items (目) of an article, the
terms that a list of definitions defines, the clauses of a sentence, and chains of locators such
as 第二十三條第二項.

The functions follow the same rules as `parse_article` and `definitions` in `scripts/statutes.py`.
The two programs are written separately. `TaiwanLaw/StatuteFaults.lean` proves that they give the
same structure for every article that a proof reads, so an error in one of them shows as a
theorem that does not hold.

Every function is structural recursion on a list, so the kernel can evaluate it (`decide`).
-/

namespace TaiwanLaw.Statutes

open TaiwanLaw (Text isInfix)

/-- `zc!"條"` is the code point of the first character of a string literal. -/
syntax:max "zc!" str : term

macro_rules
  | `(zc! $s) => pure (Lean.Syntax.mkNumLit (toString (s.getString.toList.headD ' ').toNat))

/-- `zt!"第一條"` is the `Text` of a string literal, like `zh!`. It builds the list of code
points directly, so Lean reads a long text much faster than with `zh!`. -/
elab "zt!" s:str : term => do
  let cs := s.getString.toList.map fun c => Lean.mkRawNatLit c.toNat
  Lean.Meta.mkListLit (Lean.mkConst ``Nat) cs

example : zt!"第一條之二" = zh!"第一條之二" := by decide

/-! ## Characters and prefixes -/

/-- White space, as Python's `str.strip` and `\s` read it. -/
def isSpace (c : Nat) : Bool :=
  c == 32 || (9 ≤ c && c ≤ 13) || (28 ≤ c && c ≤ 31) || c == 0x85 || c == 0xA0 || c == 0x1680 ||
  (0x2000 ≤ c && c ≤ 0x200A) || c == 0x2028 || c == 0x2029 || c == 0x202F || c == 0x205F || c == 0x3000

/-- A space or an ideographic space. -/
def isBlank (c : Nat) : Bool := c == 32 || c == 0x3000

def lstrip : Text → Text
  | [] => []
  | c :: cs => if isSpace c then lstrip cs else c :: cs

def rstrip (t : Text) : Text := (lstrip t.reverse).reverse

/-- The longest prefix whose characters all satisfy `f`, and the rest. -/
def spanP (f : Nat → Bool) : Text → Text × Text
  | [] => ([], [])
  | c :: cs => if f c then ((c :: (spanP f cs).1), (spanP f cs).2) else ([], c :: cs)

/-- The text after the prefix `p`, if the text starts with `p`. -/
def dropPrefix? : Text → Text → Option Text
  | [], t => some t
  | _ :: _, [] => none
  | a :: p, b :: t => if a == b then dropPrefix? p t else none

/-- Drop one leading `c`, if there is one. -/
def dropOne (c : Nat) : Text → Text
  | [] => []
  | d :: t => if c == d then t else d :: t

/-- `f` holds for the text or for one of its suffixes. -/
def anySuffix (f : Text → Bool) : Text → Bool
  | [] => f []
  | c :: cs => f (c :: cs) || anySuffix f cs

/-! ## Chinese numerals -/

def digits : List (Nat × Nat) := (zh!"〇零一二兩三四五六七八九").zip [0, 0, 1, 2, 2, 3, 4, 5, 6, 7, 8, 9]
def units : List (Nat × Nat) := (zh!"十百千").zip [10, 100, 1000]

/-- A character that a Chinese numeral may have. -/
def isNum (c : Nat) : Bool := (digits.lookup c).isSome || (units.lookup c).isSome

def cnNumAux : Text → Nat → Nat → Nat
  | [], total, cur => total + cur
  | c :: cs, total, cur =>
    match digits.lookup c with
    | some d => cnNumAux cs total d
    | none =>
      match units.lookup c with
      | some u => cnNumAux cs (total + (if cur == 0 then 1 else cur) * u) 0
      | none => 0

/-- The value of a Chinese numeral: 一百七十四 is 174, 二十 is 20, 十五 is 15. -/
def cnNum (s : Text) : Nat := cnNumAux s 0 0

def digitChar (d : Nat) : Nat := (zh!"〇一二三四五六七八九").getD d 0

/-- A number below 10,000 as a statute writes it: 174 is 一百七十四, 105 is 一百零五, 15 is 十五. -/
def zhNum (n : Nat) : Text :=
  let q := n / 1000
  let b := n / 100 % 10
  let s := n / 10 % 10
  let g := n % 10
  if n == 0 then [digitChar 0] else
  (if q == 0 then [] else [digitChar q, zc!"千"]) ++
  (if b == 0 then (if q != 0 && (s != 0 || g != 0) then [zc!"零"] else []) else [digitChar b, zc!"百"]) ++
  (if s == 0 then (if b != 0 && g != 0 then [zc!"零"] else [])
   else if s == 1 && q == 0 && b == 0 then [zc!"十"] else [digitChar s, zc!"十"]) ++
  (if g == 0 then [] else [digitChar g])

/-! ## The lines of an article -/

def tableChars : Text := zh!"┌┬┐├┼┤└┴┘│─━┃"

/-- `一、` or `一　`: the label of an item (款), and its number. -/
def matchItem (s : Text) : Option Nat :=
  let num := (spanP isNum s).1
  if num.isEmpty then none else
  match (spanP isNum s).2 with
  | c :: more =>
    if c == zc!"、" || isBlank c then
      match (spanP isBlank more).2 with
      | d :: _ => if isSpace d then none else some (cnNum num)
      | [] => none
    else none
  | [] => none

/-- `（一）`: the label of a sub-item (目), and its number. -/
def matchSub : Text → Option Nat
  | c :: more =>
    if c == zc!"（" || c == zc!"(" then
      match (spanP isNum more).2 with
      | d :: _ =>
        if !(spanP isNum more).1.isEmpty && (d == zc!"）" || d == zc!")") then some (cnNum (spanP isNum more).1)
        else none
      | [] => none
    else none
  | [] => none

/-- `第一類：`: a class inside a paragraph (所得稅法第十四條). Its numbering is not checked. -/
def matchClass : Text → Bool
  | c :: more =>
    c == zc!"第" && !(spanP isNum more).1.isEmpty &&
    match (spanP isNum more).2 with
    | a :: b :: _ => a == zc!"類" && (b == zc!"：" || b == zc!":")
    | _ => false
  | [] => false

/-- `二、三級防制區`: two levels named together. The line starts a paragraph, not item 二. -/
def matchLevels (s : Text) : Bool :=
  let a := (spanP isNum s).1
  !a.isEmpty &&
  match (spanP isNum s).2 with
  | c :: more =>
    c == zc!"、" && !(spanP isNum more).1.isEmpty &&
    (match (spanP isNum more).2 with
     | d :: _ => d == zc!"級"
     | [] => false) &&
    cnNum (spanP isNum more).1 == cnNum a + 1
  | [] => false

def isDigit (c : Nat) : Bool := (48 ≤ c && c ≤ 57) || (0xFF10 ≤ c && c ≤ 0xFF19)

/-- `1.` or `(1)`: a level below the sub-item. The line belongs to the node before it. -/
def matchDeep : Text → Bool
  | c :: more =>
    if isDigit c then
      match (spanP isDigit more).2 with
      | d :: _ => (zh!".．、)）").contains d
      | [] => false
    else if c == zc!"（" || c == zc!"(" then
      !(spanP isDigit more).1.isEmpty &&
      match (spanP isDigit more).2 with
      | d :: _ => d == zc!"）" || d == zc!")"
      | [] => false
    else false
  | [] => false

/-- `三　十、` is `三十、`: the database sometimes puts a space inside a label. -/
def joinLabel (s : Text) : Text :=
  let num := (spanP isNum s).1
  let rest := (spanP isNum s).2
  let gap := (spanP isBlank rest).1
  let after := (spanP isBlank rest).2
  let small := fun c => isNum c && c != zc!"千" && c != zc!"兩"
  if !num.isEmpty && !gap.isEmpty && !(spanP small after).1.isEmpty &&
      (match (spanP small after).2 with | d :: _ => d == zc!"、" | [] => false)
  then num ++ after else s

/-- An item: its label, its text (the newest piece first), and the labels of its sub-items
(the newest first). -/
structure Item where
  label : Nat
  text : List Text
  subs : List Nat

/-- A paragraph: its text (the newest piece first) and its items (the newest first). -/
structure Para where
  text : List Text
  items : List Item

/-- An article that is partly read: its paragraphs (the newest first), and whether it has a table. -/
structure Parsed where
  paras : List Para := []
  table : Bool := false

/-- Read one more line of an article. -/
def step (st : Parsed) (raw : Text) : Parsed :=
  let line := rstrip raw
  let s0 := lstrip line
  if s0.isEmpty then st
  else if line.any tableChars.contains then { st with table := true }
  else
    let table := st.table || matchClass s0
    let indented := match line with
      | c :: _ => c == 32 || c == 0x3000 || c == 9
      | [] => false
    let s := joinLabel s0
    let item := matchItem s
    let sub := matchSub s
    match st.paras with
    | [] => { paras := [⟨[s], []⟩], table }
    | p :: rest =>
      if (indented && item.isNone && sub.isNone) || matchDeep s || matchClass s || (sub.isSome && p.items.isEmpty) then
        -- The line continues the item or the paragraph before it.
        match p.items with
        | it :: its => { paras := { p with items := { it with text := s :: it.text } :: its } :: rest, table }
        | [] => { paras := { p with text := s :: p.text } :: rest, table }
      else if matchLevels s && p.items.isEmpty then { paras := ⟨[s], []⟩ :: p :: rest, table }
      else
        match item with
        | some label =>
          -- 十五、 after lines with no number inside item 十四: the lines belong to item 十四.
          let stray := ((p :: rest).span (·.items.isEmpty)).1
          let kept := ((p :: rest).span (·.items.isEmpty)).2
          let merged : Option (List Para) :=
            if p.items.isEmpty && 1 < label then
              match kept with
              | q :: more =>
                match q.items with
                | it :: its =>
                  if it.label + 1 == label then
                    some ({ q with items := { it with text := (stray.map (·.text)).flatten ++ it.text } :: its } :: more)
                  else none
                | [] => none
              | [] => none
            else none
          match merged.getD (p :: rest) with
          | q :: more => { paras := { q with items := ⟨label, [s], []⟩ :: q.items } :: more, table }
          | [] => { paras := [], table }
        | none =>
          match sub, p.items with
          | some k, it :: its =>
            { paras := { p with items := { it with text := s :: it.text, subs := k :: it.subs } :: its } :: rest, table }
          | _, _ => { paras := ⟨[s], []⟩ :: p :: rest, table }

/-- Read an article from its lines. -/
def parse (lines : List Text) : Parsed := lines.foldl step {}

/-- Paragraphs, each the list of its items, each the number of its sub-items.
`[[0, 3], []]` is two paragraphs; the first has two items, and its second item has three sub-items. -/
def Parsed.shape (p : Parsed) : List (List Nat) :=
  p.paras.reverse.map fun q => q.items.reverse.map (·.subs.length)

/-- The labels of the items of each paragraph, in the order of the text. -/
def Parsed.itemLabels (p : Parsed) : List (List Nat) :=
  p.paras.reverse.map fun q => q.items.reverse.map (·.label)

/-- The labels of the sub-items of each item of each paragraph, in the order of the text. -/
def Parsed.subLabels (p : Parsed) : List (List (List Nat)) :=
  p.paras.reverse.map fun q => q.items.reverse.map (·.subs.reverse)

/-- Pieces of text, the newest first, as one text. -/
def flat (pieces : List Text) : Text := pieces.reverse.flatten

/-- The text of each paragraph and of each item: the units that a sentence can be in. -/
def Parsed.nodes (p : Parsed) : List Text :=
  (p.paras.reverse.map fun q => flat q.text :: q.items.reverse.map (flat ·.text)).flatten

/-- The article is 「（刪除）」. -/
def isDeleted (lines : List Text) : Bool :=
  let t := lines.flatten.filter (!isSpace ·)
  [zh!"（刪除）", zh!"(刪除)", zh!"刪除", zh!"（刪除)", zh!"(刪除）"].contains t

/-! ## Definitions -/

def scopeWords : List Text :=
  [zh!"本法", zh!"本條例", zh!"本通則", zh!"本細則", zh!"本辦法", zh!"本規則", zh!"本準則", zh!"本標準", zh!"本要點"]

/-- After at most `n` characters with no 。 or ：, the text says 定義如下, 意義如下 or 釋義如下. -/
def definesBelow : Nat → Text → Bool
  | n, t =>
    [zh!"定義如下", zh!"意義如下", zh!"釋義如下"].any (fun w => (dropPrefix? w t).isSome) ||
    match n, t with
    | n + 1, c :: cs => c != zc!"。" && c != zc!"：" && definesBelow n cs
    | _, _ => false

/-- The paragraph starts a list of definitions for the whole law: 本法用詞，定義如下. -/
def opensDefinitions (t : Text) : Bool :=
  anySuffix (fun u => scopeWords.any fun w =>
    match dropPrefix? w u with
    | none => false
    | some r => [zh!"用詞", zh!"所用名詞", zh!"所稱用詞"].any fun x =>
      match dropPrefix? x r with
      | none => false
      | some r2 => definesBelow 8 r2) t

/-- `一、勞工：指受雇主僱用從事工作獲致工資者。` gives the term 勞工 and the words that define it. -/
def defItem (s : Text) : Option (Text × Text) :=
  if (spanP isNum s).1.isEmpty then none else
  match (spanP isNum s).2 with
  | c :: r =>
    if c != zc!"、" then none else
    let r1 := dropOne zc!"「" r
    let stop := fun c => (zh!"：:，。「」").contains c
    let term := (spanP (!stop ·) r1).1
    if term.isEmpty || 24 < term.length then none else
    match dropOne zc!"」" (spanP (!stop ·) r1).2 with
    | d :: r4 =>
      if d != zc!"：" && d != zc!":" then none else
      let r5 := dropOne zc!"係" r4
      let r6 := match r5 with
        | e :: r => if e == zc!"指" || e == zc!"謂" then r else e :: r
        | [] => []
      let body := if !r6.isEmpty then r6 else if !r5.isEmpty then r5 else r4
      if body.isEmpty then none else some (term, body)
    | [] => none
  | [] => none

/-- The terms that the lists of definitions of an article define, with their words, in order. -/
def Parsed.defs (p : Parsed) : List (Text × Text) :=
  (p.paras.reverse.map fun q =>
    if opensDefinitions (flat q.text) then q.items.reverse.filterMap (defItem <| flat ·.text) else []).flatten

/-- Two different terms, neither a part of the other, and each definition uses the other term.
A term with two definitions has the first one. -/
def circular (defs : List (Text × Text)) (a b : Text) : Bool :=
  a != b && !isInfix a b && !isInfix b a &&
  match defs.lookup a, defs.lookup b with
  | some da, some db => isInfix b da && isInfix a db
  | _, _ => false

/-- Terms that define each other cannot be put in an order in which each term is defined only by
terms before it. This holds for every list of definitions. -/
theorem circular_no_order {defs : List (Text × Text)} {a b : Text} (h : circular defs a b = true) :
    ¬ ∃ rank : Text → Nat, ∀ t u d, t ≠ u → defs.lookup t = some d → (defs.lookup u).isSome →
      isInfix u d = true → rank u < rank t := by
  intro ⟨rank, hr⟩
  unfold circular at h
  cases ha : defs.lookup a with
  | none => simp [ha] at h
  | some da =>
    cases hb : defs.lookup b with
    | none => simp [ha, hb] at h
    | some db =>
      simp only [ha, hb, Bool.and_eq_true, bne_iff_ne, ne_eq] at h
      have hab : a ≠ b := h.1.1.1
      have h1 := hr a b da hab ha (by simp [hb]) h.2.1
      have h2 := hr b a db (Ne.symm hab) hb (by simp [ha]) h.2.2
      omega

/-! ## Clauses and transitional words -/

/-- Split a text at every 。 and ；. -/
def clauses : Text → List Text
  | [] => [[]]
  | c :: cs =>
    if c == zc!"。" || c == zc!"；" then [] :: clauses cs
    else match clauses cs with
      | x :: xs => (c :: x) :: xs
      | [] => [[c]]

def transitionalWords : List Text :=
  [zh!"不再適用", zh!"停止適用", zh!"修正前", zh!"修正施行前", zh!"施行前", zh!"廢止前", zh!"刪除前", zh!"原規定",
   zh!"改制前", zh!"繼續適用", zh!"仍適用", zh!"仍依", zh!"廢止", zh!"日修正", zh!"日增訂", zh!"修正之", zh!"增訂之",
   zh!"刪除", zh!"現行條文", zh!"行為時", zh!"施行期間"]

/-- 施行 or 生效 after at most `n` characters with no ，。；. -/
def takesEffect : Nat → Text → Bool
  | n, t =>
    (dropPrefix? zh!"施行" t).isSome || (dropPrefix? zh!"生效" t).isSome ||
    match n, t with
    | n + 1, c :: cs => c != zc!"，" && c != zc!"。" && c != zc!"；" && takesEffect n cs
    | _, _ => false

/-- The clause is about an earlier text of a law or about a date of effect: 修正前, 仍適用,
自…施行. A reference in such a clause may point at a text that is no longer in force. -/
def transitional (c : Text) : Bool :=
  transitionalWords.any (isInfix · c) ||
  anySuffix (fun u => match u with
    | x :: r => x == zc!"自" && takesEffect 20 r
    | [] => false) c

/-- Some clause of the text has the name, and no transitional word. -/
def namesInForce (name t : Text) : Bool :=
  (clauses t).any fun c => isInfix name c && !transitional c

/-! ## Chains of locators -/

/-- One locator: 第 n 條之 k, 第 n 項, 第 n 款 or 第 n 目. -/
inductive Tok where
  | art (n k : Nat)
  | para (n : Nat)
  | item (n : Nat)
  | sub (n : Nat)
  deriving DecidableEq, Repr

/-- Read one locator from the start of a text. -/
def tok? : Text → Option (Tok × Text)
  | c :: more =>
    if c != zc!"第" || (spanP isNum more).1.isEmpty then none else
    let n := cnNum (spanP isNum more).1
    match (spanP isNum more).2 with
    | u :: r =>
      if u == zc!"條" then
        match r with
        | z :: r2 =>
          if z == zc!"之" && !(spanP isNum r2).1.isEmpty then some (.art n (cnNum (spanP isNum r2).1), (spanP isNum r2).2)
          else some (.art n 0, r)
        | [] => some (.art n 0, [])
      else if u == zc!"項" then some (.para n, r)
      else if u == zc!"款" then some (.item n, r)
      else if u == zc!"目" then some (.sub n, r)
      else none
    | [] => none
  | [] => none

/-- Read a text that is locators only, such as 第二十三條第二項. `fuel` is at least its length. -/
def chain? : Nat → Text → Option (List Tok)
  | _, [] => some []
  | 0, _ :: _ => none
  | fuel + 1, t =>
    match tok? t with
    | some (x, r) => (chain? fuel r).map (x :: ·)
    | none => none

/-- The text is a chain of one or more locators. -/
def wellFormed (t : Text) : Bool :=
  match chain? t.length t with
  | some (_ :: _) => true
  | _ => false

/-- `b` is `a` with one character put in or one character changed. -/
def oneCharFrom : Text → Text → Bool
  | [], [_] => true
  | [], _ => false
  | _ :: _, [] => false
  | x :: xs, y :: ys => if x == y then oneCharFrom xs ys else xs == ys || (x :: xs) == ys

/-- The text `bad` is not a chain of locators, `good` is, and `good` is `bad` with one character
put in or changed (第二十三第二項 and 第二十三條第二項, or 笫三條 and 第三條). -/
def missingWord (bad good : Text) : Bool :=
  !wellFormed bad && wellFormed good && oneCharFrom bad good

end TaiwanLaw.Statutes
