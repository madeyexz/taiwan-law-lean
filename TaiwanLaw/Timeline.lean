import TaiwanLaw.Data

/-!
# What is in force on a date

On any date the constitution in force is the 1947 text, plus at most one version of the
Temporary Provisions (1948-1991), plus at most one version of the Additional Articles (from 1991).
A version takes effect on the day it is promulgated and stays in force until the next version
is promulgated, the instrument is abolished, or the Constitutional Court voids it.
-/

namespace TaiwanLaw

/-! ## Dates of the events -/

def d1947promulgated : Date := ⟨1947, 1, 1⟩
def d1947effective : Date := ⟨1947, 12, 25⟩
def d1948 : Date := ⟨1948, 5, 10⟩
def d1954 : Date := ⟨1954, 3, 11⟩
def d1960 : Date := ⟨1960, 3, 11⟩
def d1966a : Date := ⟨1966, 2, 12⟩
def d1966b : Date := ⟨1966, 3, 22⟩
def d1972 : Date := ⟨1972, 3, 23⟩
def d1991 : Date := ⟨1991, 5, 1⟩
def d1992 : Date := ⟨1992, 5, 28⟩
def d1994 : Date := ⟨1994, 8, 1⟩
def d1997 : Date := ⟨1997, 7, 21⟩
def d1999 : Date := ⟨1999, 9, 15⟩
/-- J.Y. Interpretation No. 499 (釋字第499號), which voids the 1999 amendment. -/
def d499 : Date := ⟨2000, 3, 24⟩
def d2000 : Date := ⟨2000, 4, 25⟩
def d2005 : Date := ⟨2005, 6, 10⟩
/-- The date of the current data (the database's last update before this was built). -/
def dToday : Date := ⟨2026, 12, 4⟩

/-! ## Versions -/

def temporaryVersions : List Instrument := [TP1948, TP1960, TP1966a, TP1966b, TP1972]

def additionalVersions : List Instrument :=
  [AA1991, AA1992, AA1994, AA1997, AA1999, AA2000, AA2005]

/-- The Temporary Provisions stop applying on the day the 1991 Additional Articles are promulgated. -/
def temporaryAbolished : Date := d1991

/-- Versions the Constitutional Court declared void, with the date the decision takes effect.
J.Y. Interpretation No. 499 holds that the 1999 amendment violated due process of amendment
and that the 1997 version applies again. -/
def voided : List (String × Date) := [("AA1999", d499)]

def Instrument.voidOn (i : Instrument) (d : Date) : Bool :=
  voided.any fun v => v.1 == i.id && decide (v.2 ≤ d)

/-- The last version promulgated on or before `d` that is not void on `d`. -/
def latestOn (vs : List Instrument) (d : Date) : Option Instrument :=
  (vs.filter fun i => decide (i.promulgated ≤ d) && !i.voidOn d).getLast?

def temporaryOn (d : Date) : Option Instrument :=
  if d < temporaryAbolished then latestOn temporaryVersions d else none

def additionalOn (d : Date) : Option Instrument := latestOn additionalVersions d

def instrumentsOn (d : Date) : List Instrument := (temporaryOn d).toList ++ (additionalOn d).toList

/-- The id of the Additional Articles version in force, `""` when there is none. -/
def additionalIdOn (d : Date) : String := ((additionalOn d).map (·.id)).getD ""

def temporaryIdOn (d : Date) : String := ((temporaryOn d).map (·.id)).getD ""

/-! ## Status of an article of the 1947 text -/

inductive Status where
  /-- The constitution is not yet in force. -/
  | notInForce
  /-- No instrument in force refers to the article. -/
  | original
  /-- An instrument in force overrides or replaces part of the article. -/
  | modified
  /-- An instrument in force says the article stops applying. -/
  | suspended
  deriving DecidableEq, Repr

/-- References to Article `n` of the 1947 text from the instruments in force on `d`. -/
def refsOn (d : Date) (n : Nat) : List Ref :=
  (instrumentsOn d).flatMap fun i => i.articles.flatMap fun a => a.refs.filter (·.article == n)

def statusOn (d : Date) (n : Nat) : Status :=
  if d < d1947effective then .notInForce
  else
    let rs := refsOn d n
    if rs.any (·.kind == .suspend) then .suspended
    else if rs.isEmpty then .original
    else .modified

/-- The articles of the 1947 text with status `s` on `d`. -/
def articlesWith (d : Date) (s : Status) : List Nat :=
  (List.range' 1 175).filter fun n => statusOn d n == s

/-! ## Text in force -/

def original (n : Nat) : Option Article := constitution1947.find? (·.no == n)

/-- Article `n` of the 1947 text contains `s`. The 1947 text itself never changes. -/
def originalSays (n : Nat) (s : Text) : Bool := ((original n).map (·.says s)).getD false

/-- Article `n` of the Additional Articles in force on `d` contains `s`. -/
def additionalSays (d : Date) (n : Nat) (s : Text) : Bool :=
  (((additionalOn d).bind (·.article? n)).map (·.says s)).getD false

/-- Some article of the Additional Articles in force on `d` contains `s`. -/
def additionalAnySays (d : Date) (s : Text) : Bool :=
  ((additionalOn d).map fun i => i.articles.any (·.says s)).getD false

/-- Provision `n` of the Temporary Provisions in force on `d` contains `s`. -/
def temporarySays (d : Date) (n : Nat) (s : Text) : Bool :=
  (((temporaryOn d).bind (·.article? n)).map (·.says s)).getD false

/-- Some provision of the Temporary Provisions in force on `d` contains `s`. -/
def temporaryAnySays (d : Date) (s : Text) : Bool :=
  ((temporaryOn d).map fun i => i.articles.any (·.says s)).getD false

/-- Number of articles in the Additional Articles in force on `d`. -/
def additionalCount (d : Date) : Nat := ((additionalOn d).map (·.articles.length)).getD 0

/-- Proofs in this project are by `decide` in the kernel: Lean evaluates each statement against
the data, and no compiled code is trusted. -/
macro "check" : tactic => `(tactic| decide +kernel)

end TaiwanLaw
