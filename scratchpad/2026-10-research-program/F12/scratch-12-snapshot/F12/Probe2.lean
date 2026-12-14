import Mathlib
import WeylTop

/-! Feasibility probes for the numerical lemmas of `Endgame` (not part of the library). -/

-- cos(π/10) ≤ 0.96 from `Real.cos_bound` and `3.1415 < π < 3.1416` (used in `dirichlet_big`, |τ| = 8)
example : Real.cos (Real.pi / 10) ≤ 96 / 100 := by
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

-- the polynomial inequality behind `rho_bound`, r = √m ≥ 4095
example (r : ℝ) (hr : 4095 ≤ r) : 1600 * (r ^ 2 + 1) * r ≤ 393 / 1000 * (r ^ 2 - 68) ^ 2 := by
  have ht : 0 ≤ r - 4095 := by linarith
  nlinarith [mul_nonneg ht ht, mul_nonneg (mul_nonneg ht ht) ht,
    mul_nonneg (mul_nonneg ht ht) (mul_nonneg ht ht)]

-- √m ≥ 4095 from m ≥ 2^24 - 1
example (m : ℕ) (hm : 16777215 ≤ m) : (4095 : ℝ) ≤ Real.sqrt (m : ℝ) := by
  rw [Real.le_sqrt (by norm_num) (by positivity)]
  have : (16777215 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
  norm_num
  linarith

-- sin x > x - x³/6 gives T·sin(9π/m) ≥ 1.3 (the shape used in `dirichlet_big`, |τ| ≥ 9)
example (m T : ℝ) (hm : 16777215 ≤ m) (hT : (m - 68) / 20 ≤ T) :
    13 / 10 ≤ T * Real.sin (9 * Real.pi / m) := by
  have hpi1 := Real.pi_gt_d4
  have hpi2 := Real.pi_lt_d4
  have hm0 : (0 : ℝ) < m := by linarith
  have hx : 0 < 9 * Real.pi / m := by positivity
  have hs := Real.sin_gt_sub_cube hx
  have hxs : 9 * Real.pi / m ≤ 1 / 100000 := by
    rw [div_le_iff₀ hm0]; nlinarith
  have hcube : (9 * Real.pi / m) ^ 3 ≤ 9 * Real.pi / m * (1 / 100000) ^ 2 := by
    have : (9 * Real.pi / m) ^ 3 = 9 * Real.pi / m * (9 * Real.pi / m) ^ 2 := by ring
    rw [this]
    gcongr
  have hT0 : (0 : ℝ) ≤ T := by linarith
  have hTm : 14 / 10 ≤ T * (9 * Real.pi / m) := by
    have h1 : (m - 68) / 20 * (9 * Real.pi / m) ≤ T * (9 * Real.pi / m) := by gcongr
    have h2 : (m - 68) / 20 * (9 * Real.pi / m) = 9 * Real.pi / 20 * (1 - 68 / m) := by
      field_simp
    have h3 : 68 / m ≤ 1 / 100000 := by
      rw [div_le_iff₀ hm0]; linarith
    nlinarith
  have h5 : T * (9 * Real.pi / m - (9 * Real.pi / m) ^ 3 / 6) ≤ T * Real.sin (9 * Real.pi / m) :=
    mul_le_mul_of_nonneg_left hs.le hT0
  have h6 : T * (9 * Real.pi / m) ^ 3 ≤ T * (9 * Real.pi / m * (1 / 100000) ^ 2) :=
    mul_le_mul_of_nonneg_left hcube hT0
  nlinarith [h5, h6, hTm]
