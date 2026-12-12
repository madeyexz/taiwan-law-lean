import Lean

/-!
Partial models, not filing instructions. Inputs are nonnegative integer NTD unless noted.
Income tax is in hundredths of a dollar before settlement rounding. The 114 schedule is
the published CPI-adjusted schedule, not the unadjusted amounts printed in Article 5.
The case index records scope, sources and the distinction between a policy and a defect.
-/
namespace TaiwanLaw.Tax

local macro "split_ifs" : tactic => `(tactic| repeat' split)

def quick (x : Nat) : Nat :=
  if x ≤ 590000 then 5*x else if x ≤ 1330000 then 12*x - 4130000
  else if x ≤ 2660000 then 20*x - 14770000 else if x ≤ 4980000 then 30*x - 41370000
  else 40*x - 91170000

def slices (x : Nat) : Nat :=
  5 * min x 590000 + 12 * min (x-590000) 740000 + 20 * min (x-1330000) 1330000 +
  30 * min (x-2660000) 2320000 + 40 * (x-4980000)

theorem same_schedule (x : Nat) : quick x = slices x := by
  unfold quick slices
  split_ifs <;> omega

theorem ordinary_safe (x y : Nat) (h : x ≤ y) :
    quick x ≤ quick y ∧ quick y - quick x ≤ 40 * (y-x) := by
  unfold quick
  split_ifs <;> omega

/-- Single calculation. No separate dividend election or AMT exclusion. Eligible net rent,
eligible care recipients, all other deductions fixed, no basic living expense shortfall. -/
def allowance (rent people : Nat) := min rent 180000 + people * 180000

def base (x d : Nat) := if x - d ≤ 1330000 then x - d else x

def bill (x rent people : Nat) := quick (base x (allowance rent people))

theorem joint_cliff : bill 1690000 180000 1 = 11830000 ∧
    bill 1690001 180000 1 = 19030020 := by decide +kernel

theorem subsidy_reversal : bill 1690000 179999 1 = bill 1690000 180000 1 + 7200000 := by
  decide +kernel

theorem recovery (extra : Nat) :
    bill (1690000+extra) 180000 1 > bill 1690000 180000 1 + 100*extra ↔
      0 < extra ∧ extra < 90000 := by
  rw [joint_cliff.1]
  change quick (base (1690000+extra) 360000) > 11830000 + 100*extra ↔ _
  unfold base quick
  split_ifs <;> omega

theorem cliff_size (d : Nat) (h : d < 1330000) :
    quick (base (1330001+d) d) - quick (base (1330000+d) d) = 20*(d+1) := by
  unfold base quick
  split_ifs <;> omega

/-- A proposed alternative, not law: withdraw one dollar for each dollar past the threshold. -/
def tapered (x d : Nat) := x - (d - (x - d - 1330000))

theorem taper_safe (x y d : Nat) (h : x ≤ y) :
    quick (tapered y d) - quick (tapered x d) ≤ 80*(y-x) := by
  have b := (ordinary_safe (tapered x d) (tapered y d) (by unfold tapered; omega)).2
  unfold tapered at *
  omega

/-- Literal simultaneous reading of §17(3)(3), NOT an assertion about administrative order.
Test whether a candidate deduction survives its own resulting basic-income test. -/
def stable (x d additions claimed : Nat) : Prop :=
  claimed = if x - d ≤ 1330000 ∧ x - claimed + additions ≤ 7500000 then d else 0

theorem two_answers (x d a : Nat) (hd : 0 < d) (hx : d ≤ x) (hr : x-d ≤ 1330000) :
    stable x d a 0 ∧ stable x d a d ↔ 7500000 < x+a ∧ x+a ≤ 7500000+d := by
  unfold stable
  split_ifs <;> omega

def minimumTax (other overseas : Nat) :=
  20 * (other + (if overseas < 1000000 then 0 else overseas) - 7500000)

def combined (ordinary additions overseas : Nat) :=
  max (quick ordinary) (minimumTax (ordinary+additions) overseas)

theorem foreign_jump : combined 0 7500000 999999 = 0 ∧
    combined 0 7500000 1000000 = 20000000 := by decide +kernel

theorem foreign_bound (x a : Nat) : combined x a 1000000 - combined x a 999999 ≤ 20000000 := by
  change max (quick x) (20*(x+a+1000000-7500000)) - max (quick x) (20*(x+a+0-7500000)) ≤ _
  omega

theorem foreign_alone (x : Nat) (f : Nat) (h : f ≤ 1000000) : combined x 0 f = quick x := by
  unfold combined minimumTax quick
  split_ifs <;> omega

/-- 109 onward, no temporary 107/108 rates. -/
def corporate (x : Nat) := min (20*x) (50*(x-120000))

theorem corporate_safe (x y : Nat) (h : x ≤ y) :
    corporate x ≤ corporate y ∧ corporate y - corporate x ≤ 50*(y-x) := by
  unfold corporate; omega

theorem corporate_switch (x : Nat) : corporate x = 20*x ↔ x = 0 ∨ 200000 ≤ x := by
  unfold corporate; omega

/-- Baseline resident rates, without special transfers. Time is measured in whole months here. -/
def saleRate (m : Nat) := if m ≤ 24 then 45 else if m ≤ 60 then 35 else if m ≤ 120 then 20 else 15

theorem sale_steps (m : Nat) : saleRate (m+1) < saleRate m ↔ m = 24 ∨ m = 60 ∨ m = 120 := by
  unfold saleRate; split_ifs <;> omega

/-- Stamp tax on ordinary taxable cash receipts, NTD after dropping fractional amounts. -/
def stamp (x : Nat) := x * 4 / 1000

theorem stamp_gap (a b : Nat) : stamp a + stamp b ≤ stamp (a+b) ∧
    stamp (a+b) ≤ stamp a + stamp b + 1 := by unfold stamp; omega

theorem stamp_batch : 100 * stamp 249 = 0 ∧ stamp (100 * 249) = 99 := by decide +kernel

def furniture (price : Nat) := if price < 500000 then 0 else 10 * price

theorem furniture_gap (price : Nat) :
    furniture (price+1) > furniture price + 100 ↔ price = 499999 := by
  unfold furniture; split_ifs <;> omega

def car (value cc : Nat) := if cc ≤ 2000 then 25*value - 5000000 else 30*value

theorem car_gap (value : Nat) (h : 200000 ≤ value) :
    car value 2001 - car value 2000 = 5*value + 5000000 := by
  unfold car; split_ifs <;> omega

/-- Reprocessed liquor. Input: tenths of a percent ABV. Output: cents/litre. -/
def liquor (strength : Nat) := if strength ≤ 200 then 70*strength else 18500

theorem liquor_step (s : Nat) : liquor (s+1) > liquor s + 70 ↔ s = 200 := by
  unfold liquor; split_ifs <;> omega

/-- Compare the two statutory late filing fees for a zero-tax VAT return. -/
def vatFee (days : Nat) := if days = 0 then 0 else if days ≤ 30 then 1200 else 3000

theorem zero_tax_late (d : Nat) : vatFee (d+1) - vatFee d = 1800 ↔ d = 30 := by
  unfold vatFee; split_ifs <;> omega

def boat (exempt : Bool) (tenths : Nat) := if exempt then 0 else if tenths < 50 then 17550 else 40320

theorem boat_exemption (e : Bool) : boat e 50 - boat e 49 = if e then 0 else 22770 := by
  cases e <;> decide +kernel

/-- Rates in thousandths. The local cap is an input, not a national constant. -/
def house (cap value : Nat) := if value ≤ cap then 10*value else 12*value

theorem house_step (cap : Nat) : house cap (cap+1) - house cap cap = 2*cap+12 := by
  unfold house; split_ifs <;> omega

/-- Independent predicates, strictly past each anniversary, before choosing the best band. -/
def relief (years : Nat) := [20,30,40].filter (· < years)

theorem land_overlap (y : Nat) (h : 40 < y) : relief y = [20,30,40] := by
  simp [relief, show 20 < y by omega, show 30 < y by omega, h]

def deed (common difference : Nat) := 2*common + 6*difference

theorem deed_split (a b : Nat) : deed a b - 2*(a+b) = 4*b := by unfold deed; omega

/-- Same donor and year, fixed deductions, incremental taxable amounts. Thresholds are parameters. -/
def transfer (low high x : Nat) := 10*x + 5*(x-low) + 5*(x-high)

theorem gift_annual (l h a b : Nat) : transfer l h a + (transfer l h (a+b) - transfer l h a) =
    transfer l h (a+b) := by unfold transfer; omega

theorem gift_years (l h a b : Nat) (ha : a ≤ l) (hb : b ≤ l) (hc : l < a+b) :
    transfer l h a + transfer l h b < transfer l h (a+b) := by unfold transfer; omega

/-- Income Tax Act §7 vs Estate and Gift Tax Act §4. No domicile, has residence,
no government employment exception. Both windows end at year end. -/
theorem residence_split (days : Nat) (h : 183 ≤ days) (u : days ≤ 365) :
    days ≥ 183 ∧ ¬ (0 + days > 365) := by omega

def assessment (onTime fraud : Bool) := if onTime && !fraud then 5 else 7

theorem late_window (f : Bool) : assessment false f = assessment true true := by
  cases f <;> decide +kernel

def protectedAmount (living other benefit : Nat) := other + benefit + (living - (other+benefit))

theorem absorbed (l o d : Nat) (h : o+d ≤ l) : protectedAmount l o d = protectedAmount l o 0 := by
  unfold protectedAmount; omega

/-- Statutory maxima only. Excludes relatives of tax inspectors within the specified degree. -/
def tipCap (net : Nat) (excluded : Bool) := if excluded then 0 else net * 20

theorem reward_exclusion (net : Nat) (h : net > 0) : tipCap net true < tipCap net false := by
  simp [tipCap]; omega

/-- One collector's annual bonus in thousandths of NTD, independently under each act. -/
def bonus (tax : Nat) := min tax 24000000000

theorem separate_caps (a b : Nat) : bonus a + bonus b > bonus (a+b) ↔
    a > 0 ∧ b > 0 ∧ a + b > 24000000000 := by unfold bonus; omega

def trade (dayTrade : Bool) (value : Nat) := if dayTrade then 15*value else 30*value

theorem trade_half (value : Nat) : 2 * trade true value = trade false value := by
  simp [trade]; omega

/-- If a local increase under §4 applies, the national ceiling alone is insufficient.
Units: tenths of a percentage point. -/
def localMax (national : Nat) (raised : Bool) := if raised then national*130/100 else national

theorem dance_ceiling : localMax 500 true = 650 ∧ localMax 500 false = 500 := by decide +kernel

def barred (sentenceMonths : Nat) (suspended : Bool) (yearsAfter : Nat) : Prop :=
  12 ≤ sentenceMonths ∧ suspended = false ∧ yearsAfter < 3

theorem bookkeeper (months years : Nat) (h : months ≥ 12) :
    ¬ barred months false years ↔ 3 ≤ years := by simp [barred, h]

def repatriate (month : Nat) : Option Nat :=
  if month ≤ 12 then some 8 else if month ≤ 24 then some 10 else none

theorem sunset (m : Nat) : repatriate m = none ↔ m > 24 := by
  unfold repatriate; split_ifs <;> simp <;> omega

def smallImport (cap value : Nat) (frequent special : Bool) : Prop :=
  value ≤ cap ∧ frequent = false ∧ special = false

theorem import_edge (cap : Nat) (f s : Bool) :
    (smallImport cap cap f s ∧ ¬ smallImport cap (cap+1) f s) ↔ f = false ∧ s = false := by
  simp [smallImport, show ¬ cap+1 ≤ cap by omega]

def customsRate (first second third : Nat) (a b : Bool) :=
  if a && b then min first second else if a then first else if b then second else third

theorem tariff_priority (x y z : Nat) (hx : z < x) (hy : z < y) :
    customsRate x y z true true > z := by simp [customsRate]; omega

/-- Compare enumerated acts, without inferring liability from a word match. -/
inductive Act where | unload | transport | receive | conceal | buy | resell | store
  deriving DecidableEq

def penaltyActs := [Act.unload, .transport, .receive, .conceal, .buy, .resell]
def ignoranceActs := [Act.unload, .transport, .receive, .store, .buy, .resell]

theorem wording_difference : penaltyActs.filter (fun a => !ignoranceActs.contains a) = [.conceal] ∧
    ignoranceActs.filter (fun a => !penaltyActs.contains a) = [.store] := by decide +kernel

/-- Single acquisition, not a bulk purchase. Useful life in months. -/
def immediate (m price : Nat) : Prop := m < 24 ∨ (24 < m ∧ price ≤ 80000)

theorem useful_life_hole (m price : Nat) (cheap : price ≤ 80000) :
    ¬ immediate m price ↔ m = 24 := by unfold immediate; omega

theorem research_overlap (m price : Nat) :
    immediate m price ∧ m ≥ 24 ↔ m > 24 ∧ price ≤ 80000 := by unfold immediate; omega

/-- Only the two exceptions on late application; ordinary income is signed. -/
def mustUseTonnage (income : Int) (ordinaryNet tonnageTax : Nat) : Prop :=
  income < 0 ∨ (income > 0 ∧ ordinaryNet < tonnageTax)

theorem shipping_zero (income : Int) (x t : Nat) (h : x < t) :
    ¬ mustUseTonnage income x t ↔ income = 0 := by unfold mustUseTonnage; omega

/-- §18(2) corporate branch after the full assessment has triggered minimum tax.
    Do not truncate negative differences or silently fill the equality case. -/
def shortfall (total regular basic withheld : Int) : Option Int :=
  if regular < basic then some (total-basic-withheld)
  else if regular > basic then some (total-regular-withheld) else none

theorem shortfall_tie (t r b w : Int) : shortfall t r b w = none ↔ r = b := by
  unfold shortfall; split_ifs <;> simp <;> omega

theorem shortfall_completion (t r b w : Int) (h : r ≠ b) :
    shortfall t r b w = some (t - max r b - w) := by
  unfold shortfall; split_ifs <;> simp <;> omega

theorem interest_tie (income expense : Nat) :
    ¬ (income > expense ∨ income < expense) ↔ income = expense ∧ expense-income = 0 := by omega

/-- Disaster relief under the two specified clauses only. Output in half-bills. -/
def damageBill (percent : Nat) (repairRequired : Bool) :=
  if percent ≥ 50 && repairRequired then 0 else if 30 ≤ percent ∧ percent < 50 then 1 else 2

theorem damage_reversal (p : Nat) (r : Bool) :
    damageBill (p+1) r > damageBill p r ↔ p = 49 ∧ r = false := by
  cases r <;> simp [damageBill] <;> split_ifs <;> omega

def lottery (prize : Nat) := if prize ≤ 5000 then 0 else 20*prize

theorem lottery_recovery (p : Nat) (h : 5000 < p) : 100*p < 500000 + lottery p ↔ p < 6250 := by
  unfold lottery; split_ifs <;> omega

theorem prize_per_ticket (total : Nat) (h : 5000 < total) (u : total ≤ 10000) :
    lottery 5000 + lottery (total-5000) = 0 ∧ lottery total = 20*total := by
  unfold lottery; split_ifs <;> omega

/-- Nonresident salary withholding, no special status. -/
def withheldPay (minimum pay : Nat) := if 2*pay ≤ 3*minimum then 6*pay else 18*pay

theorem wage_recovery (half extra : Nat) (h : extra > 0) :
    withheldPay (2*half) (3*half+extra) > withheldPay (2*half) (3*half) + 100*extra ↔
    41*extra < 18*half := by unfold withheldPay; split_ifs <;> omega

def localSource (days : Nat) : Prop := days > 90

theorem foreign_employer (d : Nat) :
    localSource d ∧ ¬ (d ≥ 183) ↔ 91 ≤ d ∧ d ≤ 182 := by unfold localSource; omega

def eligibleGain (months gain : Nat) := if months < 60 then 0 else gain

theorem startup_anniversary (b g : Nat) (h : b ≥ 7500000) :
    minimumTax (b + eligibleGain 60 g) 0 = minimumTax (b + eligibleGain 59 g) 0 + 20*g := by
  unfold minimumTax eligibleGain
  split_ifs <;> omega

/-- FX difference on a CFC distribution. No other overseas income, sufficient basic income. -/
theorem fx_asymmetry (baseAmount diff : Nat) (h : diff < 1000000) (b : baseAmount ≥ 7500000+diff) :
    minimumTax baseAmount diff = minimumTax baseAmount 0 ∧
    minimumTax baseAmount 0 = minimumTax (baseAmount-diff) 0 + 20*diff := by
  unfold minimumTax
  rw [ite_eq_left h]
  change _ ∧ 20*(baseAmount+0-7500000) = 20*(baseAmount-diff+0-7500000) + 20*diff
  constructor
  · rfl
  · omega

def addedInterest (interest : Nat) := if interest ≤ 1500 then 0 else interest

theorem interest_jump (i : Nat) : addedInterest (i+1) > addedInterest i + 1 ↔ i = 1500 := by
  unfold addedInterest; split_ifs <;> omega

def homeSale (qualified : Bool) (gain : Nat) :=
  if qualified then 10 * (gain-4000000) else 20*gain

theorem six_years (gain : Nat) (h : 4000000 ≤ gain) :
    homeSale false gain - homeSale true gain = 40000000 + 10*gain := by
  simp [homeSale]; omega

/-- Mixed use, in sixtieths of the floor area. -/
def businessArea (area : Nat) := if area = 0 then 0 else max area 10

theorem mixed_floor (n : Nat) : businessArea n > n ↔ 1 ≤ n ∧ n ≤ 9 := by
  unfold businessArea; split_ifs <;> omega

def houseWaiver (registered : Bool) (amount : Nat) : Prop :=
  amount ≤ 11000 ∨ (registered = true ∧ amount ≤ 54000)

theorem house_penalty (amount : Nat) :
    houseWaiver true amount ∧ ¬ houseWaiver false amount ↔ 11000 < amount ∧ amount ≤ 54000 := by
  simp [houseWaiver]; omega

def motorcycle (price cc : Nat) (tradeIn : Bool) :=
  17*price - ((if cc ≤ 150 then 200000 else 0) + (if tradeIn then 400000 else 0))

theorem motorcycle_cap (p : Nat) : motorcycle p 150 true = 0 ↔ p ≤ 35294 := by
  simp [motorcycle]; omega

theorem motorcycle_cross (p : Nat) (h : 35295 ≤ p) :
    motorcycle p 151 true - motorcycle p 150 true = 200000 := by simp [motorcycle]; omega

def luxuryCar (price seats : Nat) := if price ≥ 3000000 ∧ seats ≤ 9 then 10*price else 0

theorem seat_limit (price seats : Nat) : luxuryCar price (seats+1) < luxuryCar price seats ↔
    price ≥ 3000000 ∧ seats = 9 := by unfold luxuryCar; split_ifs <;> omega

def yacht (cm price : Nat) := if cm ≥ 3048 then 10*price else 0

theorem yacht_length (price : Nat) : yacht 3048 price - yacht 3047 price = 10*price := by
  simp [yacht]

def express (fines : Nat) : Bool × Bool := (decide (200000 ≤ fines), decide (500000 ≤ fines))

theorem express_overlap (x : Nat) : express x = (true,true) ↔ x ≥ 500000 := by
  simp [express]; omega

theorem express_year (a b : Nat) (ha : a < 200000) (hb : b < 200000) (hc : 200000 ≤ a+b) :
    express a = (false,false) ∧ express b = (false,false) ∧ express (a+b) = (true,false) := by
  simp [express]; omega

/-- Compare literal day counts, before applying statutory priority. -/
theorem late_counts : ((List.range 31).filter fun d => d / 2 == d / 3) = [0,1,3] := by decide +kernel

def arrivalLead (minutes : Nat) := if minutes > 240 then 120 else 0

theorem flight_boundary (m : Nat) : arrivalLead (m+1) > arrivalLead m ↔ m = 240 := by
  unfold arrivalLead; split_ifs <;> omega

/-- Understatement only, sales in units of $20. At 5% each unit has exactly $1 VAT. -/
def invoiceWaiver (cap actual written : Nat) : Bool :=
  decide (20*written ≤ 20*cap ∨ 20*(actual-written) ≤ 20*cap ∨ actual-written ≤ cap)

theorem invoice_gap (cap actual written : Nat) :
    invoiceWaiver cap actual written = false ↔ cap < written ∧ written + cap < actual := by
  simp [invoiceWaiver]; omega

theorem invoice_reversal (cap actual : Nat) :
    (∃ w, invoiceWaiver cap actual w = true ∧ invoiceWaiver cap actual (w+1) = false) ↔
      2*cap + 2 ≤ actual := by
  simp only [invoiceWaiver, decide_eq_true_eq, decide_eq_false_iff_not]
  constructor
  · rintro ⟨w, h⟩; omega
  · intro h; exact ⟨cap, by omega⟩

theorem first_einvoice_gap :
    (List.range 501).find? (fun w => !invoiceWaiver 100 500 w) = some 101 := by decide +kernel

/-- Floor of the non-deductible amount. All examples divide exactly. -/
def deniedInterest (debt equity interest : Nat) : Option Nat :=
  if equity = 0 then none else if debt ≤ 3*equity then some 0
  else some (interest * (debt - 3*equity) / debt)

theorem premium_reference :
    deniedInterest 45000000 (max 10000000 (10000000+5000000)) 3000000 = some 0 ∧
    deniedInterest 45000000 (max 10000000 10000000) 3000000 = some 1000000 := by decide +kernel

/-- Compare a 30-day month with two equal 15-day exposures. Balances in millions. -/
def monthlyDebt (opening closing : Nat) := (opening + closing) / 2

theorem endpoint_blind_spot :
    let middle := List.replicate 7 0 ++ List.replicate 15 90 ++ List.replicate 8 0
    let edge := List.replicate 7 90 ++ List.replicate 15 0 ++ List.replicate 8 90
    middle.sum = edge.sum ∧
    deniedInterest (monthlyDebt middle.head! middle.getLast!) 10 3000000 = some 0 ∧
    deniedInterest (monthlyDebt edge.head! edge.getLast!) 10 3000000 = some 2000000 := by
  decide +kernel

def retainedRate (rocYear : Nat) := if rocYear ≥ 107 then 5 else 10

theorem paid_but_unmatched (year : Nat) (h : 107 ≤ year) :
    let paidRate := retainedRate year
    paidRate ≠ 10 ∧ paidRate = 5 := by simp [retainedRate, h]

/-- Non-final credit year, prior earnings in multiples of 40 NTD to avoid rounding. -/
def filmLimit (regular units rate : Nat) := (regular + units*40*rate/100) / 2

theorem credit_cap_drift (regular units : Nat) :
    filmLimit regular units 10 = filmLimit regular units 5 + units := by
  unfold filmLimit; omega

/-- Compare A ∧ (B ∨ C) with (A ∧ B) ∨ C, including the separate fallback. -/
theorem late_correction (days amount total : Nat) :
    let timely := days ≤ 10
    let small := amount ≤ 80000
    let share := 10*amount ≤ 3*total
    let fallback := amount ≤ 60000
    ((timely ∧ small ∨ share ∨ fallback) ∧ ¬ (timely ∧ (small ∨ share) ∨ fallback)) ↔
      10 < days ∧ 60000 < amount ∧ share := by dsimp; omega

def saleRelief (income tax : Nat) : Prop := income ≤ 300000 ∨ tax ≤ 45000

theorem sale_relief_inversion :
    saleRelief 300000 (300000*45/100) ∧ ¬saleRelief 300100 (300100*15/100) ∧
      300000*45/100 > 300100*15/100 := by unfold saleRelief; omega

/-- Tenths of a dollar on the reduced schedule only (up to $20,000). -/
def marketFine (x : Nat) := if x ≤ 3000 then 0 else if x ≤ 6000 then 2*x else 5*x
def futuresFine (x : Nat) := if x ≤ 3000 then 0 else if x ≤ 6000 then 20*x else 50*x

theorem fine_multiplier (x : Nat) (_ : x ≤ 20000) : futuresFine x = 10*marketFine x := by
  unfold futuresFine marketFine; split_ifs <;> omega

theorem futures_jump : futuresFine 6001 - futuresFine 6000 = 180050 := by decide +kernel

end TaiwanLaw.Tax
