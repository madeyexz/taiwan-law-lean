import TaiwanLaw.StatuteText

/-!
# Chinese numerals are read correctly

`zhNum` writes a number the way a statute does, and `cnNum` reads a numeral. The theorem says that
reading gives back the number, for every number below 10,000. The kernel checks all 10,000 cases,
1,000 at a time.
-/

namespace TaiwanLaw.Statutes

/-- Reading gives back the number for the 1,000 numbers from `s`. -/
def roundTrip (s : Nat) : Bool := (List.range' s 1000).all fun n => cnNum (zhNum n) == n

theorem roundTrip_0 : roundTrip 0 = true := by decide +kernel
theorem roundTrip_1 : roundTrip 1000 = true := by decide +kernel
theorem roundTrip_2 : roundTrip 2000 = true := by decide +kernel
theorem roundTrip_3 : roundTrip 3000 = true := by decide +kernel
theorem roundTrip_4 : roundTrip 4000 = true := by decide +kernel
theorem roundTrip_5 : roundTrip 5000 = true := by decide +kernel
theorem roundTrip_6 : roundTrip 6000 = true := by decide +kernel
theorem roundTrip_7 : roundTrip 7000 = true := by decide +kernel
theorem roundTrip_8 : roundTrip 8000 = true := by decide +kernel
theorem roundTrip_9 : roundTrip 9000 = true := by decide +kernel

theorem cnNum_zhNum_of {s n : Nat} (hs : roundTrip s = true) (a : s ≤ n) (b : n < s + 1000) :
    cnNum (zhNum n) = n := by
  have := List.all_eq_true.mp hs n (List.mem_range'_1.mpr ⟨a, b⟩)
  simpa using this

/-- Reading a numeral gives back the number that was written, for every number below 10,000. -/
theorem cnNum_zhNum (n : Nat) (h : n < 10000) : cnNum (zhNum n) = n := by
  by_cases c0 : n < 1000
  · exact cnNum_zhNum_of roundTrip_0 (by omega) (by omega)
  by_cases c1 : n < 2000
  · exact cnNum_zhNum_of roundTrip_1 (by omega) (by omega)
  by_cases c2 : n < 3000
  · exact cnNum_zhNum_of roundTrip_2 (by omega) (by omega)
  by_cases c3 : n < 4000
  · exact cnNum_zhNum_of roundTrip_3 (by omega) (by omega)
  by_cases c4 : n < 5000
  · exact cnNum_zhNum_of roundTrip_4 (by omega) (by omega)
  by_cases c5 : n < 6000
  · exact cnNum_zhNum_of roundTrip_5 (by omega) (by omega)
  by_cases c6 : n < 7000
  · exact cnNum_zhNum_of roundTrip_6 (by omega) (by omega)
  by_cases c7 : n < 8000
  · exact cnNum_zhNum_of roundTrip_7 (by omega) (by omega)
  by_cases c8 : n < 9000
  · exact cnNum_zhNum_of roundTrip_8 (by omega) (by omega)
  exact cnNum_zhNum_of roundTrip_9 (by omega) (by omega)

end TaiwanLaw.Statutes
