/-
  Conj7.Basic: the character `ee`, the phases, far pairs, and the analytic lemmas
  (geometric sum, one pair's factor, the dense-set bound).  See LEAN7/NOTES.md.
-/
import NicenessConjectures.Statements

open Finset

namespace Conj7

/-- `ee t = e(t) = exp(2πit)`. -/
noncomputable def ee (t : ℝ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * (t : ℂ))

lemma ee_eq (t : ℝ) : ee t = Complex.exp (((2 * Real.pi * t : ℝ) : ℂ) * Complex.I) := by
  rw [ee]; push_cast; ring_nf

lemma ee_re (t : ℝ) : (ee t).re = Real.cos (2 * Real.pi * t) := by
  rw [ee_eq, Complex.exp_ofReal_mul_I_re]

lemma ee_im (t : ℝ) : (ee t).im = Real.sin (2 * Real.pi * t) := by
  rw [ee_eq, Complex.exp_ofReal_mul_I_im]

lemma norm_ee (t : ℝ) : ‖ee t‖ = 1 := by
  rw [ee_eq]; exact Complex.norm_exp_ofReal_mul_I _

lemma ee_add (s t : ℝ) : ee (s + t) = ee s * ee t := by
  simp only [ee, ← Complex.exp_add]; push_cast; ring_nf

lemma ee_zero : ee 0 = 1 := by
  simp [ee]

lemma ee_nat_mul (n : ℕ) (t : ℝ) : ee (n * t) = ee t ^ n := by
  rw [ee, ee, ← Complex.exp_nat_mul]; push_cast; ring_nf

/-- The phase of position `k`: `θ₁ b^k` for `k < s`, `θ₂ b^(k-s)` for `k ≥ s`. -/
noncomputable def wph (b s : ℕ) (θ₁ θ₂ : ℝ) (k : Fin b) : ℝ :=
  if (k : ℕ) < s then θ₁ * (b : ℝ) ^ (k : ℕ) else θ₂ * (b : ℝ) ^ ((k : ℕ) - s)

/-- A pair of phases is far (scale `b`) when their difference is at circular distance
at least `4/b` from `0`. -/
def Far (b : ℕ) (x y : ℝ) : Prop :=
  4 / (b : ℝ) ≤ Int.fract (x - y) ∧ Int.fract (x - y) ≤ 1 - 4 / (b : ℝ)

/-- The factor that bounds one swapped pair: `|(e(A)+e(B))/2| ≤ gpair Δ x y` where
`A - B = (x - y) Δ`. -/
noncomputable def gpair (Δ x y : ℝ) : ℝ := 3 / 4 + (ee ((x - y) * Δ)).re / 4

lemma gpair_nonneg (Δ x y : ℝ) : 0 ≤ gpair Δ x y := by
  have h := Complex.abs_re_le_norm (ee ((x - y) * Δ))
  rw [norm_ee] at h
  have := (abs_le.1 h).1
  unfold gpair; linarith

/-- `|1 + z| / 2 ≤ 3/4 + Re z / 4` on the unit circle. -/
lemma norm_one_add_le (z : ℂ) (hz : ‖z‖ = 1) : ‖1 + z‖ / 2 ≤ 3 / 4 + z.re / 4 := by
  have h1 : ‖1 + z‖ ^ 2 = 2 + 2 * z.re := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    have h2 : z.re * z.re + z.im * z.im = 1 := by
      rw [← Complex.normSq_apply, ← Complex.sq_norm, hz]; norm_num
    simp only [Complex.add_re, Complex.one_re, Complex.add_im, Complex.one_im]
    nlinarith
  nlinarith [sq_nonneg (‖1 + z‖ - 2), norm_nonneg (1 + z)]

/-- One swapped pair: `|(e(A) + e(B))/2| ≤ gpair (wp - wq) x y` for
`A = x wp + y wq`, `B = y wp + x wq`. -/
lemma pair_factor_le (x y wp wq : ℝ) :
    ‖(ee (x * wp + y * wq) + ee (y * wp + x * wq)) / 2‖ ≤ gpair (wp - wq) x y := by
  have h : (ee (x * wp + y * wq) + ee (y * wp + x * wq)) / 2
      = ee (y * wp + x * wq) * (1 + ee ((x - y) * (wp - wq))) / 2 := by
    rw [mul_add, mul_one, ← ee_add]; ring_nf
  rw [h, mul_div_assoc, norm_mul, norm_ee, one_mul, norm_div]
  simp only [Complex.norm_ofNat]
  exact norm_one_add_le _ (norm_ee _)

lemma ee_int (m : ℤ) : ee m = 1 := by
  rw [ee]; push_cast
  rw [show 2 * (Real.pi : ℂ) * Complex.I * (m : ℂ) = m * (2 * Real.pi * Complex.I) by ring]
  exact Complex.exp_int_mul_two_pi_mul_I m

lemma ee_fract (t : ℝ) : ee t = ee (Int.fract t) := by
  conv_lhs => rw [← Int.fract_add_floor t]
  rw [ee_add, ee_int, mul_one]

lemma normSq_ee_sub_one (r : ℝ) : Complex.normSq (ee r - 1) = 4 * Real.sin (Real.pi * r) ^ 2 := by
  rw [Complex.normSq_apply]
  simp only [Complex.sub_re, Complex.one_re, Complex.sub_im, Complex.one_im, ee_re, ee_im, sub_zero]
  have h1 : Real.cos (2 * Real.pi * r) = 1 - 2 * Real.sin (Real.pi * r) ^ 2 := by
    rw [show 2 * Real.pi * r = 2 * (Real.pi * r) by ring, Real.cos_two_mul, Real.cos_sq']
    ring
  have h2 := Real.sin_sq_add_cos_sq (2 * Real.pi * r)
  nlinarith [h1, h2]

/-- Jordan: `sin(πr) ≥ 2 min(r, 1-r)`, in the form needed. -/
lemma sin_pi_ge (r a : ℝ) (ha : a ≤ r) (ha' : r ≤ 1 - a) (h0 : 0 ≤ r) (h1 : r ≤ 1) :
    2 * a ≤ Real.sin (Real.pi * r) := by
  rcases le_total r (1 / 2) with h | h
  · have := Real.mul_le_sin (x := Real.pi * r) (by positivity) (by nlinarith [Real.pi_pos])
    have e : 2 / Real.pi * (Real.pi * r) = 2 * r := by field_simp
    linarith
  · have := Real.mul_le_sin (x := Real.pi * (1 - r)) (by nlinarith [Real.pi_pos])
      (by nlinarith [Real.pi_pos])
    have e : 2 / Real.pi * (Real.pi * (1 - r)) = 2 * (1 - r) := by field_simp
    have e2 : Real.sin (Real.pi * (1 - r)) = Real.sin (Real.pi * r) := by
      rw [show Real.pi * (1 - r) = Real.pi - Real.pi * r by ring, Real.sin_pi_sub]
    linarith

/-- Geometric sum off the main lobe: if `Δ` is far from `0` at scale `b ≥ 1`, then
`|Σ_{x<n} e(xΔ)| ≤ b/8`. -/
lemma geom_bound (n b : ℕ) (hb : 0 < b) (Δ : ℝ)
    (hfar : 4 / (b : ℝ) ≤ Int.fract Δ ∧ Int.fract Δ ≤ 1 - 4 / (b : ℝ)) :
    ‖∑ x : Fin n, ee ((x : ℝ) * Δ)‖ ≤ (b : ℝ) / 8 := by
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb
  set r := Int.fract Δ with hr
  have hr0 : 0 ≤ r := Int.fract_nonneg Δ
  have hr1 : r < 1 := Int.fract_lt_one Δ
  -- |ee r - 1| ≥ 16 / b
  have hsin : 8 / (b : ℝ) ≤ Real.sin (Real.pi * r) := by
    have := sin_pi_ge r (4 / b) hfar.1 hfar.2 hr0 hr1.le
    have e : 2 * (4 / (b : ℝ)) = 8 / b := by ring
    linarith
  have hpos : 0 < 8 / (b : ℝ) := by positivity
  have hnorm : 16 / (b : ℝ) ≤ ‖ee r - 1‖ := by
    have hsq : ‖ee r - 1‖ ^ 2 = 4 * Real.sin (Real.pi * r) ^ 2 := by
      rw [Complex.sq_norm, normSq_ee_sub_one]
    have h1 : (16 / (b : ℝ)) ^ 2 ≤ ‖ee r - 1‖ ^ 2 := by
      rw [hsq, show (16 / (b : ℝ)) = 2 * (8 / b) by ring]
      nlinarith [mul_self_le_mul_self hpos.le hsin]
    by_contra hcon
    have hcon := lt_of_not_ge hcon
    nlinarith [norm_nonneg (ee r - 1)]
  have hne : ee r ≠ 1 := by
    intro h; rw [h, sub_self, norm_zero] at hnorm
    have : (0 : ℝ) < 16 / b := by positivity
    linarith
  have hsum : ∑ x : Fin n, ee ((x : ℝ) * Δ) = ∑ x ∈ range n, ee r ^ x := by
    rw [Fin.sum_univ_eq_sum_range (fun x => ee ((x : ℝ) * Δ)) n]
    refine Finset.sum_congr rfl (fun x _ => ?_)
    rw [ee_nat_mul, ee_fract]
  rw [hsum, geom_sum_eq hne, norm_div]
  have hnum : ‖ee r ^ n - 1‖ ≤ 2 := by
    refine (norm_sub_le _ _).trans ?_
    rw [norm_pow, norm_ee, one_pow, norm_one]; norm_num
  have hden : 0 < ‖ee r - 1‖ := lt_of_lt_of_le (by positivity) hnorm
  rw [div_le_iff₀ hden]
  calc ‖ee r ^ n - 1‖ ≤ 2 := hnum
    _ = (b : ℝ) / 8 * (16 / b) := by field_simp; norm_num
    _ ≤ (b : ℝ) / 8 * ‖ee r - 1‖ := by gcongr

lemma ee_mul_conj (x y : ℝ) : ee x * (starRingEnd ℂ) (ee y) = ee (x - y) := by
  have h : (starRingEnd ℂ) (ee y) = ee (-y) := by
    apply Complex.ext
    · rw [Complex.conj_re, ee_re, ee_re, show 2 * Real.pi * -y = -(2 * Real.pi * y) by ring,
        Real.cos_neg]
    · rw [Complex.conj_im, ee_im, ee_im, show 2 * Real.pi * -y = -(2 * Real.pi * y) by ring,
        Real.sin_neg]
  rw [h, ← ee_add]; ring_nf

/-- The off-diagonal sum of the characters is `|S_R|² - |R|`. -/
lemma offdiag_re_sum {n : ℕ} (R : Finset (Fin n)) (Δ : ℝ) :
    ∑ x ∈ R, ∑ y ∈ R.erase x, (ee (((x : ℝ) - y) * Δ)).re
      = ‖∑ x ∈ R, ee ((x : ℝ) * Δ)‖ ^ 2 - R.card := by
  have hS : ‖∑ x ∈ R, ee ((x : ℝ) * Δ)‖ ^ 2
      = ∑ x ∈ R, ∑ y ∈ R, (ee (((x : ℝ) - y) * Δ)).re := by
    rw [Complex.sq_norm, ← Complex.ofReal_re (Complex.normSq _), ← Complex.mul_conj,
      map_sum, Finset.sum_mul_sum, Complex.re_sum]
    refine Finset.sum_congr rfl (fun x _ => ?_)
    rw [Complex.re_sum]
    refine Finset.sum_congr rfl (fun y _ => ?_)
    rw [ee_mul_conj]; ring_nf
  have hc : (R.card : ℝ) = ∑ x ∈ R, (1 : ℝ) := by simp
  rw [hS, hc, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl (fun x hx => ?_)
  rw [← Finset.add_sum_erase R _ hx]
  simp [ee_zero]

/-- Removing values costs at most their number. -/
lemma sum_sub_le {n : ℕ} (R : Finset (Fin n)) (Δ : ℝ) :
    ‖∑ x ∈ R, ee ((x : ℝ) * Δ)‖ ≤ ‖∑ x : Fin n, ee ((x : ℝ) * Δ)‖ + (univ \ R).card := by
  have h := Finset.sum_sdiff (f := fun x : Fin n => ee ((x : ℝ) * Δ)) (subset_univ R)
  have h2 : ∑ x ∈ R, ee ((x : ℝ) * Δ) =
      ∑ x : Fin n, ee ((x : ℝ) * Δ) - ∑ x ∈ univ \ R, ee ((x : ℝ) * Δ) := by
    rw [← h]; ring
  rw [h2]
  refine (norm_sub_le _ _).trans ?_
  gcongr
  refine (norm_sum_le _ _).trans ?_
  simp [norm_ee]

/-- The dense-set bound (Lemma 4, crude): if `Δ` is far at scale `n+1` and `R` misses at
most `n/16` values of `Fin n`, the off-diagonal sum of `gpair` is at most
`(7/8) r (r-1)`. -/
lemma dense_bound (n : ℕ) (hn : 1 ≤ n) (Δ : ℝ)
    (hfar : 4 / ((n + 1 : ℕ) : ℝ) ≤ Int.fract Δ ∧ Int.fract Δ ≤ 1 - 4 / ((n + 1 : ℕ) : ℝ))
    (R : Finset (Fin n)) (hR : 16 * (univ \ R).card ≤ n) :
    ∑ x ∈ R, ∑ y ∈ R.erase x, gpair Δ (x : ℝ) (y : ℝ)
      ≤ 7 / 8 * (R.card : ℝ) * ((R.card : ℝ) - 1) := by
  set r := R.card with hr
  set d := (univ \ R).card with hd
  have hdr : d + r = n := by
    rw [hd, hr, Finset.card_sdiff_of_subset (subset_univ R), Finset.card_univ, Fintype.card_fin]
    have := Finset.card_le_univ R
    simp at this; omega
  have hsum : ∑ x ∈ R, ∑ y ∈ R.erase x, gpair Δ (x : ℝ) (y : ℝ)
      = 3 / 4 * (r : ℝ) * ((r : ℝ) - 1) + (‖∑ x ∈ R, ee ((x : ℝ) * Δ)‖ ^ 2 - r) / 4 := by
    rw [← offdiag_re_sum]
    simp only [gpair, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, ← Finset.sum_div]
    rw [Finset.sum_congr rfl (fun x hx => by rw [Finset.card_erase_of_mem hx])]
    rw [Finset.sum_const, nsmul_eq_mul]
    rcases Nat.eq_zero_or_pos r with h0 | h0
    · rw [← hr, h0]; simp
    · rw [Nat.cast_sub (by omega)]; push_cast; ring
  have hgeom := geom_bound n (n + 1) (by omega) Δ hfar
  have hsub := sum_sub_le R Δ
  have hnR : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hdR : 16 * (d : ℝ) ≤ n := by exact_mod_cast hR
  have hdrR : (d : ℝ) + r = n := by exact_mod_cast hdr
  have hS : ‖∑ x ∈ R, ee ((x : ℝ) * Δ)‖ ≤ (r : ℝ) / 2 := by
    push_cast at hgeom
    linarith
  rw [hsum]
  have h0 := norm_nonneg (∑ x ∈ R, ee ((x : ℝ) * Δ))
  have hr0 : (0 : ℝ) ≤ r := Nat.cast_nonneg r
  nlinarith [mul_self_le_mul_self h0 hS]

end Conj7
