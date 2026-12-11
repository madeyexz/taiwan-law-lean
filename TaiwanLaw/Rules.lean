import TaiwanLaw.Timeline

/-!
# Rules of five procedures

The text model (`Data`, `Timeline`) says which words are in force on a date. This file adds what
some of those words mean, as rules Lean can reason about:

* amending the constitution (修憲),
* who exercises the president's powers when offices are vacant or their holders cannot act (繼任、代行),
* impeachment of the president (彈劾),
* recall of the president (罷免),
* confirmation of the president's nominees (同意權).

The rules are written by hand, one set for each version of the constitution in force (a
`Regime`). Each rule cites the text it comes from (`Source`), and `Statements/Procedures.lean`
checks two things against the stored text: every quote is in the text in force in that regime,
and every paragraph of the Additional Articles about these procedures is cited by some rule.
So a rule cannot rest on text that is not in force, and the rules cannot skip a relevant paragraph.
What Lean cannot check is whether a quote means what the rule says; that stays a human reading.
-/

namespace TaiwanLaw

/-! ## Every date maps to one regime -/

theorem latestOn_none {vs : List Instrument} {d s : Date}
    (hvs : ∀ i ∈ vs, s ≤ i.promulgated) (hd : d < s) : latestOn vs d = none := by
  unfold latestOn
  rw [List.getLast?_eq_none_iff, List.filter_eq_nil_iff]
  intro i hi h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact Date.not_lt_of_le (Date.le_trans (hvs i hi) h.1) hd

theorem not_void_of_ne {i : Instrument} {d : Date} (h : ("AA1999" == i.id) = false) :
    i.voidOn d = false := by
  simp [Instrument.voidOn, voided, h]

/-- A version promulgated on or before `d` and never voided makes `latestOn` return something. -/
theorem latestOn_some {vs : List Instrument} {i : Instrument} {d : Date} (hi : i ∈ vs)
    (hp : i.promulgated ≤ d) (hn : ("AA1999" == i.id) = false) : latestOn vs d ≠ none := by
  unfold latestOn
  rw [ne_eq, List.getLast?_eq_none_iff]
  apply List.ne_nil_of_mem (a := i)
  refine List.mem_filter.mpr ⟨hi, ?_⟩
  simp [hp, not_void_of_ne hn]

/-- No date has both the Temporary Provisions and the Additional Articles in force. -/
theorem no_overlap (d : Date) : temporaryOn d = none ∨ additionalOn d = none := by
  by_cases hd : d < temporaryAbolished
  · right
    exact latestOn_none (s := d1991) (by decide +kernel) hd
  · left
    simp [temporaryOn, hd]

/-- From 1 May 1991 the Additional Articles are in force on every day. -/
theorem additional_from_1991 {d : Date} (h : d1991 ≤ d) : additionalOn d ≠ none :=
  latestOn_some (i := AA1991) List.mem_cons_self h (by decide +kernel)

/-- From 10 May 1948 until 30 April 1991 the Temporary Provisions are in force on every day. -/
theorem temporary_1948_1991 {d : Date} (h1 : d1948 ≤ d) (h2 : d < d1991) : temporaryOn d ≠ none := by
  simp only [temporaryOn, temporaryAbolished, h2, ite_true]
  exact latestOn_some (i := TP1948) List.mem_cons_self h1 (by decide +kernel)

/-- From 10 June 2005 the 2005 version is in force on every day: no later version exists. -/
theorem additional_from_2005 {d : Date} (h : d2005 ≤ d) : additionalOn d = some AA2005 := by
  have hv : additionalVersions = [AA1991, AA1992, AA1994, AA1997, AA1999, AA2000] ++ [AA2005] := rfl
  have hp : AA2005.promulgated ≤ d := h
  have hn : AA2005.voidOn d = false := not_void_of_ne (by decide +kernel)
  simp [additionalOn, latestOn, hv, hp, hn]

theorem temporary_from_1991 {d : Date} (h : d1991 ≤ d) : temporaryOn d = none := by
  simp [temporaryOn, temporaryAbolished, Date.not_lt_of_le h]

