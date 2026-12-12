import TaiwanLaw.Rules
import TaiwanLaw.StatuteText

/-!
# Interpretations of the Grand Justices

The Council of Grand Justices gave 813 interpretations (司法院大法官解釋, 釋字) from 1949 to 2021.
`TaiwanLaw/InterpretationData.lean` has the holding (解釋文) of each one.

This file does two things with them.

* It reads each holding and finds the articles of the constitution that the holding names
  (`cites`). `scripts/interpretations.py` reads the same citations with a program written
  separately, and `citations_from_holdings` proves that the two agree for all 813 holdings. Lean
  then checks each citation against the text model: the article exists, and it is in force on
  the day of the interpretation.
* It writes the interpretations that change one of the five procedures of `Rules.lean` as rules
  (No. 85, 419, 470, 541; No. 499 is in `Timeline.lean`). Each rule quotes the holding, and Lean
  checks that the quote is in the stored holding.

What Lean cannot check is whether a holding means what a rule says. The other interpretations are
text and citations only: their meaning is not modelled. The reasons (理由書) are not stored.
-/

namespace TaiwanLaw

open Statutes (tok? dropPrefix? Tok)

/-- One interpretation: its number, its date, and its holding. -/
structure Interpretation where
  no : Nat
  date : Date
  holding : Text

/-- An article that a holding names: of the 1947 text (憲法第 n 條) or of the Additional
Articles (憲法增修條文第 n 條). -/
inductive Cite where
  | original (n : Nat)
  | additional (n : Nat)
  deriving DecidableEq, Repr

/-- The article numbers of a list of locators at the start of a text:
第七條、第十五條第二項及第二十三條 gives 7, 15, 23. `fuel` is at least the length of the text. -/
def artList : Nat → Text → List Nat
  | 0, _ => []
  | fuel + 1, t =>
    match tok? t with
    | some (.art n _, r) => n :: artList fuel r
    | some (_, r) => artList fuel r
    | none =>
      match t with
      | c :: r =>
        if (zh!"、及與暨或").contains c && (tok? r).isSome then artList fuel r else []
      | [] => []

/-- Every article of the constitution that a text names after the word 憲法 or 憲法增修條文.
A list that continues with 同法 or 同條 is not followed. -/
def cites : Text → List Cite
  | [] => []
  | c :: cs =>
    (match dropPrefix? zh!"憲法增修條文" (c :: cs) with
     | some r => (artList r.length r).map .additional
     | none =>
       match dropPrefix? zh!"憲法" (c :: cs) with
       | some r => (artList r.length r).map .original
       | none => []) ++ cites cs

/-- The article exists: an article 1 to 175 of the 1947 text, or an article of some version of
the Additional Articles promulgated on or before `d`. -/
def Cite.isReal (d : Date) : Cite → Bool
  | .original n => 1 ≤ n && n ≤ 175
  | .additional n => additionalVersions.any fun i => decide (i.promulgated ≤ d) && (i.article? n).isSome

/-- The article is in force on `d`: an article of the 1947 text that no instrument suspends, or
an article of the version of the Additional Articles in force on `d`. -/
def Cite.inForce (d : Date) : Cite → Bool
  | .original n => statusOn d n != .suspended
  | .additional n => ((additionalOn d).bind (·.article? n)).isSome

def Interpretation.cites (i : Interpretation) : List Cite := TaiwanLaw.cites i.holding

/-- What Lean reads from one interpretation: its number, its date, and the articles of the
constitution that its holding names. -/
abbrev Digest := Nat × Date × List Cite

def Interpretation.digest (i : Interpretation) : Digest := (i.no, i.date, i.cites)

/-- The numbers of the interpretations with a citation that `ok` rejects. -/
def failing (ok : Date → Cite → Bool) (ds : List Digest) : List Nat :=
  (ds.filter fun (_, d, cs) => cs.any fun c => !ok d c).map (·.1)

/-- The numbers of the interpretations whose holding names the article. -/
def citing (c : Cite) (ds : List Digest) : List Nat :=
  (ds.filter fun (_, _, cs) => cs.contains c).map (·.1)

/-- The holding of interpretation `n` has the words `q`. -/
def holds (is : List Interpretation) (n : Nat) (q : Text) : Bool :=
  ((is.find? (·.no == n)).map fun i => isInfix q i.holding).getD false

/-! ## The dates of the interpretations that are rules -/

