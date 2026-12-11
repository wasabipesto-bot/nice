import WeylTop.Expo

/-!
# The exponent `g_d` (BLUEPRINT §2.10)

One home for `gE`, shared by the crude and the exact package. Nothing else of the core imports this
module: the core's statements do not use the exponents.
-/

open WeylTop

namespace DigitSum

/-- `g_d = 2e_d + f_d` -/
def gE (d : ℕ) : ℕ := 2 * expE d + expF d

end DigitSum
