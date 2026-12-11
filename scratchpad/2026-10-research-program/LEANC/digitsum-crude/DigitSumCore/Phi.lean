import DigitSumCore.Dist
import DigitSumCore.Fourier

/-!
# The local factor `φ₁` (BLUEPRINT §2.7, §3.4; PROOF §3, D2)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- the local factor `φ₁(t) = (1/b) Σ_{a<b} e(−at)` -/
noncomputable def phi (b : ℕ) (t : ℝ) : ℂ := (b : ℂ)⁻¹ * ∑ a ∈ range b, ee (-(a : ℝ) * t)

private theorem ee_zero' : ee 0 = 1 := by simpa using ee_intCast 0

private theorem conj_ee (x : ℝ) : starRingEnd ℂ (ee x) = ee (-x) := by
  have h := ee_mul_conj 0 x
  rwa [ee_zero', one_mul, zero_sub] at h

private theorem norm_sum_ee_le (n : ℕ) (g : ℕ → ℝ) : ‖∑ a ∈ range n, ee (g a)‖ ≤ n := by
  refine (norm_sum_le _ _).trans ?_
  simp [norm_ee]

theorem phi_add_int (b : ℕ) (t : ℝ) (z : ℤ) : phi b (t + z) = phi b t := by
  unfold phi
  congr 1
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [show -(a : ℝ) * (t + z) = -(a : ℝ) * t + ((-(a : ℤ) * z : ℤ) : ℝ) by push_cast; ring, ee_add,
    ee_intCast, mul_one]

theorem phi_neg (b : ℕ) (t : ℝ) : phi b (-t) = starRingEnd ℂ (phi b t) := by
  unfold phi
  rw [map_mul, map_inv₀, Complex.conj_natCast, map_sum]
  congr 1
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [conj_ee]; congr 1; ring

theorem norm_phi_le_one {b : ℕ} (hb : 0 < b) (t : ℝ) : ‖phi b t‖ ≤ 1 := by
  unfold phi
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  rw [norm_mul, norm_inv, Complex.norm_natCast, inv_mul_le_iff₀ hb', mul_one]
  exact norm_sum_ee_le b _

theorem phi_zero {b : ℕ} (hb : 0 < b) : phi b 0 = 1 := by
  unfold phi
  simp only [mul_zero, ee_zero', Finset.sum_const, card_range, nsmul_eq_mul, mul_one]
  exact inv_mul_cancel₀ (by exact_mod_cast hb.ne')

theorem norm_phi_le_inv {b : ℕ} {t : ℝ} (hb : 0 < b) (ht : 0 < distInt t) :
    ‖phi b t‖ ≤ 1 / (2 * b * distInt t) := by
  unfold phi
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  rw [norm_mul, norm_inv, Complex.norm_natCast]
  refine (mul_le_mul_of_nonneg_left (norm_geom_ee_le t b ht) (by positivity)).trans (le_of_eq ?_)
  field_simp

private theorem norm_ee_sub_le (u v : ℝ) : ‖ee u - ee v‖ ≤ 2 * Real.pi * |u - v| := by
  have h : ee u - ee v = ee v * (ee (u - v) - 1) := by
    rw [mul_sub, ← ee_add, mul_one]; congr 2; ring
  rw [h, norm_mul, norm_ee, one_mul, ee_eq]
  have := @Real.norm_exp_I_mul_ofReal_sub_one_le (2 * Real.pi * (u - v))
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * Real.pi)] at this
  exact this

/-- Lemma 3.3 -/
theorem norm_phi_sub_le (b : ℕ) (x y : ℝ) : ‖phi b x - phi b y‖ ≤ Real.pi * b * |x - y| := by
  rcases Nat.eq_zero_or_pos b with rfl | hb
  · simp [phi]
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  unfold phi
  rw [← mul_sub, ← Finset.sum_sub_distrib, norm_mul, norm_inv, Complex.norm_natCast]
  have h1 : ‖∑ a ∈ range b, (ee (-(a : ℝ) * x) - ee (-(a : ℝ) * y))‖
      ≤ ∑ a ∈ range b, 2 * Real.pi * |x - y| * (a : ℝ) := by
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun a _ => ?_)
    refine (norm_ee_sub_le _ _).trans (le_of_eq ?_)
    rw [show -(a : ℝ) * x - -(a : ℝ) * y = -((a : ℝ) * (x - y)) by ring, abs_neg, abs_mul,
      Nat.abs_cast]
    ring
  rw [← Finset.mul_sum] at h1
  have h2 : (∑ a ∈ range b, (a : ℝ)) * 2 = b * ((b : ℝ) - 1) := by
    have h := Finset.sum_range_id_mul_two b
    have h' : ((∑ i ∈ range b, i : ℕ) : ℝ) * 2 = (b : ℝ) * ((b - 1 : ℕ) : ℝ) := by exact_mod_cast h
    rw [Nat.cast_sum, Nat.cast_sub (by omega : 1 ≤ b), Nat.cast_one] at h'
    exact h'
  have hS : ∑ a ∈ range b, (a : ℝ) = b * ((b : ℝ) - 1) / 2 := by linarith
  rw [hS] at h1
  have hpd : 0 ≤ Real.pi * |x - y| := mul_nonneg Real.pi_pos.le (abs_nonneg _)
  have hb0 : (b : ℝ) ≠ 0 := hb'.ne'
  have e : (b : ℝ)⁻¹ * (2 * Real.pi * |x - y| * (b * ((b : ℝ) - 1) / 2))
      = Real.pi * |x - y| * ((b : ℝ) - 1) := by
    field_simp
  have h3 := mul_le_mul_of_nonneg_left (by linarith : (b : ℝ) - 1 ≤ b) hpd
  refine (mul_le_mul_of_nonneg_left h1 (inv_nonneg.2 hb'.le)).trans ?_
  rw [e]; linarith

/-- Lemma 3.4 -/
theorem prod_phi_pow (b D k : ℕ) (y : ℝ) :
    ∏ i ∈ range k, phi b ((b : ℝ) ^ (D + i) * y) = phi (b ^ k) ((b : ℝ) ^ D * y) := by
  have h := digitProd_transform b k (fun _ _ => (1 : ℂ)) ((b : ℝ) ^ D * y)
  simp only [prod_const_one, one_mul] at h
  unfold phi
  rw [Finset.prod_mul_distrib, Finset.prod_const, card_range, h, Nat.cast_pow, inv_pow]
  refine congrArg (fun z => ((b : ℂ) ^ k)⁻¹ * z) ?_
  refine Finset.prod_congr rfl fun i _ => Finset.sum_congr rfl fun a _ => ?_
  refine congrArg ee ?_
  rw [pow_add]; ring

/-- Lemma 3.5 (not in Mathlib) -/
theorem norm_prod_sub_prod_le (n : ℕ) (x y : ℕ → ℂ) (hx : ∀ i < n, ‖x i‖ ≤ 1)
    (hy : ∀ i < n, ‖y i‖ ≤ 1) :
    ‖∏ i ∈ range n, x i - ∏ i ∈ range n, y i‖ ≤ ∑ i ∈ range n, ‖x i - y i‖ := by
  induction n with
  | zero => simp
  | succ n ih =>
    have ih' := ih (fun i hi => hx i (by omega)) (fun i hi => hy i (by omega))
    have hyn : ‖∏ i ∈ range n, y i‖ ≤ 1 := by
      rw [norm_prod]
      exact Finset.prod_le_one₀ (fun i _ => norm_nonneg _)
        (fun i hi => hy i (by simp only [mem_range] at hi; omega))
    have hxn := hx n (by omega)
    rw [prod_range_succ, prod_range_succ, sum_range_succ]
    have e : (∏ i ∈ range n, x i) * x n - (∏ i ∈ range n, y i) * y n
        = (∏ i ∈ range n, x i - ∏ i ∈ range n, y i) * x n
          + (∏ i ∈ range n, y i) * (x n - y n) := by ring
    rw [e]
    refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [norm_mul]
      calc _ ≤ ‖∏ i ∈ range n, x i - ∏ i ∈ range n, y i‖ * 1 := by gcongr
        _ ≤ _ := by rw [mul_one]; exact ih'
    · rw [norm_mul]
      calc _ ≤ 1 * ‖x n - y n‖ := by gcongr
        _ = _ := one_mul _

/-- `‖1 + e(u)‖ ≤ 2 − 4‖u‖²` (parallelogram identity and `|1 − e(u)| ≥ 4‖u‖`) -/
private theorem norm_one_add_ee_le (u : ℝ) : ‖1 + ee u‖ ≤ 2 - 4 * distInt u ^ 2 := by
  have h4 := four_distInt_le_norm_ee_sub_one u
  have hd0 := distInt_nonneg u
  have hdh := distInt_le_half u
  have hn := norm_ee u
  generalize ee u = z at h4 hn ⊢
  have hz : z.re * z.re + z.im * z.im = 1 := by
    rw [← Complex.normSq_apply, ← Complex.sq_norm, hn]; norm_num
  have hpar : ‖1 + z‖ ^ 2 + ‖z - 1‖ ^ 2 = 4 := by
    rw [Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply]
    simp only [Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im, Complex.one_re,
      Complex.one_im]
    nlinarith [hz]
  have hB : 0 ≤ 2 - 4 * distInt u ^ 2 := by nlinarith
  have hsq : 16 * distInt u ^ 2 ≤ ‖z - 1‖ ^ 2 := by
    nlinarith [mul_le_mul h4 h4 (by positivity) (norm_nonneg (z - 1))]
  have hA2 : ‖1 + z‖ ^ 2 ≤ (2 - 4 * distInt u ^ 2) ^ 2 := by nlinarith [pow_nonneg hd0 4]
  exact (pow_le_pow_iff_left₀ (norm_nonneg _) hB two_ne_zero).1 hA2

/-- D2.1 -/
theorem norm_phi_le_near {b : ℕ} {t : ℝ} (hb : 2 ≤ b) (ht : distInt t ≤ 1 / b) :
    ‖phi b t‖ ≤ 1 - ((b : ℝ) - 1) ^ 3 * distInt t ^ 2 / (2 * b) := by
  obtain ⟨H, r, hbHr, hr1, hH1⟩ : ∃ H r : ℕ, b = H + H + r ∧ r ≤ 1 ∧ 1 ≤ H :=
    ⟨b / 2, b % 2, by omega, by omega, by omega⟩
  have hb' : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hbpos : (0 : ℝ) < b := by linarith
  -- pairing `a` with `a + H`
  have hsplit : ∑ a ∈ range b, ee (-(a : ℝ) * t)
      = (1 + ee (-(H : ℝ) * t)) * ∑ a ∈ range H, ee (-(a : ℝ) * t)
        + ∑ x ∈ range r, ee (-((H + H + x : ℕ) : ℝ) * t) := by
    conv_lhs => rw [hbHr]
    rw [Finset.sum_range_add, Finset.sum_range_add, add_mul, one_mul, Finset.mul_sum]
    congr 1; congr 1
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [← ee_add]; congr 1; push_cast; ring
  have hdist : distInt (-(H : ℝ) * t) = distInt ((H : ℝ) * t) := by rw [neg_mul, distInt_neg]
  have hnorm : ‖∑ a ∈ range b, ee (-(a : ℝ) * t)‖
      ≤ H * (2 - 4 * distInt ((H : ℝ) * t) ^ 2) + r := by
    rw [hsplit]
    refine (norm_add_le _ _).trans (add_le_add ?_ (norm_sum_ee_le r _))
    rw [norm_mul]
    have h1 := norm_one_add_ee_le (-(H : ℝ) * t)
    rw [hdist] at h1
    have h3 : 0 ≤ 2 - 4 * distInt ((H : ℝ) * t) ^ 2 := by
      nlinarith [distInt_le_half ((H : ℝ) * t), distInt_nonneg ((H : ℝ) * t)]
    calc _ ≤ (2 - 4 * distInt ((H : ℝ) * t) ^ 2) * H :=
          mul_le_mul h1 (norm_sum_ee_le H _) (norm_nonneg _) h3
      _ = _ := by ring
  -- `‖Ht‖ = H‖t‖`
  have h2H : (2 : ℝ) * H ≤ b := by exact_mod_cast (by omega : 2 * H ≤ b)
  have hHd : distInt ((H : ℝ) * t) = H * distInt t := by
    have e : |(H : ℝ) * t - ((H * round t : ℤ) : ℝ)| = H * distInt t := by
      rw [show (H : ℝ) * t - ((H * round t : ℤ) : ℝ) = (H : ℝ) * (t - round t) by push_cast; ring,
        abs_mul, Nat.abs_cast]
      rfl
    have hle : (H : ℝ) * distInt t ≤ 1 / 2 := by
      calc (H : ℝ) * distInt t ≤ H * (1 / b) := mul_le_mul_of_nonneg_left ht (Nat.cast_nonneg _)
        _ ≤ 1 / 2 := by rw [mul_one_div, div_le_iff₀ hbpos]; linarith
    rw [distInt_eq_abs _ _ (by rw [e]; exact hle), e]
  rw [hHd] at hnorm
  have hHr : (b : ℝ) = 2 * H + r := by exact_mod_cast (by omega : b = 2 * H + r)
  have hr1' : (r : ℝ) ≤ 1 := by exact_mod_cast hr1
  have hcube : ((b : ℝ) - 1) ^ 3 ≤ (2 * (H : ℝ)) ^ 3 :=
    pow_le_pow_left₀ (by linarith) (by linarith) 3
  have hd2 : 0 ≤ distInt t ^ 2 := sq_nonneg _
  unfold phi
  rw [norm_mul, norm_inv, Complex.norm_natCast, inv_mul_le_iff₀ hbpos]
  calc ‖∑ a ∈ range b, ee (-(a : ℝ) * t)‖ ≤ H * (2 - 4 * ((H : ℝ) * distInt t) ^ 2) + r := hnorm
    _ = b - 4 * (H : ℝ) ^ 3 * distInt t ^ 2 := by rw [hHr]; ring
    _ ≤ b - ((b : ℝ) - 1) ^ 3 * distInt t ^ 2 / 2 := by
        nlinarith [mul_le_mul_of_nonneg_right hcube hd2]
    _ = b * (1 - ((b : ℝ) - 1) ^ 3 * distInt t ^ 2 / (2 * b)) := by field_simp

/-- D2.2 (replaces Lemma 3.2): `ρ = 24/25` -/
theorem norm_phi_le_rho {b : ℕ} {t : ℝ} (hb : 10 ≤ b) (ht : 1 / (3 * (b : ℝ)) ≤ distInt t) :
    ‖phi b t‖ ≤ 24 / 25 := by
  have hb' : (10 : ℝ) ≤ b := by exact_mod_cast hb
  have hbpos : (0 : ℝ) < b := by linarith
  have hd0 : 0 < distInt t := lt_of_lt_of_le (by positivity) ht
  rcases le_or_gt (1 / (b : ℝ)) (distInt t) with h | h
  · refine (norm_phi_le_inv (by omega) hd0).trans ?_
    have h1 : 1 ≤ (b : ℝ) * distInt t := by rwa [div_le_iff₀' hbpos] at h
    rw [div_le_iff₀ (by positivity)]
    nlinarith
  · refine (norm_phi_le_near (by omega) h.le).trans ?_
    have hd2 : (1 / (3 * (b : ℝ))) ^ 2 ≤ distInt t ^ 2 := pow_le_pow_left₀ (by positivity) ht 2
    have e : (1 / (3 * (b : ℝ))) ^ 2 = 1 / (9 * (b : ℝ) ^ 2) := by field_simp; ring
    rw [e, div_le_iff₀' (by positivity)] at hd2
    obtain ⟨k, hk0, hk⟩ : ∃ k : ℝ, 0 ≤ k ∧ (b : ℝ) = 10 + k := ⟨b - 10, by linarith, by ring⟩
    have hpoly : 18 * (b : ℝ) ^ 3 ≤ 25 * ((b : ℝ) - 1) ^ 3 := by
      rw [hk]; nlinarith [pow_nonneg hk0 2, pow_nonneg hk0 3]
    have key : (1 : ℝ) / 25 ≤ ((b : ℝ) - 1) ^ 3 * distInt t ^ 2 / (2 * b) := by
      rw [le_div_iff₀ (by positivity)]
      nlinarith [mul_le_mul_of_nonneg_right hpoly (sq_nonneg (distInt t)),
        mul_le_mul_of_nonneg_left hd2 hbpos.le]
    linarith

/-- D2.3 (replaces Lemma 6.2) -/
theorem tau_ineq {b : ℕ} (hb : 10 ≤ b) :
    1 / (3 * (b : ℝ)) ≤ 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 - 1 / (2 * ((b : ℝ) - 1)) := by
  have h10 : (10 : ℝ) ≤ b := by exact_mod_cast hb
  obtain ⟨k, hk0, hk⟩ : ∃ k : ℝ, 0 ≤ k ∧ (b : ℝ) = 10 + k := ⟨b - 10, by linarith, by ring⟩
  rw [hk]
  have h1 : (0 : ℝ) < 10 + k := by linarith
  have h2 : (0 : ℝ) < 10 + k + 1 := by linarith
  have h3 : (0 : ℝ) < 10 + k - 1 := by linarith
  rw [div_le_iff₀ (by positivity)]
  have : 1 / (10 + k + 1) - 1 / (10 + k) ^ 3 - 1 / (2 * (10 + k - 1))
      = (2 * (10 + k) ^ 3 * (10 + k - 1) - 2 * (10 + k + 1) * (10 + k - 1)
          - (10 + k) ^ 3 * (10 + k + 1))
        / (2 * (10 + k + 1) * (10 + k) ^ 3 * (10 + k - 1)) := by
    field_simp
  rw [this, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
  nlinarith [mul_nonneg hk0 hk0, mul_nonneg (mul_nonneg hk0 hk0) hk0,
    mul_nonneg (mul_nonneg hk0 hk0) (mul_nonneg hk0 hk0), pow_nonneg hk0 5, pow_nonneg hk0 6]

/-- N7: seventeen blocks halve (`(24/25)^17 ≤ 1/2`) -/
theorem rho_pow : ((24 : ℝ) / 25) ^ 17 ≤ 1 / 2 := by norm_num

end DigitSum
