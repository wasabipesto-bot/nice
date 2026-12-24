import R10O3Sum

/-!
# Round 10, leg L14, part 4 (`R10O3Fej`): the Fejér sums `Σ_{|κ|<T} w_T(κ) e(κz)` and sine separation

`Σ_{|κ|<T} (T − |κ|)e(κz) = (Σ_{j<T} e(jz))(Σ_{j<T} e(−jz))`, each factor `≤ 1/|sin πz|`, so
`|Σ w_T(κ)e(κz)| ≤ 1/(T² sin²πz)`; and `|sin(πN/m)| ≥ sin(181π/m)` when `N` is at distance `≥ 181` from `mℤ`.
-/

namespace F12S.R10

open Real Finset

lemma o3_sum_symM {M : Type*} [AddCommMonoid M] (f : ℤ → M) (N : ℕ) :
    ∑ i ∈ Finset.Icc (-(N : ℤ)) N, f i = f 0 + ∑ j ∈ Finset.range N, (f ((j : ℤ) + 1) + f (-((j : ℤ) + 1))) := by
  induction N with
  | zero => simp
  | succ N ih =>
    have hs : Finset.Icc (-((N + 1 : ℕ) : ℤ)) ((N + 1 : ℕ) : ℤ) =
        insert ((N : ℤ) + 1) (insert (-((N : ℤ) + 1)) (Finset.Icc (-(N : ℤ)) N)) := by
      ext i; simp only [Finset.mem_Icc, Finset.mem_insert]; push_cast; omega
    rw [hs, Finset.sum_insert (by simp only [Finset.mem_insert, Finset.mem_Icc]; omega),
      Finset.sum_insert (by simp only [Finset.mem_Icc]; omega), ih, Finset.sum_range_succ]
    abel

lemma o3_eX_nat_mul (n : ℕ) (z : ℝ) : eX ((n : ℝ) * z) = eX z ^ n := by
  unfold eX; rw [← Complex.exp_nat_mul]; congr 1; push_cast; ring

lemma o3_eX_int (n : ℤ) : eX (n : ℝ) = 1 := by
  unfold eX
  rw [show (2 * (π : ℂ) * Complex.I * ((n : ℝ) : ℂ)) = n * (2 * π * Complex.I) by push_cast; ring]
  exact Complex.exp_int_mul_two_pi_mul_I n

lemma o3_eX_sub_one (z : ℝ) : ‖eX z - 1‖ = 2 * |Real.sin (π * z)| := by
  have h1 : eX z - 1 = eX (z / 2) * (((2 * Real.sin (π * z) : ℝ) : ℂ) * Complex.I) := by
    have ha : eX (z / 2) = Complex.exp (((π * z : ℝ) : ℂ) * Complex.I) := by
      unfold eX; congr 1; push_cast; ring
    have hb : eX (-(z / 2)) = Complex.exp (((-(π * z) : ℝ) : ℂ) * Complex.I) := by
      unfold eX; congr 1; push_cast; ring
    have hd : eX (z / 2) - eX (-(z / 2)) = ((2 * Real.sin (π * z) : ℝ) : ℂ) * Complex.I := by
      rw [ha, hb, Complex.exp_mul_I, Complex.exp_mul_I]
      simp only [Complex.ofReal_neg, Complex.ofReal_mul, Complex.ofReal_sin, Complex.ofReal_ofNat,
        Complex.cos_neg, Complex.sin_neg]
      ring
    rw [← hd, mul_sub, x1_eX_mul, x1_eX_mul, show z / 2 + z / 2 = z by ring,
      show z / 2 + -(z / 2) = 0 by ring, x1_eX_zero]
  rw [h1, norm_mul, x1_norm_eX, one_mul, norm_mul, Complex.norm_I, mul_one, Complex.norm_real,
    Real.norm_eq_abs, abs_mul, abs_two]