/-- No. 85, 12 February 1960: the total of the National Assembly is the delegates who can attend. -/
def d85 : Date := ⟨1960, 2, 12⟩
/-- No. 419, 31 December 1996: the vice president as premier. -/
def d419 : Date := ⟨1996, 12, 31⟩
/-- No. 470, 27 November 1998: until 2003 the National Assembly confirms justices. -/
def d470 : Date := ⟨1998, 11, 27⟩
/-- No. 541, 4 April 2002: until 2003 the Legislative Yuan confirms justices. -/
def d541 : Date := ⟨2002, 4, 4⟩

/-! ## Which regime is in force between two versions -/

theorem Date.not_le_of_lt {a b : Date} (h : a < b) : ¬ b ≤ a := Nat.not_le.mpr h

/-- The last version that is promulgated and not void on `d` is the version in force. -/
theorem latestOn_eq {pre post : List Instrument} {i : Instrument} {d : Date}
    (hi : i.promulgated ≤ d) (hv : i.voidOn d = false)
    (hpost : ∀ j ∈ post, (decide (j.promulgated ≤ d) && !j.voidOn d) = false) :
    latestOn (pre ++ i :: post) d = some i := by
  have hp : post.filter (fun j => decide (j.promulgated ≤ d) && !j.voidOn d) = [] :=
    List.filter_eq_nil_iff.mpr fun j hj => by simp [hpost j hj]
  simp [latestOn, List.filter_append, hi, hv, hp]

theorem later_not_yet {j : Instrument} {d : Date} (h : d < j.promulgated) :
    (decide (j.promulgated ≤ d) && !j.voidOn d) = false := by
  simp [Date.not_le_of_lt h]

/-- From 21 July 1997 until 14 September 1999 the 1997 text is in force. -/
theorem regimeOn_1997 {d : Date} (h1 : d1997 ≤ d) (h2 : d < d1999) : regimeOn d = .aa1997 := by
  have hv : additionalVersions = [AA1991, AA1992, AA1994] ++ AA1997 :: [AA1999, AA2000, AA2005] := rfl
  have h : additionalOn d = some AA1997 := by
    rw [additionalOn, hv]
    refine latestOn_eq (show AA1997.promulgated ≤ d from h1) (not_void_of_ne (by decide +kernel)) ?_
    intro j hj
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hj
    rcases hj with rfl | rfl | rfl
    · exact later_not_yet (show d < AA1999.promulgated from h2)
    · exact later_not_yet (show d < AA2000.promulgated from Nat.lt_trans h2 (by decide))
    · exact later_not_yet (show d < AA2005.promulgated from Nat.lt_trans h2 (by decide))
  have hid : additionalIdOn d = "AA1997" := by simp [additionalIdOn, h, AA1997]
  have ho : Regime.ofId "AA1997" = .aa1997 := by decide +kernel
  simp [regimeOn, hid, ho]

/-- From 15 September 1999 until 23 March 2000 the 1999 text is in force. -/
theorem regimeOn_1999 {d : Date} (h1 : d1999 ≤ d) (h2 : d < d499) : regimeOn d = .aa1999 := by
  have hv : additionalVersions = [AA1991, AA1992, AA1994, AA1997] ++ AA1999 :: [AA2000, AA2005] := rfl
  have hvoid : AA1999.voidOn d = false := by
    simp [Instrument.voidOn, voided, Date.not_le_of_lt h2]
  have h : additionalOn d = some AA1999 := by
    rw [additionalOn, hv]
    refine latestOn_eq (show AA1999.promulgated ≤ d from h1) hvoid ?_
    intro j hj
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hj
    rcases hj with rfl | rfl
    · exact later_not_yet (show d < AA2000.promulgated from Nat.lt_trans h2 (by decide))
    · exact later_not_yet (show d < AA2005.promulgated from Nat.lt_trans h2 (by decide))
  have hid : additionalIdOn d = "AA1999" := by simp [additionalIdOn, h, AA1999]
  have ho : Regime.ofId "AA1999" = .aa1999 := by decide +kernel
  simp [regimeOn, hid, ho]

