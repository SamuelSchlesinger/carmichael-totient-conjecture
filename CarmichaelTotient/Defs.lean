import Mathlib.Data.Nat.Totient

namespace CarmichaelTotient

/-- `n` has exactly one positive preimage under Euler's totient function. -/
def HasUniquePositiveTotientPreimage (n : Nat) : Prop :=
  ∃! m : Nat, 0 < m ∧ Nat.totient m = n

/-- `n` has at least two distinct positive preimages under Euler's totient function. -/
def HasAtLeastTwoPositiveTotientPreimages (n : Nat) : Prop :=
  ∃ a b : Nat,
    a ≠ b ∧ 0 < a ∧ 0 < b ∧ Nat.totient a = n ∧ Nat.totient b = n

end CarmichaelTotient
