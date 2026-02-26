import CarmichaelTotient.Defs

namespace CarmichaelTotient

theorem hasAtLeastTwoPositiveTotientPreimages_one :
    HasAtLeastTwoPositiveTotientPreimages 1 := by
  refine ⟨1, 2, by decide, by decide, by decide, ?_, ?_⟩
  · simpa using Nat.totient_one
  · simpa using Nat.totient_two

theorem hasAtLeastTwoPositiveTotientPreimages_two :
    HasAtLeastTwoPositiveTotientPreimages 2 := by
  refine ⟨3, 4, by decide, by decide, by decide, ?_, ?_⟩
  · native_decide
  · native_decide

theorem not_hasUnique_of_hasAtLeastTwo {n : Nat}
    (h : HasAtLeastTwoPositiveTotientPreimages n) :
    ¬ HasUniquePositiveTotientPreimage n := by
  intro huniq
  rcases h with ⟨a, b, hab, haPos, hbPos, ha, hb⟩
  rcases huniq with ⟨m, hm, hmUnique⟩
  have hma : a = m := hmUnique a ⟨haPos, ha⟩
  have hmb : b = m := hmUnique b ⟨hbPos, hb⟩
  exact hab (hma.trans hmb.symm)

theorem not_hasUniquePositiveTotientPreimage_zero :
    ¬ HasUniquePositiveTotientPreimage 0 := by
  intro huniq
  rcases huniq with ⟨m, hm, _⟩
  exact (Nat.ne_of_gt (Nat.totient_pos.2 hm.1)) hm.2

theorem not_hasUniquePositiveTotientPreimage_one :
    ¬ HasUniquePositiveTotientPreimage 1 :=
  not_hasUnique_of_hasAtLeastTwo hasAtLeastTwoPositiveTotientPreimages_one

theorem not_hasUniquePositiveTotientPreimage_two :
    ¬ HasUniquePositiveTotientPreimage 2 :=
  not_hasUnique_of_hasAtLeastTwo hasAtLeastTwoPositiveTotientPreimages_two

end CarmichaelTotient
