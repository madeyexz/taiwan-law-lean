/-!
# Basic types

The Constitution of the Republic of China (Taiwan) is a base text from 1947 plus two kinds of
later instruments that leave the base text unchanged and change how it applies:

* the Temporary Provisions (動員戡亂時期臨時條款), in force 1948-1991, and
* the Additional Articles (中華民國憲法增修條文), seven versions from 1991 to 2005.

Each version of an instrument replaces the version before it in full.
-/

namespace TaiwanLaw

/-- Text as Unicode code points. The kernel decodes a `String` from UTF-8 bytes, which is slow
for Chinese text (3 bytes a character), so proofs by `decide` compare code points instead. -/
abbrev Text := List Nat

/-- `zh!"總統"` is the `Text` of a string literal, converted when Lean elaborates the file. -/
syntax:max "zh!" str : term

macro_rules
  | `(zh! $s) => do
    let cs := s.getString.toList.toArray.map fun c => Lean.Syntax.mkNumLit (toString c.toNat)
    `(([$cs,*] : List Nat))

def Text.toString (t : Text) : String := String.ofList (t.map Char.ofNat)

/-- A calendar date. -/
structure Date where
  y : Nat
  m : Nat
  d : Nat
  deriving DecidableEq, Repr

/-- `yyyymmdd`, used to order dates. -/
def Date.key (x : Date) : Nat := x.y * 10000 + x.m * 100 + x.d

instance : LE Date := ⟨fun a b => a.key ≤ b.key⟩
instance : LT Date := ⟨fun a b => a.key < b.key⟩
instance (a b : Date) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.key ≤ b.key))
instance (a b : Date) : Decidable (a < b) := inferInstanceAs (Decidable (a.key < b.key))

theorem Date.le_def {a b : Date} : a ≤ b ↔ a.key ≤ b.key := Iff.rfl
theorem Date.lt_def {a b : Date} : a < b ↔ a.key < b.key := Iff.rfl
theorem Date.le_trans {a b c : Date} (h1 : a ≤ b) (h2 : b ≤ c) : a ≤ c := Nat.le_trans h1 h2
theorem Date.not_lt_of_le {a b : Date} (h : b ≤ a) : ¬ a < b := Nat.not_lt.mpr h

/-- How a later instrument changes an article of the 1947 text.

* `suspend`: the article stops applying (…之規定，停止適用).
* `override`: the instrument applies notwithstanding the article, or replaces part of it
  (不受憲法第X條之限制, 不適用憲法第X條之規定, or a suspension of one paragraph or item). -/
inductive RefKind where
  | suspend
  | override
  deriving DecidableEq, Repr

/-- A reference from an instrument to an article of the 1947 text. -/
structure Ref where
  article : Nat
  kind : RefKind
  deriving DecidableEq, Repr

/-- An article: its number, heading (only some versions have one), paragraphs, and the
articles of the 1947 text that it suspends or overrides. -/
structure Article where
  no : Nat
  title : String := ""
  paras : List Text
  refs : List Ref := []
  deriving Repr

inductive Kind where
  | temporary
  | additional
  deriving DecidableEq, Repr

/-- One promulgated version of the Temporary Provisions or of the Additional Articles. -/
structure Instrument where
  id : String
  kind : Kind
  passed : Date
  promulgated : Date
  articles : List Article
  deriving Repr

/-- `p` occurs in `s` as a contiguous run of characters. -/
def isInfix (p : Text) : Text → Bool
  | [] => p.isEmpty
  | c :: cs => p.isPrefixOf (c :: cs) || isInfix p cs

/-- Some paragraph of the article contains `s`. -/
def Article.says (a : Article) (s : Text) : Bool :=
  a.paras.any (isInfix s)

def Instrument.article? (i : Instrument) (n : Nat) : Option Article :=
  i.articles.find? (·.no == n)

end TaiwanLaw
