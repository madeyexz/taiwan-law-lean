import Federal.Scan

/-! Partial readings of the 2026-12-10 eCFR. Case assumptions and source paragraphs
are in data/federal. A model does not decide which provision governs a person. -/
namespace Federal

-- 14 CFR 250.5, 250.9. One offered alternative. Whole minutes and whole dollars.
def compensation (fare cutoff delay : Nat) : Nat :=
  if delay ≤ 60 then 0 else if delay < cutoff then min (2*fare) 1075 else min (4*fare) 2150

/-- A literal reading of the chart's “Over”, giving the first hour to the zero row. -/
def chartReading (fare cutoff delay : Nat) : Nat :=
  if delay ≤ 60 then 0 else if delay ≤ cutoff then min (2*fare) 1075 else min (4*fare) 2150

theorem one_minute : compensation 600 120 119 = 1075 ∧ compensation 600 120 120 = 2150 := by
  decide +kernel

theorem capped_jump (fare cutoff : Nat) (h : cutoff > 61) :
    compensation fare cutoff cutoff = 2 * compensation fare cutoff (cutoff-1) := by
  unfold compensation
  (repeat' split) <;> omega

theorem endpoint_only (fare cutoff delay : Nat) (h : 60 < cutoff) (p : 0 < fare) :
    compensation fare cutoff delay ≠ chartReading fare cutoff delay ↔ delay = cutoff := by
  unfold compensation chartReading
  (repeat' split) <;> omega

theorem foreign_endpoint : compensation 600 240 240 = 2150 ∧ chartReading 600 240 240 = 1075 := by
  decide +kernel

-- 46 CFR 116.820(d). Length input in mm. Isolate the cutoff from width rounding.
def aisleWidth (lengthMM cutoffMicrons : Nat) :=
  if lengthMM * scale .mm ≤ cutoffMicrons then 610 else 760

theorem aisle_band (mm : Nat) :
    aisleWidth mm (380 * scale .cm) ≠ aisleWidth mm (15 * scale .foot) ↔
    3800 < mm ∧ mm ≤ 4572 := by
  simp only [aisleWidth, scale]
  by_cases h : mm * 1000 ≤ 380 * 10000 <;>
    by_cases k : mm * 1000 ≤ 15 * 304800 <;> simp [h, k] <;> omega

theorem aisle_example : aisleWidth 4000 (380 * scale .cm) = 760 ∧
    aisleWidth 4000 (15 * scale .foot) = 610 := by decide +kernel

-- 29 CFR 1910.28(b)(13). Distance in micrometers.
theorem roof_band (d : Nat) :
    (160 * scale .cm ≤ d ∧ d < 6 * scale .foot) ↔ 1600000 ≤ d ∧ d < 1828800 := by
  simp only [scale]

-- 7 CFR 52.3755(b); 40 CFR 86.159-00 and 86.159-08; 16 CFR 1243.5.
theorem sieve_ratio : 100 * (8 * scale .inch) = 1016 * (20 * scale .mm) ∧
    100 * (12 * scale .inch) = 1016 * (30 * scale .mm) := by decide +kernel

theorem test_distance : 8 * scale .mile = 12874752 * scale .mm ∧
    8 * scale .mile > 1290 * scale .m + 11 * scale .km := by decide +kernel

theorem seam_intervals : 61 * scale .cm / (12 * scale .inch) = 2 ∧
    61 * scale .cm / (15 * scale .cm) = 4 := by decide +kernel

-- 47 CFR 90.621. Steps before applying any limit on protection.
def steps (excess step : Nat) := (excess + step - 1) / step

theorem fcc_steps : steps (61 * scale .m) (30500 * scale .m) = 1 ∧
    steps (61 * scale .m) (100 * scale .foot) = 3 := by decide +kernel

-- 14 CFR 21.183(a), 91.203(a)-(b). Ordinary domestic case without special authorization.
structure Aircraft where
  newUnderProductionCertificate : Bool
  airworthinessOnBoard : Bool
  registrationOnBoard : Bool
  displayed : Bool

def papers (a : Aircraft) := a.airworthinessOnBoard && a.registrationOnBoard

theorem documents_missing : ∃ a : Aircraft, a.newUnderProductionCertificate ∧ ¬ papers a := by
  exact ⟨⟨true, false, true, false⟩, by decide +kernel⟩

theorem display_separate : ∃ a : Aircraft, papers a ∧ ¬ a.displayed := by
  exact ⟨⟨true, true, true, false⟩, by decide +kernel⟩

-- 14 CFR 107.51(b). Level ground, one structure. All distances in feet.
def altitude (height radius top : Nat) : Prop :=
  height ≤ 400 ∨ (radius ≤ 400 ∧ height ≤ top + 400)

theorem altitude_iff (height radius top : Nat) : altitude height radius top ↔
    height ≤ (if radius ≤ 400 then top + 400 else 400) := by
  unfold altitude; split <;> omega

theorem radius_step : altitude 600 400 200 ∧ ¬ altitude 600 401 200 := by
  unfold altitude; decide +kernel

-- 14 CFR 107.51(a). Tenths of a statute mile per hour, 1852 m per nautical mile.
theorem speed_band (tenths : Nat) :
    (1000 < tenths ∧ tenths * scale .mile ≤ 10 * 87 * 1852 * scale .m) ↔ tenths = 1001 := by
  simp only [scale]; omega

-- 29 CFR 778.104 and 778.110. Subtraction on Nat clips at zero.
def overtime (hours : Nat) := hours - 40

theorem pooling_loss (a b : Nat) : overtime a + overtime b > a + b - 80 ↔
    (a < 40 ∧ 40 < b) ∨ (b < 40 ∧ 40 < a) := by
  unfold overtime; omega

theorem overtime_example : overtime 30 + overtime 50 = 10 ∧ 30 + 50 - 80 = 0 := by decide +kernel

/-- The two examples divide evenly in cents. No payroll rounding rule is assumed. -/
def pay46 (bonusCents : Nat) :=
  let straight := 46 * 1200 + bonusCents
  straight + (straight / 46) * overtime 46 / 2

theorem bonus_premium : pay46 0 = 58800 ∧ pay46 4600 = 63700 := by decide +kernel

-- 29 CFR 825.110(a), ordinary service test.
def eligible (months hours nearby : Nat) : Prop := 12 ≤ months ∧ 1250 ≤ hours ∧ 50 ≤ nearby

theorem leave_threshold (months hours : Nat) :
    (¬ eligible months hours 49 ∧ eligible months hours 50) ↔ 12 ≤ months ∧ 1250 ≤ hours := by
  unfold eligible; omega

-- 21 CFR 101.9(c)(1), tenths of a calorie per serving.
theorem zero_label : 49 < 5 * 10 ∧ 10 * 49 = 490 ∧
    ∀ tenths : Nat, tenths < 5 * 10 → 10 * tenths ≤ 490 := by
  refine ⟨by decide, by decide, ?_⟩
  intro tenths h; omega

-- 12 CFR 3.10(a)(1)(i)-(iii), basis points.
def riskRatios (common tierOne total : Nat) : Prop := 450 ≤ common ∧ 600 ≤ tierOne ∧ 800 ≤ total

theorem capital_shortfall : ¬ riskRatios 449 600 800 ∧ riskRatios 450 600 800 := by
  unfold riskRatios; decide +kernel

-- 17 CFR 249.310(b),(d), annual reports, nominal calendar days from fiscal year end.
inductive Filer where | largeAccelerated | accelerated | other

def due : Filer → Nat
  | .largeAccelerated => 60
  | .accelerated => 75
  | .other => 90

theorem schedule_deadline : due .largeAccelerated + 30 = due .other ∧
    due .largeAccelerated < due .accelerated ∧ due .accelerated < due .other := by decide +kernel

-- 16 CFR 312.2, age in completed years.
theorem age_boundary (age : Nat) : (age < 13 ∧ ¬ age + 1 < 13) ↔ age = 12 := by omega

end Federal