/-- From 10 June 2005, every article has the status it has on 10 June 2005. -/
theorem statusOn_from_2005 {d : Date} (h : d2005 ≤ d) (n : Nat) : statusOn d n = statusOn d2005 n := by
  have h1991 : d1991 ≤ d := Date.le_trans (by decide) h
  have hb : instrumentsOn d = instrumentsOn d2005 := by
    simp only [instrumentsOn, temporary_from_1991 h1991, additional_from_2005 h,
      temporary_from_1991 (show d1991 ≤ d2005 by decide), additional_from_2005 (show d2005 ≤ d2005 by decide)]
  have h1 : ¬ d < d1947effective := Date.not_lt_of_le (Date.le_trans (by decide) h)
  have h2 : ¬ d2005 < d1947effective := by decide
  unfold statusOn refsOn
  rw [hb]
  simp only [h1, h2, ite_false]

/-! ## Regimes -/

/-- The day the delayed provisions of the 1992 Additional Articles take effect (Article 16). -/
def d1993 : Date := ⟨1993, 2, 1⟩

/-- 2003, from which the 1997 and 2000 texts on the justices apply (自中華民國九十二年起實施). -/
def d2003 : Date := ⟨2003, 1, 1⟩

/-- A version of the constitution in force: the 1947 text alone, with one version of the
Temporary Provisions, or with one version of the Additional Articles. Two versions are split
where their own text delays provisions: `aa1993` is the 1992 text after its Article 16 brings the
new consent and impeachment rules into effect, and `aa2003` is the 2000 text from 2003. -/
inductive Regime
  | c1947 | tp1948 | tp1960 | tp1966a | tp1966b | tp1972
  | aa1991 | aa1992 | aa1993 | aa1994 | aa1997 | aa1999 | aa2000 | aa2003 | aa2005
  deriving DecidableEq, Repr

namespace Regime

def all : List Regime :=
  [c1947, tp1948, tp1960, tp1966a, tp1966b, tp1972, aa1991, aa1992, aa1993, aa1994, aa1997, aa1999,
    aa2000, aa2003, aa2005]

theorem mem_all (r : Regime) : r ∈ all := by cases r <;> decide

/-- The instrument in force on top of the 1947 text, `""` for none. -/
def id : Regime → String
  | c1947 => "" | tp1948 => "TP1948" | tp1960 => "TP1960" | tp1966a => "TP1966a"
  | tp1966b => "TP1966b" | tp1972 => "TP1972" | aa1991 => "AA1991" | aa1992 => "AA1992"
  | aa1993 => "AA1992" | aa1994 => "AA1994" | aa1997 => "AA1997" | aa1999 => "AA1999"
  | aa2000 => "AA2000" | aa2003 => "AA2000" | aa2005 => "AA2005"

def ofId (s : String) : Regime := (all.find? (·.id == s)).getD c1947

/-- A day on which this regime is in force. -/
def start : Regime → Date
  | c1947 => d1947effective | tp1948 => d1948 | tp1960 => d1960 | tp1966a => d1966a
  | tp1966b => d1966b | tp1972 => d1972 | aa1991 => d1991 | aa1992 => d1992 | aa1994 => d1994
  | aa1993 => d1993 | aa1997 => d1997 | aa1999 => d1999 | aa2000 => d2000 | aa2003 => d2003
  | aa2005 => d2005

end Regime

/-- The regime in force on a date. Before 25 December 1947 this is `c1947` too; statements
about procedures say "from 25 December 1947" where it matters. -/
def regimeOn (d : Date) : Regime :=
  let r := Regime.ofId (if additionalIdOn d = "" then temporaryIdOn d else additionalIdOn d)
  if r = .aa1992 ∧ d1993 ≤ d then .aa1993
  else if r = .aa2000 ∧ d2003 ≤ d then .aa2003
  else r

/-- Statements proved for every regime hold on every date. -/
theorem every_day {P : Regime → Prop} (h : ∀ r ∈ Regime.all, P r) (d : Date) : P (regimeOn d) :=
  h _ (Regime.mem_all _)