lemma o3_geom_bound (T : ℕ) {z : ℝ} (hs : Real.sin (π * z) ≠ 0) :
    ‖∑ j ∈ Finset.range T, eX ((j : ℝ) * z)‖ ≤ 1 / |Real.sin (π * z)| := by
  have hpos : 0 < |Real.sin (π * z)| := abs_pos.mpr hs
  have hne : eX z ≠ 1 := by
    intro h
    have := o3_eX_sub_one z
    rw [h, sub_self, norm_zero] at this
    linarith
  have hsum : ∑ j ∈ Finset.range T, eX ((j : ℝ) * z) = (eX z ^ T - 1) / (eX z - 1) := by
    simp_rw [o3_eX_nat_mul]; exact geom_sum_eq hne T
  rw [hsum, norm_div, o3_eX_sub_one, div_le_div_iff₀ (by positivity) hpos]
  have : ‖eX z ^ T - 1‖ ≤ 2 := by
    calc ‖eX z ^ T - 1‖ ≤ ‖eX z ^ T‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
      _ = 2 := by rw [norm_pow, x1_norm_eX, one_pow, norm_one]; norm_num
  nlinarith

lemma o3_fejer_id (T : ℕ) (z : ℝ) :
    ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (((T : ℝ) - |(κ : ℝ)|) : ℂ) * eX ((κ : ℝ) * z) =
      (∑ j ∈ Finset.range T, eX ((j : ℝ) * z)) * (∑ j ∈ Finset.range T, eX ((j : ℝ) * (-z))) := by
  induction T with
  | zero => simp
  | succ T ih =>
    have hs : Finset.Ioo (-((T + 1 : ℕ) : ℤ)) ((T + 1 : ℕ) : ℤ) = Finset.Icc (-(T : ℤ)) T := by
      ext κ; simp only [Finset.mem_Ioo, Finset.mem_Icc]; push_cast; omega
    have hsplit : ∀ κ : ℤ, ((((T + 1 : ℕ) : ℝ) - |(κ : ℝ)|) : ℂ) * eX ((κ : ℝ) * z) =
        (((T : ℝ) - |(κ : ℝ)|) : ℂ) * eX ((κ : ℝ) * z) + eX ((κ : ℝ) * z) := by
      intro κ; push_cast; ring
    rw [hs, Finset.sum_congr rfl (fun κ _ => hsplit κ), Finset.sum_add_distrib]
    have hb : ∑ κ ∈ Finset.Icc (-(T : ℤ)) T, (((T : ℝ) - |(κ : ℝ)|) : ℂ) * eX ((κ : ℝ) * z) =
        ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (((T : ℝ) - |(κ : ℝ)|) : ℂ) * eX ((κ : ℝ) * z) := by
      refine (Finset.sum_subset Finset.Ioo_subset_Icc_self (fun κ h1 h2 => ?_)).symm
      simp only [Finset.mem_Icc, Finset.mem_Ioo, not_and_or, not_lt] at h1 h2
      have : |(κ : ℝ)| = T := by
        rw [← Int.cast_abs]
        have : |κ| = (T : ℤ) := by
          rcases abs_cases κ with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;> omega
        rw [this]; push_cast; rfl
      rw [this, sub_self]; simp
    rw [hb, ih, o3_sum_symM, Finset.sum_range_succ, Finset.sum_range_succ]
    -- the cross terms
    have hc1 : (∑ j ∈ Finset.range T, eX ((j : ℝ) * z)) * eX ((T : ℝ) * -z) =
        ∑ j ∈ Finset.range T, eX ((((-((j : ℤ) + 1)) : ℤ) : ℝ) * z) := by
      rw [Finset.sum_mul, ← Finset.sum_range_reflect]
      refine Finset.sum_congr rfl (fun j hj => ?_)
      have hj' := Finset.mem_range.mp hj
      rw [x1_eX_mul]; congr 1
      rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; push_cast; ring
    have hc2 : eX ((T : ℝ) * z) * (∑ j ∈ Finset.range T, eX ((j : ℝ) * -z)) =
        ∑ j ∈ Finset.range T, eX ((((j : ℤ) + 1 : ℤ) : ℝ) * z) := by
      rw [Finset.mul_sum, ← Finset.sum_range_reflect]
      refine Finset.sum_congr rfl (fun j hj => ?_)
      have hj' := Finset.mem_range.mp hj
      rw [x1_eX_mul]; congr 1
      rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; push_cast; ring
    have hc3 : eX ((T : ℝ) * z) * eX ((T : ℝ) * -z) = 1 := by
      rw [x1_eX_mul, show (T : ℝ) * z + (T : ℝ) * -z = 0 by ring, x1_eX_zero]
    have h0 : eX (((0 : ℤ) : ℝ) * z) = 1 := by rw [Int.cast_zero, zero_mul, x1_eX_zero]
    rw [h0, Finset.sum_add_distrib]
    linear_combination -hc1 - hc2 - hc3

