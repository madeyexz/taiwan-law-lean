import TaiwanLaw.Tax.Rules
open TaiwanLaw.Tax Lean

/- Points shown in the interactive plot. Amounts and differences are exact cents. -/
def sample (limit x : Nat) : Json :=
  let amounts := [base x 360000, tapered x 360000, x]
  let atLimit := [base limit 360000, tapered limit 360000, limit]
  toJson <| [Int.ofNat x] ++ ((amounts.zip atLimit).flatMap fun (b,b₀) =>
    [Int.ofNat b, Int.ofNat (quick b), (x : Int)*100 - quick b - ((limit : Int)*100 - (quick b₀ : Int))])

def main : IO Unit := do
  let tax := fun x => bill x 180000 1
  let mut drops := #[]
  for x in [1600000:1840000] do
    if tax (x+1) > tax x + 100 then drops := drops.push x
  let #[limit] := drops | throw (IO.userError s!"Expected one cliff, found {drops}")
  let mut xs := #[]
  for x in [1600000:1840001] do
    if x % 1000 == 0 || x == limit || x == limit+1 then xs := xs.push (sample limit x)
  let invoices := (List.range 501).map (invoiceWaiver 100 500)
  IO.println (Json.mkObj [("points", toJson xs), ("invoices", toJson invoices)]).compress
