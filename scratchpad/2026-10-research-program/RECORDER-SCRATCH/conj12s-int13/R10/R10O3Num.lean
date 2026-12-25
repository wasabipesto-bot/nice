import R10O3U

/-!
# Round 10, leg L14, part 8 (`R10O3Num`): the scalar inequalities of FB §5 (exact, with Mathlib's π bounds)
-/

namespace F12S.R10

open Real

/-- `R·b/T² ≤ .17825` from `R ≥ 4000`, `R² < b`, `10b < 267T` (so `2b√m/T² ≤ .3565`) -/
lemma o3_num_med {R b T : ℝ} (hR : 4000 ≤ R) (hb : R ^ 2 < b) (hT : 10 * b < 267 * T) (hT0 : 0 < T) :
    R * b / T ^ 2 ≤ 0.17825 := by
  have hb0 : 0 < b := by nlinarith
  have h1 : 100 * b ^ 2 < 71289 * T ^ 2 := by nlinarith
  have h2 : 4000 * R ≤ b := by nlinarith
  have h3 : R * b ≤ b ^ 2 / 4000 := by
    rw [le_div_iff₀ (by norm_num)]; nlinarith
  rw [div_le_iff₀ (by positivity)]
  nlinarith

lemma o3_num_sin {y : ℝ} (hy0 : 0 < y) (hy1 : y ≤ 1 / 1000) : (1 - 1 / 10 ^ 6) * y ≤ Real.sin y := by
  have h := Real.sin_gt_sub_cube hy0
  have : y ^ 3 / 6 ≤ y / 10 ^ 6 := by
    rw [div_le_div_iff₀ (by norm_num) (by norm_num)]
    have : y ^ 2 ≤ 1 / 10 ^ 6 := by nlinarith
    nlinarith
  nlinarith

/-- the median step: `|τ| ≥ 17` makes `T·|sin(πτ/m)| ≥ 2` -/
lemma o3_num_tau {T m b τ : ℝ} (hm : 16000000 ≤ m) (hmb : m < b) (hT : 10 * b < 267 * T)
    (hτ1 : 17 ≤ |τ|) (hτ2 : |τ| ≤ 121) : 2 ≤ T * |Real.sin (π * (τ / m))| := by
  have hpi1 := Real.pi_gt_d6
  have hpi2 := Real.pi_lt_d6
  have hm0 : 0 < m := by linarith
  set y := π * |τ| / m with hy
  have hy0 : 0 < y := by rw [hy]; have : 0 < |τ| := by linarith
                         positivity
  have hy1 : y ≤ 1 / 1000 := by
    rw [hy, div_le_iff₀ hm0]; nlinarith
  have hs := o3_num_sin hy0 hy1
  have hsy : 0 < Real.sin y := by nlinarith
  have habs : |Real.sin (π * (τ / m))| = Real.sin y := by
    rcases le_or_gt 0 τ with h | h
    · rw [show π * (τ / m) = y by rw [hy, abs_of_nonneg h]; ring, abs_of_pos hsy]
    · rw [show π * (τ / m) = -y by rw [hy, abs_of_neg h]; ring, Real.sin_neg, abs_neg, abs_of_pos hsy]
  rw [habs]
  have hTy : 2.0002 ≤ T * y := by
    rw [hy]
    have hT0 : 0 < T := by nlinarith
    have : T * (π * |τ| / m) = (T / m) * (π * |τ|) := by ring
    rw [this]
    have hTm : 10 / 267 ≤ T / m := by
      rw [div_le_div_iff₀ (by norm_num) hm0]; nlinarith
    have hpt : 17 * 3.141592 ≤ π * |τ| := by nlinarith
    have := mul_le_mul hTm hpt (by norm_num) (by positivity)
    nlinarith
  have hT0 : 0 < T := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_left hs hT0.le]

