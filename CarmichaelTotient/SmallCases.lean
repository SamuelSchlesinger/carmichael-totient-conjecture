import CarmichaelTotient.Basic
import Mathlib.Tactic.IntervalCases

namespace CarmichaelTotient

theorem not_hasUniquePositiveTotientPreimage_le_two {n : Nat} (hn : n ≤ 2) :
    ¬ HasUniquePositiveTotientPreimage n := by
  interval_cases n
  · exact not_hasUniquePositiveTotientPreimage_zero
  · exact not_hasUniquePositiveTotientPreimage_one
  · exact not_hasUniquePositiveTotientPreimage_two

end CarmichaelTotient
