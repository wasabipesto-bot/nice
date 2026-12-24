import R10O3Num
import R10O3V
import R10O3Sep
import R10X2Median

/-!
# Round 10, leg L14, part 9 (`R10O3Main`): FB §5's first step, `|τ| ≤ 15` (median weights)
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

lemma o3_Fmin_le_half (t : ℝ) : Fmin t ≤ 1 / 2 := by
  unfold Fmin
  split_ifs with h
  · have := Real.sin_le (mul_nonneg Real.pi_pos.le (abs_nonneg t))
    have : Real.sin (π * |t|) / π ≤ |t| := by
      rw [div_le_iff₀ Real.pi_pos]; linarith
    linarith
  · norm_num

lemma o3_F_mb {m : ℕ} (hm : 1 ≤ m) : Fmin ((m : ℝ) / ((m : ℝ) + 1)) ≤ (1 + 2 / ((m : ℝ) + 1)) / 4 := by
  have hb : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have ht0 : 0 ≤ (m : ℝ) / ((m : ℝ) + 1) := by positivity
  have ht1 : (m : ℝ) / ((m : ℝ) + 1) ≤ 2 := by
    rw [div_le_iff₀ hb]; linarith
  rw [x1_Fmin_of_le ht0 ht1]
  have hs : Real.sin (π * ((m : ℝ) / ((m : ℝ) + 1))) = Real.sin (π / ((m : ℝ) + 1)) := by
    rw [← Real.sin_pi_sub]; congr 1; field_simp; ring
  rw [hs]
  have hle := Real.sin_le (by positivity : (0:ℝ) ≤ π / ((m : ℝ) + 1))
  have : Real.sin (π / ((m : ℝ) + 1)) / π ≤ 1 / ((m : ℝ) + 1) := by
    rw [div_le_iff₀ Real.pi_pos]; rw [div_mul_eq_mul_div, one_mul]; linarith
  have e : (m : ℝ) / ((m : ℝ) + 1) = 1 - 1 / ((m : ℝ) + 1) := by field_simp; ring
  rw [e]
  have : 2 / ((m : ℝ) + 1) = 1 / ((m : ℝ) + 1) + 1 / ((m : ℝ) + 1) := by ring
  linarith

