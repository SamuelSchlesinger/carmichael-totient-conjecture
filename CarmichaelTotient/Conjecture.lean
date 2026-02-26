import CarmichaelTotient.Defs

namespace CarmichaelTotient

/--
**Carmichael's totient conjecture**:
no natural number has exactly one positive preimage under Euler's totient function.
-/
theorem carmichael_totient_conjecture :
    ∀ n : Nat, ¬ HasUniquePositiveTotientPreimage n := by
  intro n
  sorry

end CarmichaelTotient