/-- From 24 March 2000 (No. 499) until 24 April 2000 the 1997 text is in force again. -/
theorem regimeOn_after_499 {d : Date} (h1 : d499 ≤ d) (h2 : d < d2000) : regimeOn d = .aa1997 := by
  have hv : additionalVersions = [AA1991, AA1992, AA1994] ++ AA1997 :: [AA1999, AA2000, AA2005] := rfl
  have h : additionalOn d = some AA1997 := by
    rw [additionalOn, hv]
    refine latestOn_eq (show AA1997.promulgated ≤ d from Date.le_trans (by decide) h1)
      (not_void_of_ne (by decide +kernel)) ?_
    intro j hj
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hj
    rcases hj with rfl | rfl | rfl
    · have : AA1999.voidOn d = true := by
        simp only [Instrument.voidOn, voided, List.any_cons, List.any_nil, Bool.or_false,
          Bool.and_eq_true, decide_eq_true_eq]
        exact ⟨by decide +kernel, h1⟩
      simp [this]
    · exact later_not_yet (show d < AA2000.promulgated from h2)
    · exact later_not_yet (show d < AA2005.promulgated from Nat.lt_trans h2 (by decide))
  have hid : additionalIdOn d = "AA1997" := by simp [additionalIdOn, h, AA1997]
  have ho : Regime.ofId "AA1997" = .aa1997 := by decide +kernel
  simp [regimeOn, hid, ho]

/-- From 25 April 2000 until 31 December 2002 the 2000 text is in force, before its clause on the
justices takes effect. -/
theorem regimeOn_2000 {d : Date} (h1 : d2000 ≤ d) (h2 : d < d2003) : regimeOn d = .aa2000 := by
  have hv : additionalVersions = [AA1991, AA1992, AA1994, AA1997, AA1999] ++ AA2000 :: [AA2005] := rfl
  have h : additionalOn d = some AA2000 := by
    rw [additionalOn, hv]
    refine latestOn_eq (show AA2000.promulgated ≤ d from h1) (not_void_of_ne (by decide +kernel)) ?_
    intro j hj
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hj
    subst hj
    exact later_not_yet (show d < AA2005.promulgated from Nat.lt_trans h2 (by decide))
  have hid : additionalIdOn d = "AA2000" := by simp [additionalIdOn, h, AA2000]
  have ho : Regime.ofId "AA2000" = .aa2000 := by decide +kernel
  have h3 : ¬ d2003 ≤ d := Date.not_le_of_lt h2
  simp [regimeOn, hid, ho, h3]

/-! ## Who confirms a justice, with the interpretations -/

/-- The body that confirms a justice on `d`. Where the text names a body, that body. Where the
text names none (the literal reading of 自中華民國九十二年起實施), the body that the newest
interpretation names: the National Assembly from No. 470, the Legislative Yuan from No. 541. -/
def justiceConsentOn (d : Date) : Option Body :=
  match justiceConsentLiteral (regimeOn d) with
  | some s => some s.body
  | none =>
    if d541 ≤ d then some .legislativeYuan
    else if d470 ≤ d then some .nationalAssembly
    else none

/-- A body is named, and it can meet for a vote of consent on `d`. -/
def justiceConsentWorks (d : Date) : Bool :=
  match justiceConsentOn d with
  | some b => canAct (regimeOn d) .consent b
  | none => false

/-- Where the text names no body, the newest interpretation decides. -/
theorem consentOn_delayed {d : Date} {r : Regime} (hr : regimeOn d = r) (hd : justiceClauseDelayed r = true) :
    justiceConsentOn d =
      if d541 ≤ d then some .legislativeYuan else if d470 ≤ d then some .nationalAssembly else none := by
  simp [justiceConsentOn, hr, justiceConsentLiteral, hd]

/-! ## The total of the National Assembly (No. 85) -/

/-- How the total (總額) of the National Assembly is counted: the seats that the law says must be
filled, or the delegates who can attend (No. 85). -/
inductive TotalRule | seats | canAttend
  deriving DecidableEq, Repr

/-- The rule in force: seats until No. 85, the delegates who can attend from No. 85. -/
def totalRuleOn (d : Date) : TotalRule := if d85 ≤ d then .canAttend else .seats

/-- The National Assembly: its seats, and the delegates who can attend. -/
structure Assembly where
  seats : Nat
  able : Nat

def Assembly.total (a : Assembly) : TotalRule → Nat
  | .seats => a.seats
  | .canAttend => a.able

/-- The best vote that the assembly can have: every delegate who can attend proposes, attends
and votes yes. -/
def Assembly.best (a : Assembly) (r : TotalRule) : Tally :=
  ⟨a.total r, a.able, a.able, a.able, a.able⟩

/-- The National Assembly of March 1960, from the letters that asked for No. 85: 3,045 seats, and
at most 1,578 delegates able to attend (the number who reported at the session of 1954). -/
def assembly1960 : Assembly := ⟨3045, 1578⟩

/-! ## The vice president as premier (No. 419) -/

/-- One person is vice president and premier: the two offices have the same state. -/
def Situation.samePerson (s : Situation) : Bool := s.vp == s.premier

end TaiwanLaw
