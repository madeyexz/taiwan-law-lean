import Federal.Scan
open Lean Federal

def reading (s unit : String) : Option Reading := do
  let u ← match unit with
    | "mm" => some LengthUnit.mm
    | "cm" => some .cm
    | "m" => some .m
    | "km" => some .km
    | "inch" => some .inch
    | "foot" => some .foot
    | "yard" => some .yard
    | "mile" => some .mile
    | _ => none
  match s.splitOn "." with
  | [n] => return ⟨← n.toNat?, 0, u⟩
  | [n, f] => return ⟨← (n ++ f).toNat?, f.length, u⟩
  | _ => none

def main : IO Unit := do
  let stdin ← IO.getStdin
  let mut index : Std.HashMap (String × String) Bool := ∅
  let mut refs := Array.replicate 51 0
  let mut pairs := Array.replicate 51 0
  repeat
    let line ← stdin.getLine
    if line.isEmpty then break
    let fields := (line.dropEnd 1).toString.splitOn "\t"
    match fields with
    | [t, key, reserved] =>
      -- Duplicate section numbers can occur. Any populated entry wins.
      index := index.insert (t,key) (!reserved.isEmpty && index.getD (t,key) true)
    | ["ref", t, src, title, dest, quote] =>
      refs := refs.modify t.toNat! (· + 1)
      let status := index[(title, dest)]?
      if status == some false then continue
      IO.println (Json.mkObj [("title", toJson t.toNat!), ("src", toJson src),
        ("kind", toJson (if status.isSome then "reserved" else "missing")),
        ("target", toJson title.toNat!), ("dest", toJson dest), ("quote", toJson quote)]).compress
    | ["length", t, src, a, u, b, v, quote] =>
      pairs := pairs.modify t.toNat! (· + 1)
      let some x := reading a u | throw (IO.userError line)
      let some y := reading b v | throw (IO.userError line)
      if discrepant x y then
        IO.println (Json.mkObj [("title", toJson t.toNat!), ("src", toJson src),
          ("kind", toJson "length"), ("a", toJson x), ("b", toJson y),
          ("quote", toJson quote)]).compress
    | _ => throw (IO.userError line)
  IO.println (Json.mkObj [("refs", toJson refs), ("pairs", toJson pairs)]).compress
