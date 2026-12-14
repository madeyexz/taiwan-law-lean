import Lean

namespace Federal

inductive LengthUnit where
  | mm | cm | m | km | inch | foot | yard | mile
  deriving Repr, Lean.ToJson

/-- International units, in micrometers. -/
def scale : LengthUnit → Nat
  | .mm => 1000
  | .cm => 10000
  | .m => 1000000
  | .km => 1000000000
  | .inch => 25400
  | .foot => 304800
  | .yard => 914400
  | .mile => 1609344000

structure Reading where
  digits : Nat
  places : Nat
  unit : LengthUnit
  deriving Lean.ToJson

def Reading.scaled (r : Reading) (places : Nat) := r.digits * scale r.unit * 10^places

/-- Clear both decimal denominators. Flag a ratio strictly greater than 1.10. -/
def discrepant (a b : Reading) : Bool :=
  let x := a.scaled b.places
  let y := b.scaled a.places
  10 * max x y > 11 * min x y

theorem discrepancy_iff (a b : Reading) : discrepant a b = true ↔
    10 * a.scaled b.places > 11 * b.scaled a.places ∨
    10 * b.scaled a.places > 11 * a.scaled b.places := by
  simp only [discrepant, decide_eq_true_eq]
  omega

example : !discrepant ⟨254, 2, .cm⟩ ⟨1, 0, .inch⟩ := by decide +kernel
example : !discrepant ⟨11, 0, .mm⟩ ⟨1, 0, .cm⟩ := by decide +kernel
example : discrepant ⟨1101, 2, .mm⟩ ⟨1, 0, .cm⟩ := by decide +kernel

end Federal