lemma o3_fejer {T : ℕ} (hT : 1 ≤ T) {z : ℝ} (hs : Real.sin (π * z) ≠ 0) :
    ‖∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX ((κ : ℝ) * z)‖ ≤
      1 / ((T : ℝ) ^ 2 * Real.sin (π * z) ^ 2) := by
  have hT0 : (0 : ℝ) < T := by exact_mod_cast hT
  have hc : ∀ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX ((κ : ℝ) * z) =
      (1 / (T : ℂ) ^ 2) * ((((T : ℝ) - |(κ : ℝ)|) : ℂ) * eX ((κ : ℝ) * z)) := by
    intro κ hκ
    simp only [Finset.mem_Ioo] at hκ
    have hk' : |(κ : ℝ)| < (T : ℝ) := by
      rw [← Int.cast_abs]; exact_mod_cast abs_lt.mpr hκ
    unfold wT
    rw [max_eq_right (by linarith)]
    push_cast
    field_simp
  rw [Finset.sum_congr rfl hc, ← Finset.mul_sum, o3_fejer_id, norm_mul, norm_mul]
  have g1 := o3_geom_bound T hs
  have g2 := o3_geom_bound T (z := -z) (by rw [mul_neg, Real.sin_neg]; exact neg_ne_zero.mpr hs)
  rw [mul_neg, Real.sin_neg, abs_neg] at g2
  have hpos : 0 < |Real.sin (π * z)| := abs_pos.mpr hs
  have e : ‖1 / (T : ℂ) ^ 2‖ = 1 / (T : ℝ) ^ 2 := by
    rw [norm_div, norm_one, norm_pow, Complex.norm_natCast]
  rw [e]
  calc 1 / (T : ℝ) ^ 2 * (‖∑ j ∈ Finset.range T, eX ((j : ℝ) * z)‖ *
        ‖∑ j ∈ Finset.range T, eX ((j : ℝ) * -z)‖)
      ≤ 1 / (T : ℝ) ^ 2 * (1 / |Real.sin (π * z)| * (1 / |Real.sin (π * z)|)) := by
        gcongr
    _ = 1 / ((T : ℝ) ^ 2 * Real.sin (π * z) ^ 2) := by
        rw [← sq_abs (Real.sin (π * z))]; field_simp

lemma o3_abs_sin_int (q : ℤ) (y : ℝ) : |Real.sin ((q : ℝ) * π + y)| = |Real.sin y| := by
  rw [Real.sin_add, Real.sin_int_mul_pi, zero_mul, zero_add, abs_mul]
  have h1 : Real.cos ((q : ℝ) * π) ^ 2 = 1 := by
    have := Real.sin_sq_add_cos_sq ((q : ℝ) * π); rw [Real.sin_int_mul_pi] at this; linarith
  have h2 : |Real.cos ((q : ℝ) * π)| = 1 := by
    have h3 := abs_nonneg (Real.cos ((q : ℝ) * π))
    have h4 : |Real.cos ((q : ℝ) * π)| ^ 2 = 1 := by rw [sq_abs]; exact h1
    nlinarith
  rw [h2, one_mul]

