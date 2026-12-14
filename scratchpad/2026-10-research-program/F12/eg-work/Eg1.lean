import F12.Cert

namespace F12

open Finset WeylTop

/-- `T sin(cπ/m) ≥ c π/20 · (1 - 68/m) - tiny`, the shape of (N3) -/
theorem T_sin_ge {m T c : ℝ} (hm : 16777215 ≤ m) (hT : (m - 68) / 20 ≤ T) (hc0 : 0 < c)
    (hc : c ≤ 9) :
    T * (c * Real.pi / m) * (1 - 1 / 10 ^ 10) ≤ T * Real.sin (c * Real.pi / m)
      ∧ c * Real.pi / 20 * (1 - 68 / m) ≤ T * (c * Real.pi / m) := by
  have hpi1 := Real.pi_gt_d4
  have hpi2 := Real.pi_lt_d4
  have hm0 : (0 : ℝ) < m := by linarith
  have hx : 0 < c * Real.pi / m := by positivity
  have hs := Real.sin_gt_sub_cube hx
  have hxs : c * Real.pi / m ≤ 1 / 100000 := by
    rw [div_le_iff₀ hm0]; nlinarith
  have hsq : (c * Real.pi / m) ^ 2 ≤ (1 / 100000) ^ 2 := by gcongr
  have hT0 : (0 : ℝ) ≤ T := by
    have : (0 : ℝ) ≤ (m - 68) / 20 := by
      apply div_nonneg _ (by norm_num); linarith
    linarith
  constructor
  · have h1 : c * Real.pi / m * (1 - 1 / 10 ^ 10) ≤ Real.sin (c * Real.pi / m) := by
      have : (c * Real.pi / m) ^ 3 = c * Real.pi / m * (c * Real.pi / m) ^ 2 := by ring
      have h2 : c * Real.pi / m * (c * Real.pi / m) ^ 2 ≤ c * Real.pi / m * (1 / 100000) ^ 2 :=
        mul_le_mul_of_nonneg_left hsq hx.le
      nlinarith
    calc T * (c * Real.pi / m) * (1 - 1 / 10 ^ 10) = T * (c * Real.pi / m * (1 - 1 / 10 ^ 10)) := by
          ring
      _ ≤ T * Real.sin (c * Real.pi / m) := mul_le_mul_of_nonneg_left h1 hT0
  · have h1 : (m - 68) / 20 * (c * Real.pi / m) ≤ T * (c * Real.pi / m) := by gcongr
    have h2 : (m - 68) / 20 * (c * Real.pi / m) = c * Real.pi / 20 * (1 - 68 / m) := by
      field_simp
    linarith

