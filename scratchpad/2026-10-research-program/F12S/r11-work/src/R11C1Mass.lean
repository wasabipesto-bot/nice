import R11Defs

/-!
# Round 11, leg L8 (C1m `tri_mass`), builder 4

First action (design Amendment 1, A.2): `l8_majorant`, the constant of C1m's bound for the perturbed weight,
`3/2 + C(16, 8)/4⁸ < 1.698 = 2·0.849`, in exact rationals.
-/

namespace F12S.R11

/-- C1m's constant: the mean of the majorant of the perturbed weight, `3/2 + C(16, 8)/4⁸ = 1.696381… < 1.698` -/
theorem l8_majorant : (3 / 2 : ℚ) + (Nat.choose 16 8 : ℚ) / 4 ^ 8 < 1698 / 1000 := by
  have h : Nat.choose 16 8 = 12870 := by decide
  rw [h]
  norm_num

end F12S.R11
