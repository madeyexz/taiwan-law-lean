import Federal.Rules
open Lean Federal

def main : IO Unit := do
  let series := [120, 240].map fun cutoff => (List.range 301).map fun minutes =>
    [compensation 600 cutoff minutes, chartReading 600 cutoff minutes]
  IO.println (toJson series).compress