/-- the separation bound: `T·sin(181π/m) ≥ 21.29` -/
lemma o3_num_D {T m b : ℝ} (hm : 16000000 ≤ m) (hmb : m < b) (hT : 10 * b < 267 * T) :
    21.29 ≤ T * Real.sin (π * 181 / m) := by
  have hpi1 := Real.pi_gt_d6
  have hpi2 := Real.pi_lt_d6
  have hm0 : 0 < m := by linarith
  set y := π * 181 / m with hy
  have hy0 : 0 < y := by positivity
  have hy1 : y ≤ 1 / 1000 := by rw [hy, div_le_iff₀ hm0]; nlinarith
  have hs := o3_num_sin hy0 hy1
  have hT0 : 0 < T := by nlinarith
  have hTy : 21.296 ≤ T * y := by
    rw [hy]
    have : T * (π * 181 / m) = (T / m) * (π * 181) := by ring
    rw [this]
    have hTm : 10 / 267 ≤ T / m := by
      rw [div_le_div_iff₀ (by norm_num) hm0]; nlinarith
    have hp : 3.141592 * 181 ≤ π * 181 := by linarith
    have := mul_le_mul hTm hp (by norm_num) (by positivity)
    nlinarith
  nlinarith [mul_le_mul_of_nonneg_left hs hT0.le]

lemma o3_inv_sqrt2 : 1 / √2 ≤ 0.70711 := by
  have h : (1.41421 : ℝ) ≤ √2 := by
    rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  rw [div_le_iff₀ (by positivity)]; nlinarith

/-- the final comparison of FB §5 -/
lemma o3_num_final {V0 Vm Q F2 D cm b T : ℝ} (hD0 : 0 ≤ D) (hD : D ≤ 0.00221) (hcm : cm ≤ 0.2124)
    (hb : 16000000 ≤ b) (hT : 100000 ≤ T) (hQ0 : 0 ≤ Q) (hQ : Q ≤ 0.17825) (hF2 : F2 ≤ 1 / 2 + 1 / b)
    (hF20 : 0 ≤ F2)
    (hV0 : 2 / π - D * 1.29 - 2 / π / 69 ≤ V0) (hVm0 : 0 ≤ Vm) (hVm : Vm ≤ cm + D * 1.29 + 2 / π / 69)
    (hmain : V0 / 2 ≤ (1 + 1 / √2) / 2 * 1.29 * Q + F2 * Vm + 15 * (16 / T ^ 2) + 8 / b ^ 3) : False := by
  have hpi1 := Real.pi_gt_d6
  have hpi2 := Real.pi_lt_d6
  have h2pi : 0.6366196 ≤ 2 / π := by rw [le_div_iff₀ (by positivity)]; nlinarith
  have h2pi' : 2 / π ≤ 0.6366200 := by rw [div_le_iff₀ (by positivity)]; nlinarith
  have hs2 := o3_inv_sqrt2
  have hb' : 1 / b ≤ 1 / 16000000 := one_div_le_one_div_of_le (by norm_num) hb
  have hT' : 16 / T ^ 2 ≤ 16 / 10 ^ 10 := by
    apply div_le_div_of_nonneg_left (by norm_num) (by norm_num); nlinarith
  have hb3 : 8 / b ^ 3 ≤ 8 / 16000000 ^ 3 := by
    apply div_le_div_of_nonneg_left (by norm_num) (by norm_num)
    exact pow_le_pow_left₀ (by norm_num) hb 3
  have hVm' : Vm ≤ 0.22450 := by nlinarith
  have hF2' : F2 * Vm ≤ (1 / 2 + 1 / 16000000) * 0.22450 := by
    apply mul_le_mul (by linarith) hVm' hVm0 (by norm_num)
  have hQ' : (1 + 1 / √2) / 2 * 1.29 * Q ≤ (1 + 0.70711) / 2 * 1.29 * 0.17825 := by
    have : 0 ≤ 1 / √2 := by positivity
    apply mul_le_mul _ hQ hQ0 (by norm_num)
    apply mul_le_mul_of_nonneg_right _ (by norm_num)
    linarith
  nlinarith

end F12S.R10