lemma o3_V_neg (m x : ℕ) (ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (h : ℤ) :
    ‖Vsq m x ε S v (-h)‖ = ‖Vsq m x ε S v h‖ := by
  have : Vsq m x ε S v (-h) = starRingEnd ℂ (Vsq m x ε S v h) := by
    unfold Vsq
    rw [map_sum]
    refine Finset.sum_congr rfl (fun a _ => ?_)
    rw [map_mul, Complex.conj_ofReal]
    congr 1
    unfold eX
    rw [← Complex.exp_conj]
    congr 1
    simp only [map_mul, map_ofNat, Complex.conj_ofReal, Complex.conj_I]
    push_cast; ring
  rw [this, Complex.norm_conj]

lemma o3_Px {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) {A τ : ℤ} (hτ : Odd τ) (hτ1 : |τ| ≤ 121)
    (hrel : (x : ℤ) ^ 3 = 4 * P * A + τ) : ¬ P ∣ x := by
  intro hd
  have h1 : (P : ℤ) ∣ (x : ℤ) ^ 3 := (Int.natCast_dvd_natCast.mpr hd).trans (dvd_pow_self _ (by norm_num))
  have h2 : (P : ℤ) ∣ τ := by
    have : τ = (x : ℤ) ^ 3 - P * (4 * A) := by rw [hrel]; ring
    rw [this]; exact dvd_sub h1 (dvd_mul_right _ _)
  have h3 := Int.eq_zero_of_abs_lt_dvd h2 (by
    have : (121 : ℤ) < P := by have : (4000000 : ℤ) ≤ P := by exact_mod_cast hP4
                               linarith
    linarith)
  rw [h3] at hτ
  rcases hτ with ⟨k, hk⟩; omega

/-- `|U(h)| ≤ γ(h)√m/T` for every `h ≠ 0`, `|h| < 2m`, `P ∤ h` -/
lemma o3_UA {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hcop : Nat.Coprime (4 * P) x) (hT : 1 ≤ T)
    (hTP : T ≤ P) (k₀ : ℤ) (h : ℤ) (h0 : h ≠ 0) (hlt : |h| < 8 * P) (hPh : ¬ (P : ℤ) ∣ h) :
    ‖Ucube (4 * P) x T k₀ h‖ ≤ (if Even h then 1 / √2 else 1) * √((4 * P : ℕ) : ℝ) / T := by
  set n := h.natAbs with hn
  have hn1 : 1 ≤ n := by omega
  have hn2 : n ≤ 2 * (4 * P) - 1 := by
    have : (n : ℤ) = |h| := Int.natCast_natAbs h
    omega
  have hPn : ¬ P ∣ n := fun hd => hPh (Int.natCast_dvd.mpr hd)
  have hU := o3_U_gen hP hx1 hcop hT hTP k₀ hn1 hn2 hPn
  have hev : Even h ↔ Even n := Int.natAbs_even.symm
  rcases Int.natAbs_eq h with e | e
  · rw [e, ← hn]; simp only [hev] at *; convert hU using 2; simp [Int.even_coe_nat]
  · rw [e, ← hn, o3_U_neg]
    have : Even (-(n : ℤ)) ↔ Even n := by rw [even_neg]; exact Int.even_coe_nat n
    rw [if_congr this rfl rfl]; exact hU

/-- `|U(h)| ≤ 32/T²` at the frequencies `h = ±jP`, `j ∈ {1,2,3,5,6,7}` -/
lemma o3_UB {P x T : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hod : ¬ Even x) (hT : 1 ≤ T)
    (k₀ : ℤ) {A τ : ℤ} (hτ1 : |τ| ≤ 121) (hrel : (x : ℤ) ^ 3 = 4 * P * A + τ)
    (h : ℤ) (h0 : h ≠ 0) (hlt : |h| < 8 * P) (hPh : (P : ℤ) ∣ h) (h4 : h ≠ 4 * P) (h4' : h ≠ -(4 * P)) :
    ‖Ucube (4 * P) x T k₀ h‖ ≤ 32 / (T : ℝ) ^ 2 := by
  obtain ⟨k, hk⟩ := hPh
  have hP1 : (1 : ℤ) ≤ P := by exact_mod_cast hP.one_lt.le
  have hk7 : |k| ≤ 7 := by
    rw [hk, abs_mul, abs_of_pos (by linarith : (0:ℤ) < P)] at hlt
    by_contra hc; push Not at hc
    nlinarith
  have hk0 : k ≠ 0 := by rintro rfl; simp at hk; exact h0 hk
  have hk4 : k ≠ 4 := by rintro rfl; exact h4 (by rw [hk]; ring)
  have hk4' : k ≠ -4 := by rintro rfl; exact h4' (by rw [hk]; ring)
  set j := k.natAbs with hj
  have hjv : j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 5 ∨ j = 6 ∨ j = 7 := by
    have : (j : ℤ) = |k| := Int.natCast_natAbs k
    omega
  have hU := o3_U_jP hP hP4 hx1 hod hT k₀ hτ1 hrel j hjv
  rcases Int.natAbs_eq k with e | e
  · rw [hk, e, ← hj, show (P : ℤ) * (j : ℤ) = ((j * P : ℕ) : ℤ) by push_cast; ring]; exact hU
  · rw [hk, e, ← hj, show (P : ℤ) * -(j : ℤ) = -((j * P : ℕ) : ℤ) by push_cast; ring, o3_U_neg]; exact hU

/-- the finite-support partial sums of a weight `F(h/b)·a(h)` are below its `tsum` -/
lemma o3_sum_le_tsum (m : ℕ) (a : ℤ → ℝ) (ha : ∀ h, 0 ≤ a h) (s : Finset ℤ) :
    ∑ h ∈ s, Fmin ((h : ℝ) / ((m : ℝ) + 1)) * a h ≤ ∑' h : ℤ, Fmin ((h : ℝ) / ((m : ℝ) + 1)) * a h := by
  have hb : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hsum : Summable (fun h : ℤ => Fmin ((h : ℝ) / ((m : ℝ) + 1)) * a h) := by
    apply summable_of_ne_finset_zero (s := Finset.Icc (-(2 * ((m : ℤ) + 1))) (2 * ((m : ℤ) + 1)))
    intro h hh
    simp only [Finset.mem_Icc, not_and_or, not_le] at hh
    rw [x1_Fmin_out, zero_mul]
    rw [abs_div, abs_of_pos hb, le_div_iff₀ hb]
    rcases hh with hh | hh
    · have : (h : ℝ) < -(2 * ((m : ℝ) + 1)) := by exact_mod_cast hh
      rw [le_abs']; left; linarith
    · have : 2 * ((m : ℝ) + 1) < (h : ℝ) := by exact_mod_cast hh
      rw [le_abs']; right; linarith
  exact hsum.sum_le_tsum s (fun h _ => mul_nonneg (x1_Fmin_nonneg _) (ha h))

/-- FB §5, first step: with the median weights, `|τ| ≥ 17` contradicts X1 -/
lemma o3_tau15 {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P) (hod : ¬ Even x)
    {A τ : ℤ} (hτ : Odd τ) (hτ1 : |τ| ≤ 121) (hrel : (x : ℤ) ^ 3 = 4 * P * A + τ)
    {E : ℕ} {ε A' lo hi : ℤ} (W : Window (4 * P) x E ε A' lo hi) (hε : ε = 1 ∨ ε = -1)
    {T : ℕ} (hT : 1 ≤ T) (hTP : T ≤ P) (hTb : 10 * (4 * P + 1) < 267 * T)
    {k₀ a₀ : ℤ} (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) (hA : A' ≤ a₀ - T + 1)
    (hA' : a₀ + T - 1 ≤ A' + E - 5) : |τ| ≤ 15 := by
  by_contra hbig
  push Not at hbig
  have h17 : 17 ≤ |τ| := by
    obtain ⟨k, hk⟩ := hτ
    rw [hk] at hbig ⊢
    rcases lt_abs.mp hbig with h | h
    · rw [le_abs]; left; omega
    · rw [le_abs]; right; omega
  have hm : 2 ≤ 4 * P := by omega
  have hP1 : 1 ≤ P := by omega
  have hPx := o3_Px hP hP4 hτ hτ1 hrel
  have hcop := o3_cop hP hod hPx
  obtain ⟨S, v, hSr, hv0, hv1, hmass⟩ := median_mass hm hx1 hxm hε W hT hA hA'
  have C := cert1 hm W hT hlo hhi S (fun a ha => ⟨by linarith [(hSr a ha).1], by linarith [(hSr a ha).2]⟩)
    v hv0 hv1.le
  rw [hv1] at C
  set b : ℝ := ((4 * P : ℕ) : ℝ) + 1 with hb
  set R : ℝ := √((4 * P : ℕ) : ℝ) with hR
  have hT0 : (0 : ℝ) < T := by exact_mod_cast hT
  have hVle : ∀ h, ‖Vsq (4 * P) x ε S v h‖ ≤ 1 := fun h => (x1_norm_V ε S v hv0 h).trans hv1.le
  set D := DT T ((τ : ℝ) / (4 * P)) with hD
  have hsplit := o3_split hP1
    (fun h => Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖)
    (fun h => R / T * (Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Vsq (4 * P) x ε S v h‖))
    (fun h => by positivity [x1_Fmin_nonneg ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))])
    (fun h => by positivity [x1_Fmin_nonneg ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))])
    (2 * Fmin ((((4 * P : ℕ) : ℝ)) / (((4 * P : ℕ) : ℝ) + 1)) * D) (16 / (T : ℝ) ^ 2) (by positivity)
    (fun h h0 hlt hPh => by
      have hU := o3_UA hP hx1 hcop hT hTP k₀ h h0 hlt hPh
      have hγ : (if Even h then 1 / √2 else 1) ≤ (1 : ℝ) := by
        split_ifs
        · rw [div_le_one (by positivity)]; exact Real.one_le_sqrt.mpr (by norm_num)
        · exact le_rfl
      have hU' : ‖Ucube (4 * P) x T k₀ h‖ ≤ R / T := by
        refine hU.trans ?_
        rw [mul_div_assoc]
        have : 0 ≤ R / T := by positivity
        nlinarith
      have hF := x1_Fmin_nonneg ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))
      calc Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖
          ≤ Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * (R / T) * ‖Vsq (4 * P) x ε S v h‖ := by gcongr
        _ = _ := by ring)
    (fun h h0 hlt hPh h4 h4' => by
      have hU := o3_UB hP hP4 hx1 hod hT k₀ hτ1 hrel h h0 hlt hPh h4 h4'
      have hF := o3_Fmin_le_half ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))
      have hF0 := x1_Fmin_nonneg ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))
      calc Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖
          ≤ (1 / 2) * (32 / (T : ℝ) ^ 2) * 1 := by
            apply mul_le_mul (mul_le_mul hF hU (norm_nonneg _) (by norm_num)) (hVle h) (norm_nonneg _)
              (by positivity)
        _ = 16 / (T : ℝ) ^ 2 := by ring)
    (by
      have hUm := o3_U_m hP hx1 hT k₀ hrel
      have e1 : (4 * (P : ℤ)) = ((4 * P : ℕ) : ℤ) := by push_cast; ring
      rw [e1, o3_U_neg, hUm]
      have hneg : ((-((4 * P : ℕ) : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1) =
          -((((4 * P : ℕ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) := by push_cast; ring
      rw [hneg, x1_Fmin_neg, show ((((4 * P : ℕ) : ℤ) : ℝ)) = (((4 * P : ℕ) : ℝ)) by push_cast; rfl]
      have hD0 : 0 ≤ D := by
        rw [hD]; unfold DT; split_ifs <;> positivity
      have hF0 := x1_Fmin_nonneg ((((4 * P : ℕ) : ℝ)) / (((4 * P : ℕ) : ℝ) + 1))
      have a1 := mul_le_mul_of_nonneg_left (hVle ((4 * P : ℕ) : ℤ)) (mul_nonneg hF0 hD0)
      have a2 := mul_le_mul_of_nonneg_left (hVle (-((4 * P : ℕ) : ℤ))) (mul_nonneg hF0 hD0)
      nlinarith)
  -- the mass of the median weights
  have hg : ∑ h ∈ (Finset.Ioo (-2 * ((4 * P : ℕ) : ℤ)) (2 * ((4 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0),
      R / T * (Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Vsq (4 * P) x ε S v h‖) ≤ R / T * (2 * b / T) := by
    rw [← Finset.mul_sum]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    refine (o3_sum_le_tsum (4 * P) (fun h => ‖Vsq (4 * P) x ε S v h‖) (fun h => norm_nonneg _) _).trans ?_
    exact hmass
  -- numbers
  have hPr : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hm16 : (16000000 : ℝ) ≤ ((4 * P : ℕ) : ℝ) := by push_cast; linarith
  have hR2 : R ^ 2 = ((4 * P : ℕ) : ℝ) := Real.sq_sqrt (Nat.cast_nonneg _)
  have hR4 : 4000 ≤ R := by
    rw [hR, show (4000 : ℝ) = √(16000000) by
      rw [show (16000000 : ℝ) = 4000 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt hm16
  have hTb' : 10 * b < 267 * T := by rw [hb]; exact_mod_cast hTb
  have hmed := o3_num_med hR4 (by rw [hR2, hb]; linarith) hTb' hT0
  have hDle : D ≤ 1 / 4 := by
    have hs := o3_num_tau (T := T) (b := b) (τ := (τ : ℝ)) (m := ((4 * P : ℕ) : ℝ)) hm16 (by rw [hb]; linarith) hTb'
      (by exact_mod_cast h17) (by exact_mod_cast hτ1)
    have hsne : Real.sin (π * ((τ : ℝ) / ((4 * P : ℕ) : ℝ))) ≠ 0 := by
      intro h0; rw [h0, abs_zero, mul_zero] at hs; linarith
    have := o3_DT_le T hsne
    have e : ((τ : ℝ) / (4 * P)) = (τ : ℝ) / ((4 * P : ℕ) : ℝ) := by push_cast; ring
    rw [hD, e]
    refine this.trans ?_
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    have : 4 ≤ ((T : ℝ) * |Real.sin (π * ((τ : ℝ) / ((4 * P : ℕ) : ℝ)))|) ^ 2 := by nlinarith
    rw [mul_pow, sq_abs] at this
    linarith
  have hFm := o3_F_mb (m := 4 * P) (by omega)
  have hTT : (100000 : ℝ) ≤ T := by nlinarith
  have hb16 : (16000000 : ℝ) ≤ b := by rw [hb]; linarith
  have hD0 : 0 ≤ D := by rw [hD]; unfold DT; split_ifs <;> positivity
  have hRT : R / T * (2 * b / T) = 2 * (R * b / T ^ 2) := by field_simp
  have h1b : 2 / b ≤ 2 / 16000000 := div_le_div_of_nonneg_left (by norm_num) (by norm_num) hb16
  have hT2 : 16 / (T : ℝ) ^ 2 ≤ 16 / 10 ^ 10 := by
    apply div_le_div_of_nonneg_left (by norm_num) (by norm_num); nlinarith
  have hb3 : 8 / b ^ 3 ≤ 8 / 16000000 ^ 3 := by
    apply div_le_div_of_nonneg_left (by norm_num) (by norm_num)
    exact pow_le_pow_left₀ (by norm_num) hb16 3
  have hFD : 2 * Fmin ((((4 * P : ℕ) : ℝ)) / (((4 * P : ℕ) : ℝ) + 1)) * D ≤ 2 * ((1 + 2 / 16000000) / 4) * (1 / 4) := by
    have hF0 := x1_Fmin_nonneg ((((4 * P : ℕ) : ℝ)) / (((4 * P : ℕ) : ℝ) + 1))
    have : Fmin ((((4 * P : ℕ) : ℝ)) / (((4 * P : ℕ) : ℝ) + 1)) ≤ (1 + 2 / 16000000) / 4 := by
      refine hFm.trans ?_; rw [← hb]; linarith
    have := mul_le_mul this hDle hD0 (by norm_num)
    linarith
  rw [← hb] at hsplit hg hFD
  linarith

end F12S.R10