/-- `N` at distance `≥ 181` from `mℤ` gives `|sin(πN/m)| ≥ sin(181π/m)` -/
lemma o3_sin_sep {m : ℕ} (hm : 362 ≤ m) (N : ℤ) (hN : ∀ n : ℤ, 181 ≤ |N - n * m|) :
    Real.sin (π * 181 / m) ≤ |Real.sin (π * ((N : ℝ) / m))| := by
  have hm0 : (0 : ℝ) < m := by have : (362:ℝ) ≤ m := by exact_mod_cast hm
                               linarith
  have hmz : (0 : ℤ) < m := by exact_mod_cast (by omega : 0 < m)
  set q := N / (m : ℤ) with hq
  set r := N % (m : ℤ) with hr
  have hNr : N = (m : ℤ) * q + r := by rw [hr, Int.emod_def, hq]; ring
  have hr0 : 0 ≤ r := Int.emod_nonneg _ hmz.ne'
  have hrm : r < m := Int.emod_lt_of_pos _ hmz
  have h1 : |Real.sin (π * ((N : ℝ) / m))| = |Real.sin (π * ((r : ℝ) / m))| := by
    rw [← o3_abs_sin_int q (π * ((r : ℝ) / m))]
    congr 2
    rw [hNr]; push_cast
    rw [add_div, mul_comm (m : ℝ) (q : ℝ), mul_div_assoc, div_self hm0.ne', mul_one]; ring
  rw [h1]
  have hpi := Real.pi_pos
  have h181 : (181 : ℝ) ≤ m / 2 := by have : (362:ℝ) ≤ m := by exact_mod_cast hm
                                      linarith
  rcases le_or_gt (2 * r) m with hc | hc
  · have hr181 : (181 : ℤ) ≤ r := by
      have := hN q; rw [show N - q * m = r by rw [hNr]; ring, abs_of_nonneg hr0] at this; exact this
    have hrr : (181 : ℝ) ≤ r := by exact_mod_cast hr181
    have hr2 : (r : ℝ) ≤ m / 2 := by have : ((2 * r : ℤ) : ℝ) ≤ m := by exact_mod_cast hc
                                     push_cast at this; linarith
    have hs0 : 0 ≤ Real.sin (π * ((r : ℝ) / m)) :=
      Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by
        rw [mul_div_assoc']; rw [div_le_iff₀ hm0]; nlinarith)
    rw [abs_of_nonneg hs0]
    apply Real.sin_le_sin_of_le_of_le_pi_div_two
    · have : 0 ≤ π * 181 / m := by positivity
      linarith
    · rw [mul_div_assoc', div_le_iff₀ hm0]; nlinarith
    · rw [mul_div_assoc', div_le_div_iff_of_pos_right hm0]; nlinarith
  · have hr181 : (181 : ℤ) ≤ m - r := by
      have := hN (q + 1)
      rw [show N - (q + 1) * m = -((m : ℤ) - r) by rw [hNr]; ring, abs_neg,
        abs_of_nonneg (by linarith)] at this; exact this
    have hrr : (181 : ℝ) ≤ m - r := by exact_mod_cast hr181
    have hr2 : (m : ℝ) - r ≤ m / 2 := by have : (m : ℝ) < ((2 * r : ℤ) : ℝ) := by exact_mod_cast hc
                                         push_cast at this; linarith
    have e : |Real.sin (π * ((r : ℝ) / m))| = |Real.sin (π * (((m : ℝ) - r) / m))| := by
      rw [show π * (((m : ℝ) - r) / m) = ((1 : ℤ) : ℝ) * π + -(π * ((r : ℝ) / m)) by
        push_cast; field_simp; ring, o3_abs_sin_int, Real.sin_neg, abs_neg]
    rw [e]
    have hs0 : 0 ≤ Real.sin (π * (((m : ℝ) - r) / m)) :=
      Real.sin_nonneg_of_nonneg_of_le_pi (by
        apply mul_nonneg hpi.le; apply div_nonneg _ hm0.le; linarith) (by
        rw [mul_div_assoc', div_le_iff₀ hm0]; nlinarith)
    rw [abs_of_nonneg hs0]
    apply Real.sin_le_sin_of_le_of_le_pi_div_two
    · have : 0 ≤ π * 181 / m := by positivity
      linarith
    · rw [mul_div_assoc', div_le_iff₀ hm0]; nlinarith
    · rw [mul_div_assoc', div_le_div_iff_of_pos_right hm0]; nlinarith

end F12S.R10
