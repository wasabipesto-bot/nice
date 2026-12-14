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

theorem TT_bounds {b : ℕ} (hb : BB ≤ b) : 20 * TT b + 50 ≤ b ∧ b ≤ 20 * TT b + 69 := by
  unfold BB at hb
  unfold TT
  omega

/-- the centred residue of `X` modulo `m` -/
theorem centred_res {m : ℕ} (hm : 0 < m) (X : ℤ) :
    ∃ τ q : ℤ, X = (m : ℤ) * q + τ ∧ 2 * |τ| ≤ (m : ℤ) := by
  have h1 := Int.emod_add_mul_ediv X (m : ℤ)
  have h2 := Int.emod_nonneg X (by omega : (m : ℤ) ≠ 0)
  have h3 := Int.emod_lt_of_pos X (by omega : (0 : ℤ) < m)
  by_cases h : 2 * (X % (m : ℤ)) ≤ m
  · refine ⟨X % m, X / m, by linarith, ?_⟩
    rw [abs_of_nonneg h2]; exact h
  · refine ⟨X % m - m, X / m + 1, by linarith, ?_⟩
    rw [abs_of_neg (by linarith)]; linarith

theorem dirichlet_big' {b x : ℕ} (hb : BB ≤ b)
    (hX : ∀ τ : ℤ, |τ| ≤ 7 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ (x : ℤ) ^ 3 - τ) :
    ‖∑ k ∈ range (TT b), ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2
      ≤ 6 / 10 * (TT b : ℝ) ^ 2 := by
  have hb' : 16777216 ≤ b := hb
  obtain ⟨hT1, hT2⟩ := TT_bounds hb
  have hn1 : 20 * TT b + 49 ≤ b - 1 := by omega
  have hn2 : b - 1 ≤ 20 * TT b + 68 := by omega
  have hn3 : 16777215 ≤ b - 1 := by omega
  generalize b - 1 = m at hX hn1 hn2 hn3 ⊢
  generalize TT b = T at hn1 hn2 ⊢
  have hmR : (16777215 : ℝ) ≤ m := by exact_mod_cast hn3
  have hm0 : (0 : ℝ) < m := by linarith
  have hT1R : ((m : ℝ) - 68) / 20 ≤ T := by
    have : (m : ℝ) ≤ 20 * T + 68 := by exact_mod_cast hn2
    rw [div_le_iff₀ (by norm_num)]; linarith
  have hT2R : (T : ℝ) ≤ m / 20 := by
    have : 20 * (T : ℝ) + 49 ≤ m := by exact_mod_cast hn1
    rw [le_div_iff₀ (by norm_num)]; linarith
  obtain ⟨τ, q, hXq, hτm⟩ := centred_res (by omega : 0 < m) ((x : ℤ) ^ 3)
  have hτ8 : 8 ≤ |τ| := by
    by_contra h
    exact hX τ (by omega) ⟨q, by rw [hXq]; ring⟩
  -- the summand depends on the residue only
  have hXR : (x : ℝ) ^ 3 = (m : ℝ) * q + τ := by exact_mod_cast hXq
  have hsum : ∀ k : ℕ, ee ((k : ℝ) * ((x : ℝ) ^ 3 / (m : ℝ))) = ee ((k : ℝ) * ((τ : ℝ) / m)) := by
    intro k
    have : (k : ℝ) * ((x : ℝ) ^ 3 / (m : ℝ)) = (k : ℝ) * ((τ : ℝ) / m) + (((k : ℤ) * q : ℤ) : ℝ) := by
      rw [hXR]; push_cast; field_simp; ring
    rw [this, ee_add, ee_intCast, mul_one]
  simp_rw [hsum]
  -- the modulus of the residue
  set a : ℝ := |(τ : ℝ)| with ha
  have ha8 : a = 8 ∨ 9 ≤ a := by
    rcases (show |τ| = 8 ∨ 9 ≤ |τ| by omega) with h | h
    · left; rw [ha, ← Int.cast_abs, h]; norm_num
    · right; rw [ha, ← Int.cast_abs]; exact_mod_cast h
  have ham : 2 * a ≤ m := by
    rw [ha, ← Int.cast_abs]; exact_mod_cast hτm
  have ha0 : 0 < a := by rcases ha8 with h | h <;> linarith
  have hsa : 0 < Real.sin (Real.pi * (a / m)) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · positivity
    · rw [mul_div_assoc', div_lt_iff₀ hm0]; nlinarith [Real.pi_pos]
  have hz : ∀ w : ℝ, w = a ∨ w = -a →
      |Real.sin (Real.pi * (T : ℝ) * (w / m))| = |Real.sin (Real.pi * (T : ℝ) * (a / m))| ∧
      |Real.sin (Real.pi * (w / m))| = |Real.sin (Real.pi * (a / m))| := by
    rintro w (rfl | rfl)
    · exact ⟨rfl, rfl⟩
    · constructor
      · rw [show Real.pi * (T : ℝ) * (-a / m) = -(Real.pi * T * (a / m)) by ring, Real.sin_neg,
          abs_neg]
      · rw [show Real.pi * (-a / m) = -(Real.pi * (a / m)) by ring, Real.sin_neg, abs_neg]
  obtain ⟨hz1, hz2⟩ := hz (τ : ℝ) (by
    rcases abs_choice (τ : ℝ) with h | h
    · left; rw [ha, h]
    · right; rw [ha, h, neg_neg])
  have hne : Real.sin (Real.pi * ((τ : ℝ) / m)) ≠ 0 := by
    intro h0; rw [h0, abs_zero] at hz2; linarith [abs_of_pos hsa]
  rw [norm_sum_ee_range T _ hne, hz1, hz2]
  rcases ha8 with h | h
  · rw [h]; exact kern_eq8 hmR hT1R hT2R
  · exact kern_ge9 hmR hT1R h ham

end F12
