import F12B.Defs

/-!
# F12B.Scale: the numeral `10^(10^9)` and the logarithmic scale (BLUEPRINT-F12B §3)

No power with a large exponent is ever evaluated.  Every fact about a power of ten is proved for
a variable exponent `e` and used at `e = 10^9` by application (`big_of_numeral`).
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

/-- from a power of ten to the scale, **for a variable exponent**: `10^e ≥ 8^e = 2^(3e)` -/
theorem LL_large_gen (e : ℕ) {m : ℕ} (h : 10 ^ e ≤ m) : 3 * e ≤ LL m := by
  sorry

/-- the dyadic inequality: `x^K ≤ 2^(x-1)` for `x ≥ 3·10^9`, `K = 8·10^6` -/
theorem dyadic_pow {x : ℕ} (hx : 3 * 10 ^ 9 ≤ x) : x ^ 8000000 ≤ 2 ^ (x - 1) := by
  sorry

/-- **the scale**, for a variable exponent `e ≥ 10^9` -/
theorem big_of_pow (e : ℕ) (he : 10 ^ 9 ≤ e) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : Big b := by
  sorry

/-- **the numeral enters here**, by instantiation only: the kernel refuses to evaluate
`10 ^ (10 ^ 9)`, so no tactic may rewrite, simplify or decide a goal that contains it -/
theorem big_of_numeral {b : ℕ} (hb : 10 ^ (10 ^ 9) + 1 ≤ b) : Big b :=
  big_of_pow (10 ^ 9) le_rfl hb

/-- every logarithmic factor of the proof is below `T` -/
theorem Big.T_large {b : ℕ} (h : Big b) :
    10 ^ 36 ≤ Tsc (b - 1) ∧ 400000 * LL (b - 1) ^ 3 ≤ Tsc (b - 1) := by
  sorry

theorem Big.large {b : ℕ} (h : Big b) : 10 ^ 36 ≤ b := by
  sorry

/-- powers of the scale up to `2·10^6` are below `m` -/
theorem Big.pow_le {b : ℕ} (h : Big b) {k : ℕ} (hk : k ≤ 2000000) : Tsc (b - 1) ^ k ≤ b - 1 := by
  sorry

end F12B
