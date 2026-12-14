import F12B.Defs

/-!
# F12B.Scale: the numeral `10^(10^9)` and the logarithmic scale (BLUEPRINT-F12B §3)

No power with a large exponent is ever evaluated: the facts below are the only ones about the
numeral that the proof uses.
-/

namespace F12B

open Finset

/-- `2^(Λ-1) ≤ m < 2^Λ` -/
theorem LL_spec {m : ℕ} (hm : 1 ≤ m) : 2 ^ (LL m - 1) ≤ m ∧ m < 2 ^ LL m := by
  sorry

theorem LL_mono {m m' : ℕ} (h : m ≤ m') : LL m ≤ LL m' := by
  sorry

theorem LL_cube (m : ℕ) : LL (m ^ 3) ≤ 3 * LL m := by
  sorry

/-- the harmonic sum: `Σ_{j=1}^{n} 1/j ≤ ⌊log₂ n⌋ + 1` -/
theorem harm_le (n : ℕ) : ∑ j ∈ Icc 1 n, (1 : ℝ) / j ≤ LL n := by
  sorry

/-- from the numeral to the scale: `10^(10^9) ≥ 8^(10^9) = 2^(3·10^9)` -/
theorem LL_large {m : ℕ} (h : 10 ^ (10 ^ 9) ≤ m) : 3 * 10 ^ 9 ≤ LL m := by
  sorry

/-- the dyadic inequality: `x^K ≤ 2^(x-1)` for `x ≥ 3·10^9`, `K = 8·10^6` -/
theorem dyadic_pow {x : ℕ} (hx : 3 * 10 ^ 9 ≤ x) : x ^ 8000000 ≤ 2 ^ (x - 1) := by
  sorry

/-- **the scale**: `T^(2·10^6) ≤ m` -/
theorem scale_pow {m : ℕ} (h : 10 ^ (10 ^ 9) ≤ m) : Tsc m ^ 2000000 ≤ m := by
  sorry

/-- every logarithmic factor of the proof is below `T` -/
theorem Tsc_large {m : ℕ} (h : 10 ^ (10 ^ 9) ≤ m) :
    10 ^ 36 ≤ Tsc m ∧ 400000 * LL m ^ 3 ≤ Tsc m := by
  sorry

end F12B