/-- Proves `∀ d : Date, P (regimeOn d)` by checking `P` for each of the regimes, which are finitely many. -/
macro "for_every_regime" : tactic => `(tactic| (
  intro d
  have hr := Regime.mem_all (regimeOn d)
  generalize regimeOn d = r at hr ⊢
  revert r
  decide +kernel))

theorem regimeOn_from_2005 {d : Date} (h : d2005 ≤ d) : regimeOn d = .aa2005 := by
  have : additionalIdOn d = "AA2005" := by simp [additionalIdOn, additional_from_2005 h, AA2005]
  have h2 : Regime.ofId "AA2005" = .aa2005 := by decide +kernel
  simp [regimeOn, this, h2]

/-! ## Bodies, votes, and sources -/

inductive Body
  | nationalAssembly | legislativeYuan | controlYuan | constitutionalCourt | electorate
  deriving DecidableEq, Repr

inductive Presence
  /-- Exists and can meet. -/
  | standing
  /-- Elected only when a listed proceeding starts (the National Assembly of 2000). -/
  | adHoc
  | absent
  deriving DecidableEq, Repr

inductive Proc
  | amendment | impeachment | recall | consent | vpVacancy | byElection
  deriving DecidableEq, Repr

def Proc.all : List Proc := [.amendment, .impeachment, .recall, .consent, .vpVacancy, .byElection]

/-- A share: `atLeast 2 3` is two thirds or more (三分之二以上, also 三分之二之同意),
`moreThan 1 2` is more than half (過半數). -/
inductive Quota
  | atLeast (num den : Nat)
  | moreThan (num den : Nat)
  deriving DecidableEq, Repr

def Quota.ok : Quota → (part whole : Nat) → Bool
  | .atLeast a b, k, n => a * n ≤ b * k
  | .moreThan a b, k, n => a * n < b * k

/-- Everyone voting yes meets the quota. -/
def Quota.proper : Quota → Bool
  | .atLeast a b => a ≤ b
  | .moreThan a b => a < b

/-- The counts of one vote: members of the body (or electors), proposers, members present
(or ballots cast), valid votes, and yes votes. -/
structure Tally where
  total : Nat
  proposers : Nat
  present : Nat
  valid : Nat
  yes : Nat
  deriving DecidableEq, Repr

def Tally.sane (t : Tally) : Bool :=
  t.proposers ≤ t.total && t.yes ≤ t.valid && t.valid ≤ t.present && t.present ≤ t.total

def Tally.unanimous (n : Nat) : Tally := ⟨n, n, n, n, n⟩

/-- Text a rule rests on: a quote from an article of the 1947 text, or from an article of the
Temporary Provisions or Additional Articles in force. -/
inductive Source
  | original (article : Nat) (quote : Text)
  | layer (article : Nat) (quote : Text)

/-- The quote is in the text in force in the regime, and a cited 1947 article is not suspended. -/
def Source.holds (r : Regime) : Source → Bool
  | .original n q => originalSays n q && statusOn r.start n != .suspended
  | .layer n q => additionalSays r.start n q || temporarySays r.start n q

/-- One vote by one body. A missing quota is not set by the constitution. `byLaw` marks a
vote whose threshold the constitution leaves to statute. -/
structure Step where
  body : Body
  propose : Option Quota := none
  attend : Option Quota := none
  yesOfTotal : Option Quota := none
  yesOfPresent : Option Quota := none
  yesOfValid : Option Quota := none
  byLaw : Bool := false
  srcs : List Source

def checkQuota : Option Quota → Nat → Nat → Bool
  | none, _, _ => true
  | some q, k, n => q.ok k n

/-- The tally meets every condition the constitution sets for this vote. -/
def Step.passes (s : Step) (t : Tally) : Bool :=
  checkQuota s.propose t.proposers t.total && checkQuota s.attend t.present t.total &&
  checkQuota s.yesOfTotal t.yes t.total && checkQuota s.yesOfPresent t.yes t.present &&
  checkQuota s.yesOfValid t.yes t.valid

def Step.quotas (s : Step) : List Quota :=
  s.propose.toList ++ s.attend.toList ++ s.yesOfTotal.toList ++ s.yesOfPresent.toList ++ s.yesOfValid.toList

theorem Quota.ok_self {q : Quota} (h : q.proper = true) {n : Nat} (hn : 0 < n) : q.ok n n = true := by
  cases q with
  | atLeast a b => simp only [Quota.proper, Quota.ok, decide_eq_true_eq] at *; exact Nat.mul_le_mul_right n h
  | moreThan a b => simp only [Quota.proper, Quota.ok, decide_eq_true_eq] at *; exact Nat.mul_lt_mul_of_pos_right h hn

theorem checkQuota_self {o : Option Quota} (h : o.toList.all (·.proper) = true) {n : Nat} (hn : 0 < n) :
    checkQuota o n n = true := by
  cases o with
  | none => rfl
  | some q => simpa [checkQuota] using Quota.ok_self (by simpa using h) hn

/-- A vote in which every member proposes, attends, and votes yes passes, if each quota is proper. -/
theorem Step.passes_unanimous (s : Step) (h : s.quotas.all (·.proper) = true) {n : Nat} (hn : 0 < n) :
    s.passes (Tally.unanimous n) = true := by
  simp only [Step.quotas, List.all_append] at h
  simp only [Bool.and_eq_true] at h
  simp only [Step.passes, Tally.unanimous, Bool.and_eq_true]
  exact ⟨⟨⟨⟨checkQuota_self h.1.1.1.1 hn, checkQuota_self h.1.1.1.2 hn⟩, checkQuota_self h.1.1.2 hn⟩,
    checkQuota_self h.1.2 hn⟩, checkQuota_self h.2 hn⟩

/-- A route is a sequence of votes that must all pass. -/
abbrev Route := List Step

/-! ## Which bodies exist -/

def Body.presence : Regime → Body → Presence
  | .aa2000, .nationalAssembly | .aa2003, .nationalAssembly => .adHoc
  | .aa2005, .nationalAssembly => .absent
  | .c1947, .constitutionalCourt | .tp1948, .constitutionalCourt | .tp1960, .constitutionalCourt
  | .tp1966a, .constitutionalCourt | .tp1966b, .constitutionalCourt | .tp1972, .constitutionalCourt
  | .aa1991, .constitutionalCourt => .absent
  | _, _ => .standing

/-- The proceedings for which an ad hoc National Assembly is elected. -/
def naTriggers : Regime → List Proc
  | .aa2000 | .aa2003 => [.amendment, .impeachment]
  | _ => []

def triggerSources : Regime → List Source
  | .aa2000 | .aa2003 => [.layer 1 zh!"於立法院提出憲法修正案、領土變更案，經公告半年，或提出總統、副總統彈劾案時，應於三個月內採比例代表制選出之"]
  | _ => []

/-- A body can act in a proceeding when it is standing, or when it is ad hoc and this
proceeding is one that convenes it. -/
def canAct (r : Regime) (p : Proc) (b : Body) : Bool :=
  match b.presence r with
  | .standing => true
  | .adHoc => naTriggers r |>.contains p
  | .absent => false

/-! ## Amendment (修憲) -/

/-- Article 174(1): the National Assembly amends the constitution itself. -/
def naAmend (extra : List Source := []) : Step :=
  { body := .nationalAssembly, propose := some (.atLeast 1 5), attend := some (.atLeast 2 3),
    yesOfPresent := some (.atLeast 3 4),
    srcs := .original 174 zh!"由國民大會代表總額五分之一之提議，三分之二之出席，及出席代表四分之三之決議，得修改之" :: extra }

/-- Article 174(2): the Legislative Yuan drafts an amendment. -/
def lyDraft : Step :=
  { body := .legislativeYuan, propose := some (.atLeast 1 4), attend := some (.atLeast 3 4),
    yesOfPresent := some (.atLeast 3 4),
    srcs := [.original 174 zh!"由立法院立法委員四分之一之提議，四分之三之出席，及出席委員四分之三之決議，擬定憲法修正案"] }

/-- Article 174(2): the National Assembly ratifies (複決). The constitution sets no threshold. -/
def naRatify (extra : List Source := []) : Step :=
  { body := .nationalAssembly, byLaw := true, srcs := .original 174 zh!"提請國民大會複決" :: extra }

/-- 2005, Additional Article 12: the Legislative Yuan proposes an amendment. -/
def lyPropose2005 : Step :=
  { body := .legislativeYuan, propose := some (.atLeast 1 4), attend := some (.atLeast 3 4),
    yesOfPresent := some (.atLeast 3 4),
    srcs := [.layer 12 zh!"須經立法院立法委員四分之一之提議，四分之三之出席，及出席委員四分之三之決議，提出憲法修正案"] }

/-- 2005, Additional Articles 1 and 12: a referendum; yes votes must exceed half of all electors. -/
def referendum2005 : Step :=
  { body := .electorate, yesOfTotal := some (.moreThan 1 2),
    srcs := [.layer 12 zh!"有效同意票過選舉人總額之半數，即通過之",
             .layer 1 zh!"中華民國自由地區選舉人於立法院提出憲法修正案、領土變更案，經公告半年，應於三個月內投票複決"] }

def amendmentRoutes : Regime → List Route
  | .aa1994 | .aa1997 | .aa1999 =>
      [[naAmend [.layer 1 zh!"修改憲法"]], [lyDraft, naRatify [.layer 1 zh!"複決立法院所提之憲法修正案"]]]
  | .aa2000 | .aa2003 => [[lyDraft, naRatify [.layer 1 zh!"複決立法院所提之憲法修正案"]]]
  | .aa2005 => [[lyPropose2005, referendum2005]]
  | _ => [[naAmend], [lyDraft, naRatify]]

/-! ## Impeachment of the president (彈劾) -/

inductive Grounds
  | any
  /-- Only for insurrection or treason (內亂或外患罪). -/
  | treasonOnly
  deriving DecidableEq, Repr

def cyImpeach1947 (extra : List Source := []) : Step :=
  { body := .controlYuan, propose := some (.atLeast 1 4), yesOfTotal := some (.moreThan 1 2),
    srcs := .original 100 zh!"須有全體監察委員四分之一以上之提議，全體監察委員過半數之審查及決議，向國民大會提出之" :: extra }

def cyImpeach1992 (art : Nat) : Step :=
  { body := .controlYuan, propose := some (.moreThan 1 2), yesOfTotal := some (.atLeast 2 3),
    srcs := [.layer art zh!"監察院對於總統、副總統之彈劾案，須經全體監察委員過半數之提議，全體監察委員三分之二以上之決議，向國民大會提出"] }

def lyImpeach (quote : Text) : Step :=
  { body := .legislativeYuan, propose := some (.atLeast 1 2), yesOfTotal := some (.atLeast 2 3),
    srcs := [.layer 4 quote] }

/-- The National Assembly removes the president after impeachment (two thirds of all delegates). -/
def naRemove (srcs : List Source) : Step :=
  { body := .nationalAssembly, yesOfTotal := some (.atLeast 2 3), srcs }

def impeachmentRoute : Regime → Route
  | .aa1992 =>
      [cyImpeach1947 [.layer 16 zh!"第二屆監察委員於中華民國八十二年二月一日就職，增修條文第十五條第一項及第三項至第七項之規定，亦自同日施行"],
       naRemove [.layer 12 zh!"由監察院提出之彈劾案，國民大會為罷免之決議時，經代表總額三分之二之同意，即為通過"]]
  | .aa1993 =>
      [cyImpeach1992 15,
       naRemove [.layer 12 zh!"由監察院提出之彈劾案，國民大會為罷免之決議時，經代表總額三分之二之同意，即為通過"]]
  | .aa1994 =>
      [cyImpeach1992 6,
       naRemove [.layer 2 zh!"監察院向國民大會提出之總統、副總統彈劾案，經國民大會代表總額三分之二同意時，被彈劾人應即解職",
                 .layer 1 zh!"議決監察院提出之總統、副總統彈劾案"]]
  | .aa1997 | .aa1999 =>
      [lyImpeach zh!"立法院對於總統、副總統犯內亂或外患罪之彈劾案，須經全體立法委員二分之一以上之提議，全體立法委員三分之二以上之決議，向國民大會提出",
       naRemove [.layer 2 zh!"立法院向國民大會提出之總統、副總統彈劾案，經國民大會代表總額三分之二同意時，被彈劾人應即解職",
                 .layer 1 zh!"議決立法院提出之總統、副總統彈劾案"]]
  | .aa2000 | .aa2003 =>
      [lyImpeach zh!"立法院對於總統、副總統之彈劾案，須經全體立法委員二分之一以上之提議，全體立法委員三分之二以上之決議，向國民大會提出",
       naRemove [.layer 2 zh!"立法院向國民大會提出之總統、副總統彈劾案，經國民大會代表總額三分之二同意時，被彈劾人應即解職",
                 .layer 1 zh!"議決立法院提出之總統、副總統彈劾案"]]
  | .aa2005 =>
      [lyImpeach zh!"立法院對於總統、副總統之彈劾案，須經全體立法委員二分之一以上之提議，全體立法委員三分之二以上之決議，聲請司法院大法官審理",
       { body := .constitutionalCourt, byLaw := true,
         srcs := [.layer 2 zh!"立法院提出總統、副總統彈劾案，聲請司法院大法官審理，經憲法法庭判決成立時，被彈劾人應即解職"] }]
  | _ =>
      [cyImpeach1947, { body := .nationalAssembly, byLaw := true, srcs := [.original 27 zh!"罷免總統副總統"] }]

def impeachmentGrounds : Regime → Grounds
  | .aa1997 | .aa1999 => .treasonOnly
  | _ => .any

/-! ## Recall of the president (罷免) -/

/-- The vote of the people on a recall (from 1994). -/
def recallVote : Step :=
  { body := .electorate, attend := some (.moreThan 1 2), yesOfValid := some (.moreThan 1 2),
    srcs := [.layer 2 zh!"並經中華民國自由地區選舉人總額過半數之投票，有效票過半數同意罷免時，即為通過"] }

def recallRoute : Regime → Route
  | .aa1992 | .aa1993 =>
      [{ body := .nationalAssembly, propose := some (.atLeast 1 4), yesOfTotal := some (.atLeast 2 3),
         srcs := [.layer 12 zh!"由國民大會代表提出之罷免案，經代表總額四分之一之提議，代表總額三分之二之同意，即為通過"] }]
  | .aa1994 | .aa1997 | .aa1999 =>
      [{ body := .nationalAssembly, propose := some (.atLeast 1 4), yesOfTotal := some (.atLeast 2 3),
         srcs := [.layer 2 zh!"須經國民大會代表總額四分之一之提議，三分之二之同意後提出",
                  .layer 1 zh!"提出總統、副總統罷免案"] },
       recallVote]
  | .aa2000 | .aa2003 | .aa2005 =>
      [{ body := .legislativeYuan, propose := some (.atLeast 1 4), yesOfTotal := some (.atLeast 2 3),
         srcs := [.layer 2 zh!"須經全體立法委員四分之一之提議，全體立法委員三分之二之同意後提出"] },
       recallVote]
  | _ => [{ body := .nationalAssembly, byLaw := true, srcs := [.original 27 zh!"罷免總統副總統"] }]

/-! ## Confirmation of nominees (同意權) -/

inductive Nominee
  /-- President of the Executive Yuan (行政院院長). -/
  | premier
  /-- Judicial Yuan: president, vice president, justices. -/
  | judicial
  /-- Examination Yuan: president, vice president, members. -/
  | examination
  /-- Control Yuan members. -/
  | control
  deriving DecidableEq, Repr

def Nominee.all : List Nominee := [.premier, .judicial, .examination, .control]

/-- Article 94: the Control Yuan consents by a majority of the members present. -/
def cyConsent (art : Nat) (extra : List Source := []) : Step :=
  { body := .controlYuan, yesOfPresent := some (.moreThan 1 2),
    srcs := [.original art zh!"由總統提名，經監察院同意任命之", .original 94 zh!"由出席委員過半數之議決行之"] ++ extra }

def naConsent (art : Nat) (extra : List Source := []) : Step :=
  { body := .nationalAssembly, byLaw := true, srcs := .layer art zh!"經國民大會同意任命之" :: extra }

/-- 1992, Article 16: nominations to the Judicial and Examination Yuan go to the Control Yuan
until 31 January 1993 and to the National Assembly from 1 February 1993. -/
def before1993 : List Source := [.layer 16 zh!"中華民國八十二年一月三十一日前之提名，仍由監察院同意任命"]
def from1993 : List Source := [.layer 16 zh!"有關司法院、考試院人員任命之規定，自中華民國八十二年二月一日施行"]

def lyConsent (art : Nat) : Step :=
  { body := .legislativeYuan, byLaw := true, srcs := [.layer art zh!"經立法院同意任命之"] }

/-- The vote that confirms a nominee, `none` when no other body confirms: the premier from 1997,
and Control Yuan members while councils elected them (until 1992). -/
def consent : Regime → Nominee → Option Step
  | .aa1997, .premier | .aa1999, .premier | .aa2000, .premier | .aa2003, .premier | .aa2005, .premier => none
  | _, .premier =>
      some { body := .legislativeYuan, byLaw := true, srcs := [.original 55 zh!"行政院院長由總統提名，經立法院同意任命之"] }
  | .aa1992, .judicial => some (cyConsent 79 before1993)
  | .aa1993, .judicial => some (naConsent 13 from1993)
  | .aa1994, .judicial => some (naConsent 4)
  | .aa1997, .judicial | .aa1999, .judicial => some (naConsent 5)
  | .aa2000, .judicial | .aa2003, .judicial | .aa2005, .judicial => some (lyConsent 5)
  | _, .judicial => some (cyConsent 79)
  | .aa1992, .examination => some (cyConsent 84 before1993)
  | .aa1993, .examination => some (naConsent 14 from1993)
  | .aa1994, .examination => some (naConsent 5)
  | .aa1997, .examination | .aa1999, .examination => some (naConsent 6)
  | .aa2000, .examination | .aa2003, .examination | .aa2005, .examination => some (lyConsent 6)
  | _, .examination => some (cyConsent 84)
  | .aa1992, .control =>
      some (naConsent 15 [.layer 16 zh!"增修條文第十五條第二項之規定，自提名第二屆監察委員時施行"])
  | .aa1993, .control => some (naConsent 15)
  | .aa1994, .control => some (naConsent 6)
  | .aa1997, .control | .aa1999, .control => some (naConsent 7)
  | .aa2000, .control | .aa2003, .control | .aa2005, .control => some (lyConsent 7)
  | _, .control => none

/-- Why no vote is needed, where `consent` is `none`. -/
def noConsentSources : Regime → List Source
  | .aa1997 | .aa1999 | .aa2000 | .aa2003 | .aa2005 => [.layer 3 zh!"行政院院長由總統任命之"]
  | .aa1991 => [.layer 3 zh!"監察院監察委員由省、市議會依左列規定選出之"]
  | .aa1992 | .aa1993 | .aa1994 => []
  | _ => [.original 91 zh!"監察院設監察委員，由各省市議會"]

/-- The 1997 and 2000 texts give the confirmation of justices to a new body, in a sentence that
ends 自中華民國九十二年起實施 (from 2003). Read literally, the whole sentence waits until 2003,
the clause it replaced is no longer in force, and the Control Yuan has lost its consent power:
no body can confirm a justice. Read narrowly, only the new composition (fifteen justices) waits. -/
def justiceClauseDelayed : Regime → Bool
  | .aa1997 | .aa1999 | .aa2000 => true
  | _ => false

/-- Paragraphs in the text that are not yet in effect. -/
def delaySources : Regime → List Source
  | .aa1992 => [.layer 13 zh!"經國民大會同意任命之", .layer 14 zh!"經國民大會同意任命之",
                .layer 15 zh!"監察院對於總統、副總統之彈劾案，須經全體監察委員過半數之提議"]
  | .aa1997 | .aa1999 | .aa2000 => [.layer 5 zh!"自中華民國九十二年起實施"]
  | _ => []

/-- The body that confirms justices on the literal reading. -/
def justiceConsentLiteral (r : Regime) : Option Step :=
  if justiceClauseDelayed r then none else consent r .judicial

/-! ## Vacancies (缺位) and inability (不能視事) -/

/-- The holder of an office: serving, unable to act (因故不能視事), or vacant (缺位). -/
inductive Holder | serving | unable | vacant
  deriving DecidableEq, Repr

def Holder.all : List Holder := [.serving, .unable, .vacant]

/-- The state of the president, the vice president, and the president of the Executive Yuan.
The vice premier is assumed to serve. -/
structure Situation where
  pres : Holder
  vp : Holder
  premier : Holder
  deriving DecidableEq, Repr

def Situation.all : List Situation :=
  Holder.all.flatMap fun a => Holder.all.flatMap fun b => Holder.all.map fun c => ⟨a, b, c⟩

inductive Seat | president | vicePresident | premier | vicePremier
  deriving DecidableEq, Repr

/-- Article 49: when the presidency is vacant, the vice president succeeds (繼任) and becomes
president, in whatever state they are in; the vice presidency is then vacant. -/
def Situation.succeed (s : Situation) : Situation :=
  if s.pres = .vacant ∧ s.vp ≠ .vacant then { s with pres := s.vp, vp := .vacant } else s

/-- Who acts for the premier. With `chain`, a vacant premiership passes to the vice premier
(暫行代理, Article 55, later Additional Article 3), and the vice premier is taken to act for the
president when the premier would. Without `chain`, only the words naming the premier count. -/
def premierRole (chain : Bool) : Holder → Option Seat
  | .serving => some .premier
  | .vacant => if chain then some .vicePremier else none
  | .unable => none

/-- Who exercises the president's powers, `none` when the text names nobody. The rules are the
same in every regime; `actingSources` cites them for each. -/
def acting (chain : Bool) (s : Situation) : Option Seat :=
  let s := s.succeed
  match s.pres, s.vp with
  | .serving, _ => some .president
  | .unable, .serving => some .vicePresident
  | .unable, .unable => premierRole chain s.premier
  | .vacant, .vacant => premierRole chain s.premier
  | _, _ => none

def actingSources (r : Regime) : List Source :=
  [.original 49 zh!"總統缺位時，由副總統繼任",
   .original 49 zh!"總統因故不能視事時，由副總統代行其職權",
   .original 49 zh!"總統副總統均不能視事時，由行政院院長代行其職權",
   .original 51 zh!"行政院院長代行總統職權時，其期限不得逾三個月"] ++
  (match r with
   | .aa1994 | .aa1997 | .aa1999 | .aa2000 | .aa2003 | .aa2005 =>
       [.layer 2 zh!"總統、副總統均缺位時，由行政院院長代行其職權"]
   | _ => [.original 49 zh!"總統副總統均缺位時，由行政院院長代行其職權"]) ++
  (match r with
   | .aa1997 | .aa1999 | .aa2000 | .aa2003 | .aa2005 => [.layer 3 zh!"由行政院副院長暫行代理"]
   | _ => [.original 55 zh!"由行政院副院長暫行代理"])

/-- Who fills a vacant vice presidency, `none` when the text has no rule. -/
def vpFill : Regime → Option Step
  | .aa1992 | .aa1993 =>
      some
        { body := .nationalAssembly, byLaw := true,
          srcs := [.layer 12 zh!"副總統缺位時，由總統於三個月內提名候選人，召集國民大會臨時會補選"] }
  | .aa1994 | .aa1997 | .aa1999 =>
      some
        { body := .nationalAssembly, byLaw := true,
          srcs := [.layer 2 zh!"副總統缺位時，由總統於三個月內提名候選人，召集國民大會補選"] }
  | .aa2000 | .aa2003 | .aa2005 =>
      some
        { body := .legislativeYuan, byLaw := true,
          srcs := [.layer 2 zh!"副總統缺位時，總統應於三個月內提名候選人，由立法院補選"] }
  | _ => none

/-- Who elects a new president and vice president when both offices are vacant. -/
def byElection : Regime → Step
  | .aa1992 | .aa1993 =>
      { body := .nationalAssembly, byLaw := true,
        srcs := [.layer 12 zh!"由立法院院長於三個月內通告國民大會臨時會集會補選總統、副總統"] }
  | .aa1994 | .aa1997 | .aa1999 | .aa2000 | .aa2003 | .aa2005 =>
      { body := .electorate, byLaw := true,
        srcs := [.layer 2 zh!"並依本條第一項規定補選總統、副總統"] }
  | _ =>
      { body := .nationalAssembly, byLaw := true,
        srcs := [.original 49 zh!"召集國民大會臨時會，補選總統副總統",
               .original 30 zh!"依本憲法第四十九條之規定，應補選總統副總統時"] }

/-! ## All rules together -/

def stepsOf (r : Regime) : Proc → List Step
  | .amendment => (amendmentRoutes r).flatten
  | .impeachment => impeachmentRoute r
  | .recall => recallRoute r
  | .consent => Nominee.all.filterMap (consent r)
  | .vpVacancy => (vpFill r).toList
  | .byElection => [byElection r]

def sourcesOf (r : Regime) : List Source :=
  (Proc.all.flatMap fun p => (stepsOf r p).flatMap (·.srcs)) ++
  actingSources r ++ noConsentSources r ++ triggerSources r ++ delaySources r

/-! ## Coverage: paragraphs that a rule must cite -/

def procKeywords : List Text := [zh!"同意任命", zh!"罷免案", zh!"彈劾案", zh!"修正案", zh!"缺位"]

/-- Paragraphs with a keyword that are about something else: impeachment of officials other
than the president, and countersignature of appointments. -/
def outOfScope : List Text := [zh!"公務人員", zh!"監察院人員", zh!"副署"]

def aboutProcedures (p : Text) : Bool :=
  procKeywords.any (isInfix · p) && !outOfScope.any (isInfix · p)

def layerOn (d : Date) : Option Instrument := (additionalOn d).orElse fun _ => temporaryOn d

def citedIn (srcs : List Source) (art : Nat) (p : Text) : Bool :=
  srcs.any fun | .layer n q => n == art && isInfix q p | .original .. => false

/-- Paragraphs of the Temporary Provisions or Additional Articles in force that are about these
procedures and that no rule cites: (article, start of the paragraph). -/
def uncovered (r : Regime) : List (Nat × String) :=
  let srcs := sourcesOf r
  match layerOn r.start with
  | none => []
  | some i => i.articles.flatMap fun a =>
      (a.paras.filter fun p => aboutProcedures p && !citedIn srcs a.no p).map
        fun p => (a.no, Text.toString (p.take 16))

end TaiwanLaw
