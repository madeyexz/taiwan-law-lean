import TaiwanLaw

/-! `lake exe export` prints, for each date on which the constitution changed, the instruments in
force and the status of Articles 1-175, as JSON. The website reads this file, so the statuses it
shows are the ones Lean computes. -/

open TaiwanLaw

def changeDates : List Date :=
  [d1947promulgated, d1947effective, d1948, d1954, d1960, d1966a, d1966b, d1972, d1991, d1992,
    d1994, d1997, d1999, d499, d2000, d2005]

def TaiwanLaw.Date.iso (d : Date) : String :=
  let pad (n : Nat) := if n < 10 then s!"0{n}" else toString n
  s!"{d.y}-{pad d.m}-{pad d.d}"

def TaiwanLaw.Status.code : Status → String
  | .notInForce => "n" | .original => "o" | .modified => "m" | .suspended => "s"

def entry (d : Date) : String :=
  let st := String.join ((List.range' 1 175).map fun n => (statusOn d n).code)
  s!"\{\"date\":\"{d.iso}\",\"temporary\":\"{temporaryIdOn d}\",\"additional\":\"{additionalIdOn d}\",\"status\":\"{st}\"}"

def main : IO Unit :=
  IO.println ("[" ++ ",\n".intercalate (changeDates.map entry) ++ "]")