/-- (N3), the residues `|τ| ≥ 9` -/
theorem kern_ge9 {m T a : ℝ} (hm : 16777215 ≤ m) (hT : (m - 68) / 20 ≤ T) (ha9 : 9 ≤ a)
    (ha : 2 * a ≤ m) :
    (|Real.sin (Real.pi * T * (a / m))| / |Real.sin (Real.pi * (a / m))|) ^ 2
      ≤ 6 / 10 * T ^ 2 := by
  have hpi1 := Real.pi_gt_d4
  have hpi2 := Real.pi_lt_d4
  have hm0 : (0 : ℝ) < m := by linarith
  obtain ⟨h1, h2⟩ := T_sin_ge hm hT (by norm_num : (0 : ℝ) < 9) le_rfl
  have h3 : 68 / m ≤ 1 / 100000 := by rw [div_le_iff₀ hm0]; linarith
  have hT0 : (0 : ℝ) ≤ T := by
    have : (0 : ℝ) ≤ (m - 68) / 20 := by
      apply div_nonneg _ (by norm_num); linarith
    linarith
  have h13 : 13 / 10 ≤ T * Real.sin (9 * Real.pi / m) := by nlinarith
  have hs9 : Real.sin (9 * Real.pi / m) ≤ Real.sin (Real.pi * (a / m)) := by
    apply Real.sin_le_sin_of_le_of_le_pi_div_two
    · have : 0 ≤ 9 * Real.pi / m := by positivity
      linarith
    · rw [mul_div_assoc', div_le_iff₀ hm0]; nlinarith
    · rw [mul_div_assoc', div_le_div_iff_of_pos_right hm0]; nlinarith
  have hsa : 0 < Real.sin (Real.pi * (a / m)) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · have : 0 < a := by linarith
      positivity
    · rw [mul_div_assoc', div_lt_iff₀ hm0]; nlinarith
  rw [abs_of_pos hsa]
  have hnum : |Real.sin (Real.pi * T * (a / m))| ≤ 1 := Real.abs_sin_le_one _
  have hTs : T * Real.sin (9 * Real.pi / m) ≤ T * Real.sin (Real.pi * (a / m)) :=
    mul_le_mul_of_nonneg_left hs9 hT0
  have hq : |Real.sin (Real.pi * T * (a / m))| / Real.sin (Real.pi * (a / m)) ≤ T * (10 / 13) := by
    rw [div_le_iff₀ hsa]; nlinarith
  have hq0 : 0 ≤ |Real.sin (Real.pi * T * (a / m))| / Real.sin (Real.pi * (a / m)) := by positivity
  calc _ ≤ (T * (10 / 13)) ^ 2 := pow_le_pow_left₀ hq0 hq 2
    _ ≤ 6 / 10 * T ^ 2 := by nlinarith [sq_nonneg T]

/-- `cos(π/10) ≤ 0.96` (Probe2) -/
theorem cos_pi_div_ten_le : Real.cos (Real.pi / 10) ≤ 96 / 100 := by
  have hpi1 := Real.pi_gt_d4
  have hpi2 := Real.pi_lt_d4
  have hpos : (0 : ℝ) < Real.pi / 10 := by positivity
  have hx : |Real.pi / 10| ≤ 1 := by
    rw [abs_of_pos hpos]; linarith
  have h := (abs_le.1 (Real.cos_bound hx)).2
  rw [abs_of_pos hpos] at h
  have hx1 : (0.31415 : ℝ) ≤ Real.pi / 10 := by linarith
  have hx2 : Real.pi / 10 ≤ 0.31416 := by linarith
  have hsq : (0.31415 : ℝ) ^ 2 ≤ (Real.pi / 10) ^ 2 := by gcongr
  have h4 : (Real.pi / 10) ^ 4 ≤ (0.31416 : ℝ) ^ 4 := by gcongr
  norm_num at hsq h4
  linarith

/-- (N3), the residues `|τ| = 8` -/
theorem kern_eq8 {m T : ℝ} (hm : 16777215 ≤ m) (hT : (m - 68) / 20 ≤ T) (hT' : T ≤ m / 20) :
    (|Real.sin (Real.pi * T * (8 / m))| / |Real.sin (Real.pi * (8 / m))|) ^ 2
      ≤ 6 / 10 * T ^ 2 := by
  have hpi1 := Real.pi_gt_d4
  have hpi2 := Real.pi_lt_d4
  have hm0 : (0 : ℝ) < m := by linarith
  obtain ⟨h1, h2⟩ := T_sin_ge hm hT (by norm_num : (0 : ℝ) < 8) (by norm_num)
  have h3 : 68 / m ≤ 1 / 100000 := by rw [div_le_iff₀ hm0]; linarith
  have hT0 : (0 : ℝ) ≤ T := by
    have : (0 : ℝ) ≤ (m - 68) / 20 := by
      apply div_nonneg _ (by norm_num); linarith
    linarith
  have h125 : 125 / 100 ≤ T * Real.sin (8 * Real.pi / m) := by nlinarith
  have e8 : Real.pi * (8 / m) = 8 * Real.pi / m := by ring
  have hsa : 0 < Real.sin (Real.pi * (8 / m)) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · positivity
    · rw [mul_div_assoc', div_lt_iff₀ hm0]; nlinarith
  rw [abs_of_pos hsa]
  -- the numerator
  have hy0 : 0 ≤ Real.pi * T * (8 / m) := by positivity
  have hy1 : Real.pi * T * (8 / m) ≤ 2 * Real.pi / 5 := by
    have : T * (8 / m) ≤ 2 / 5 := by
      rw [mul_div_assoc', div_le_iff₀ hm0]; linarith [(le_div_iff₀ (by norm_num : (0:ℝ) < 20)).1 hT']
    calc Real.pi * T * (8 / m) = Real.pi * (T * (8 / m)) := by ring
      _ ≤ Real.pi * (2 / 5) := by gcongr
      _ = 2 * Real.pi / 5 := by ring
  have hsin : Real.sin (Real.pi * T * (8 / m)) ≤ 96 / 100 := by
    have hmono : Real.sin (Real.pi * T * (8 / m)) ≤ Real.sin (2 * Real.pi / 5) := by
      apply Real.sin_le_sin_of_le_of_le_pi_div_two
      · linarith
      · linarith
      · exact hy1
    have hc : Real.sin (2 * Real.pi / 5) = Real.cos (Real.pi / 10) := by
      rw [← Real.cos_pi_div_two_sub]; congr 1; ring
    linarith [cos_pi_div_ten_le]
  have hsin0 : 0 ≤ Real.sin (Real.pi * T * (8 / m)) :=
    Real.sin_nonneg_of_nonneg_of_le_pi hy0 (by linarith)
  rw [abs_of_nonneg hsin0]
  have hq : Real.sin (Real.pi * T * (8 / m)) / Real.sin (Real.pi * (8 / m)) ≤ T * (768 / 1000) := by
    rw [div_le_iff₀ hsa, e8]; nlinarith
  have hq0 : 0 ≤ Real.sin (Real.pi * T * (8 / m)) / Real.sin (Real.pi * (8 / m)) := by positivity
  calc _ ≤ (T * (768 / 1000)) ^ 2 := pow_le_pow_left₀ hq0 hq 2
    _ ≤ 6 / 10 * T ^ 2 := by nlinarith [sq_nonneg T]

end F12
