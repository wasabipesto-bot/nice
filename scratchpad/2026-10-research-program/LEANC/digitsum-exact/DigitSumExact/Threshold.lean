import DigitSumExact.Defs

/-!
# The threshold B₀(d) (BLUEPRINT §3.16 `Threshold`; PROOF Lemma 7.4 (a), (b))
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- Lemma 7.4 (a): `φ_g(x) = x − 3g·ln(x + 4)` is strictly increasing on `[3g − 4, ∞)` -/
theorem phi_g_strictMono {g x y : ℝ} (hg : 10 ≤ g) (hx : 3 * g - 4 ≤ x) (hxy : x < y) :
    x - 3 * g * Real.log (x + 4) < y - 3 * g * Real.log (y + 4) := sorry

/-- F1: `x0 g` is the unique zero of `φ_g` on `(3g − 4, ∞)` -/
theorem x0_spec (g : ℝ) (hg : 10 ≤ g) : 3 * g - 4 < x0 g ∧ x0 g - 3 * g * Real.log (x0 g + 4) = 0 ∧
    ∀ y : ℝ, 3 * g - 4 < y → y - 3 * g * Real.log (y + 4) = 0 → y = x0 g := sorry

/-- Lemma 7.4 (a): `x₀(g) > 151` -/
theorem x0_gt (g : ℝ) (hg : 10 ≤ g) : 151 < x0 g := sorry

/-- F2: the usable form of `b ≥ B₀(d)` -/
theorem B0_le_iff (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : 2 ≤ b) : B0 d ≤ b ↔
    ((3 * (gE d : ℝ) - 4 < Real.log b ∧ 3 * (gE d : ℝ) * Real.log (Real.log b + 4) ≤ Real.log b) ∧
      2 ^ (2 * expA d + expC d + 4) ≤ b ∧ (40 : ℝ) ≤ Real.log b) := sorry

/-- Lemma 7.4 (b): (K) `G^{3g} ≤ b` with `G = ln b + 4`; `ln b > 151`, `2^151 ≤ b`; `L ≥ 2a + c + 4` -/
theorem K_of_B0 {d b : ℕ} (hd : 2 ≤ d) (hb : B0 d ≤ b) :
    (Real.log b + 4) ^ (3 * gE d) ≤ (b : ℝ) ∧ 151 < Real.log b ∧ 2 ^ 151 ≤ b ∧
      2 ^ (2 * expA d + expC d + 4) ≤ b := sorry

end DigitSum
