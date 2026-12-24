import R10O3Main
import R10X4Sq
import R10X5bPar
import R10X0Prog

/-!
# Round 10, leg L14, part 10 (`R10O3Fin`): FB §5's sine weights close case II for `x ∉ {1, m − 1}`
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

/-- the inner sums of X4b at `h ∈ mℤ`, for a separated `i` -/
lemma o3_inner_le {m T : ℕ} (hm : 362 ≤ m) (hT : 1 ≤ T) (ℓ a₀ s i h : ℤ) (hmh : (m : ℤ) ∣ h)
    (hsep : ∀ n : ℤ, 181 ≤ |i * s - n * m|) :
    ‖∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (((i - h : ℤ) : ℝ) * ((ℓ + (a₀ + κ) * s : ℤ) : ℝ) / m)‖
      ≤ 1 / ((T : ℝ) ^ 2 * Real.sin (π * 181 / m) ^ 2) := by
  rw [o3_inner (by omega) T ℓ a₀ s i h hmh, norm_mul, x1_norm_eX, one_mul]
  have hss := o3_sin_sep hm (i * s) hsep
  have hm0 : (0 : ℝ) < m := by have : (362 : ℝ) ≤ m := by exact_mod_cast hm
                               linarith
  have hpos : 0 < Real.sin (π * 181 / m) := by
    apply Real.sin_pos_of_pos_of_lt_pi (by positivity)
    rw [div_lt_iff₀ hm0]; have : (362 : ℝ) ≤ m := by exact_mod_cast hm
    nlinarith [Real.pi_pos]
  have hne : Real.sin (π * (((i * s : ℤ) : ℝ) / (m : ℝ))) ≠ 0 := by
    intro h0; rw [h0, abs_zero] at hss; linarith
  refine (o3_fejer hT hne).trans ?_
  apply one_div_le_one_div_of_le (by positivity)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  rw [← sq_abs (Real.sin (π * (((i * s : ℤ) : ℝ) / (m : ℝ))))]
  exact pow_le_pow_left₀ hpos.le hss 2

lemma o3_inner_le_one {m T : ℕ} (hm : 1 ≤ m) (hT : 1 ≤ T) (ℓ a₀ s i h : ℤ) (hmh : (m : ℤ) ∣ h) :
    ‖∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (((i - h : ℤ) : ℝ) * ((ℓ + (a₀ + κ) * s : ℤ) : ℝ) / m)‖
      ≤ 1 := by
  rw [o3_inner (by omega) T ℓ a₀ s i h hmh, norm_mul, x1_norm_eX, one_mul]
  exact o3_fej_le_one hT _

lemma o3_c_mb {m : ℕ} (hm : 16000000 ≤ m) :
    ‖cSin (((0 : ℤ) : ℝ) - (((m : ℤ) : ℝ)) / ((m : ℝ) + 1))‖ ≤ 0.2124 := by
  have hmr : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hb : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  set u : ℝ := ((0 : ℤ) : ℝ) - (((m : ℤ) : ℝ)) / ((m : ℝ) + 1) with hu
  have hu' : u = -(1 - 1 / ((m : ℝ) + 1)) := by rw [hu]; push_cast; field_simp; ring
  have hq : 1 / ((m : ℝ) + 1) ≤ 1 / 16000000 := one_div_le_one_div_of_le (by norm_num) (by linarith)
  have hq0 : 0 < 1 / ((m : ℝ) + 1) := by positivity
  have hu2 : 2.999999 ≤ 4 * u ^ 2 - 1 := by rw [hu']; nlinarith
  have hne : 1 - 4 * u ^ 2 ≠ 0 := by linarith
  rw [o3_c_norm hne, abs_of_neg (show 1 - 4 * u ^ 2 < 0 by linarith), neg_sub]
  have hc := Real.abs_cos_le_one (π * u)
  have hpi := Real.pi_gt_d6
  have hp : 3.141592 * 2.999999 ≤ π * (4 * u ^ 2 - 1) :=
    mul_le_mul hpi.le hu2 (by norm_num) Real.pi_pos.le
  rw [div_le_iff₀ (by nlinarith)]
  nlinarith

lemma o3_wsum_shift {T : ℕ} (hT : 1 ≤ T) (a₀ : ℤ) :
    ∑ a ∈ Finset.Icc (a₀ - T + 1) (a₀ + T - 1), wT T (a - a₀) = 1 := by
  rw [← x1_wsum hT]
  refine Finset.sum_nbij' (fun a => a - a₀) (fun κ => κ + a₀) ?_ ?_ ?_ ?_ ?_
  · intro a ha; simp only [Finset.mem_Icc, Finset.mem_Ioo] at ha ⊢; omega
  · intro κ hκ; simp only [Finset.mem_Icc, Finset.mem_Ioo] at hκ ⊢; omega
  · intro a _; ring
  · intro κ _; ring
  · intro a _; rfl

lemma o3_Vsq_zero (m x : ℕ) (ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) :
    Vsq m x ε S v 0 = ((∑ a ∈ S, v a : ℝ) : ℂ) := by
  unfold Vsq; push_cast
  refine Finset.sum_congr rfl (fun a _ => ?_)
  simp only [Int.cast_zero, neg_zero, zero_mul, zero_div, x1_eX_zero, mul_one]

lemma o3_DT_nonneg (T : ℕ) (z : ℝ) : 0 ≤ DT T z := by unfold DT; split_ifs <;> positivity

set_option maxHeartbeats 1600000 in
/-- FB §5, the sine weights: case II is impossible for `x ∉ {1, m − 1}` once `|τ| ≤ 15` -/
lemma o3_final {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P) (hod : ¬ Even x)
    {A τ : ℤ} (hτ : Odd τ) (hτ1 : |τ| ≤ 121) (hτ15 : |τ| ≤ 15) (hrel : (x : ℤ) ^ 3 = 4 * P * A + τ)
    (hx' : x ≠ 1 ∧ x ≠ 4 * P - 1)
    {E : ℕ} {ε A' lo hi : ℤ} (W : Window (4 * P) x E ε A' lo hi) (hε : ε = 1 ∨ ε = -1)
    {T : ℕ} (hT : 1 ≤ T) (hTP : T ≤ P) (hTb : 10 * (4 * P + 1) < 267 * T)
    {k₀ a₀ : ℤ} (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) (hA : A' ≤ a₀ - T + 1)
    (hA' : a₀ + T - 1 ≤ A' + E - 5) : False := by
  have hm : 2 ≤ 4 * P := by omega
  have hP1 : 1 ≤ P := by omega
  have hPx := o3_Px hP hP4 hτ hτ1 hrel
  have hcop := o3_cop hP hod hPx
  obtain ⟨A₀, ℓ, hprog⟩ := sq_prog hm hx1 hxm hε
  set S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1) with hS
  set v : ℤ → ℝ := fun a => wT T (a - a₀) *
    Real.sin (π * ((((ℓ + a * ((x ^ 2 % (4 * P) : ℕ) : ℤ)) % ((4 * P : ℕ) : ℤ) : ℤ) : ℝ) / ((4 * P : ℕ) : ℝ)))
    with hv
  have hv0 : ∀ a, 0 ≤ v a := by
    intro a
    have hw : 0 ≤ wT T (a - a₀) := by unfold wT; positivity
    have hm0 : (0 : ℝ) < ((4 * P : ℕ) : ℝ) := by positivity
    have hr0 : (0 : ℤ) ≤ (ℓ + a * ((x ^ 2 % (4 * P) : ℕ) : ℤ)) % ((4 * P : ℕ) : ℤ) :=
      Int.emod_nonneg _ (by omega)
    have hr1 : (ℓ + a * ((x ^ 2 % (4 * P) : ℕ) : ℤ)) % ((4 * P : ℕ) : ℤ) < ((4 * P : ℕ) : ℤ) :=
      Int.emod_lt_of_pos _ (by omega)
    have hr0' : (0 : ℝ) ≤ (((ℓ + a * ((x ^ 2 % (4 * P) : ℕ) : ℤ)) % ((4 * P : ℕ) : ℤ) : ℤ) : ℝ) := by
      exact_mod_cast hr0
    have hr1' : (((ℓ + a * ((x ^ 2 % (4 * P) : ℕ) : ℤ)) % ((4 * P : ℕ) : ℤ) : ℤ) : ℝ) ≤ ((4 * P : ℕ) : ℝ) := by
      have := hr1.le; exact_mod_cast this
    apply mul_nonneg hw
    apply Real.sin_nonneg_of_nonneg_of_le_pi (by positivity)
    rw [mul_div_assoc']; rw [div_le_iff₀ hm0]; nlinarith [Real.pi_pos]
  have hV1 : ∑ a ∈ S, v a ≤ 1 := by
    rw [← o3_wsum_shift hT a₀]
    refine Finset.sum_le_sum (fun a _ => ?_)
    have hw : 0 ≤ wT T (a - a₀) := by unfold wT; positivity
    have := Real.sin_le_one (π * ((((ℓ + a * ((x ^ 2 % (4 * P) : ℕ) : ℤ)) % ((4 * P : ℕ) : ℤ) : ℤ) : ℝ) /
      ((4 * P : ℕ) : ℝ)))
    simp only [hv]; nlinarith
  have C := cert1 hm W hT hlo hhi S (fun a ha => by
    simp only [hS, Finset.mem_Icc] at ha; constructor <;> linarith) v hv0 hV1
  -- X4b at h = 0 and h = m, X4 everywhere, X5b
  have X0 := sq_expand hm hx1 hxm hε hprog hT a₀ false 0
  have Xm := sq_expand hm hx1 hxm hε hprog hT a₀ false ((4 * P : ℕ) : ℤ)
  have X4 := fun h => sq_weight hm hx1 hxm hε hprog hT a₀ false h
  simp only [Bool.false_eq_true, ↓reduceIte] at X0 Xm X4
  rw [← hS, ← hv] at X0 Xm X4
  -- constants
  have hm362 : 362 ≤ 4 * P := by omega
  have hPr : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hm16 : (16000000 : ℝ) ≤ ((4 * P : ℕ) : ℝ) := by push_cast; linarith
  have hT0 : (0 : ℝ) < T := by exact_mod_cast hT
  set D : ℝ := 1 / ((T : ℝ) ^ 2 * Real.sin (π * 181 / ((4 * P : ℕ) : ℝ)) ^ 2) with hD
  have hD0 : 0 ≤ D := by positivity
  have hsep : ∀ i : ℤ, 1 ≤ |i| → |i| ≤ 35 → ∀ n : ℤ,
      181 ≤ |i * ((x ^ 2 % (4 * P) : ℕ) : ℤ) - n * ((4 * P : ℕ) : ℤ)| :=
    fun i h1 h2 n => o3_sep hP hP4 hx1 hxm hod hτ hτ15 hrel hx' i h1 h2 n
  have hVle : ∀ h, ‖Vsq (4 * P) x ε S v h‖ ≤ 1 := fun h => (x1_norm_V ε S v hv0 h).trans hV1
  -- V(0) ≥ 2/π − 1.29 D − (2/π)/69
  set H0 : ℤ → ℝ := fun i => if i = 0 then 0 else
    ‖cSin ((i : ℝ) - 0)‖ * (if |i| ≤ 35 then D else 1) with hH0
  have hH0n : ∀ i, 0 ≤ H0 i := by
    intro i; simp only [hH0]; split_ifs <;> positivity
  have T0 := o3_three (t := 0) (by norm_num) H0 hH0n hD0 (B0 := 0)
    (by simp [hH0])
    (fun i h1 h2 => by
      have hi0 : i ≠ 0 := by intro h; rw [h] at h1; simp at h1
      simp only [hH0, if_neg hi0, if_pos h2]; rw [mul_comm])
    (fun i h36 => by
      have hi0 : i ≠ 0 := by intro h; rw [h] at h36; simp at h36
      have hi35 : ¬ |i| ≤ 35 := by omega
      simp only [hH0, if_neg hi0, if_neg hi35, mul_one]
      exact o3_c_tail (by norm_num) i h36)
  have hV0 : 2 / π - D * 1.29 - 2 / π / 69 ≤ ∑ a ∈ S, v a := by
    have hn := o3_norm_hasSum_sub X0 H0 (fun i hi => by
      beta_reduce
      rw [norm_mul]
      have e : ((i : ℝ) - ((0 : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) = (i : ℝ) - 0 := by simp
      rw [e]
      simp only [hH0, if_neg hi]
      apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
      split_ifs with h35
      · exact o3_inner_le hm362 hT ℓ a₀ _ i 0 (dvd_zero _) (hsep i (by
          rcases le_or_gt 1 |i| with h | h
          · exact h
          · exfalso; exact absurd (Int.one_le_abs hi) (not_le.mpr h)) h35)
      · exact o3_inner_le_one (by omega) hT ℓ a₀ _ i 0 (dvd_zero _)) (hH0n 0) T0.1
    have hf0 : (cSin (((0 : ℤ) : ℝ) - ((0 : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) *
        ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (((0 - 0 : ℤ) : ℝ) *
          ((ℓ + (a₀ + κ) * ((x ^ 2 % (4 * P) : ℕ) : ℤ) : ℤ) : ℝ) / ((4 * P : ℕ) : ℝ))) = ((2 / π : ℝ) : ℂ) := by
      simp only [Int.cast_zero, zero_div, sub_zero, sub_self, zero_mul, x1_eX_zero, mul_one]
      rw [o3_c_zero, ← Complex.ofReal_sum, x1_wsum hT, Complex.ofReal_one, mul_one]
    have he0 : eX (((0 : ℤ) : ℝ) * (A₀ : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) = 1 := by
      simp only [Int.cast_zero, zero_mul, zero_div, x1_eX_zero]
    beta_reduce at hn
    rw [hf0, he0, one_mul, o3_Vsq_zero, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] at hn
    have := (abs_le.mp (hn.trans T0.2)).1
    linarith
  -- |V(m)| ≤ |c(−m/b)| + 1.29 D + (2/π)/69
  set t : ℝ := (((4 * P : ℕ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1) with ht
  have ht1 : |t| ≤ 1 := by
    rw [ht, abs_of_nonneg (by positivity), div_le_one (by positivity)]; push_cast; linarith
  set H1 : ℤ → ℝ := fun i => ‖cSin ((i : ℝ) - t)‖ * (if i ≠ 0 ∧ |i| ≤ 35 then D else 1) with hH1
  have hH1n : ∀ i, 0 ≤ H1 i := by intro i; simp only [hH1]; split_ifs <;> positivity
  have T1 := o3_three ht1 H1 hH1n hD0 (B0 := ‖cSin (((0 : ℤ) : ℝ) - t)‖)
    (by simp only [hH1, ne_eq, not_true_eq_false, false_and, if_false, mul_one]; exact le_rfl)
    (fun i h1 h2 => by
      have hi0 : i ≠ 0 := by intro h; rw [h] at h1; simp at h1
      simp only [hH1, if_pos (And.intro hi0 h2)]; rw [mul_comm])
    (fun i h36 => by
      have hi35 : ¬ (i ≠ 0 ∧ |i| ≤ 35) := by omega
      simp only [hH1, if_neg hi35, mul_one]
      exact o3_c_tail ht1 i h36)
  have hVm : ‖Vsq (4 * P) x ε S v ((4 * P : ℕ) : ℤ)‖ ≤ ‖cSin (((0 : ℤ) : ℝ) - t)‖ + D * 1.29 + 2 / π / 69 := by
    have hn := o3_norm_hasSum Xm H1 (fun i => by
      beta_reduce
      rw [norm_mul]
      simp only [hH1]
      apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
      split_ifs with h35
      · exact o3_inner_le hm362 hT ℓ a₀ _ i _ (dvd_refl _) (hsep i (by
          rcases le_or_gt 1 |i| with h | h
          · exact h
          · exfalso; exact absurd (Int.one_le_abs h35.1) (not_le.mpr h)) h35.2)
      · exact o3_inner_le_one (by omega) hT ℓ a₀ _ i _ (dvd_refl _)) T1.1
    rw [norm_mul, x1_norm_eX, one_mul] at hn
    exact hn.trans T1.2
  have hcm := o3_c_mb (m := 4 * P) (by omega)
  -- the majorant (X4) and its mass (X5b)
  set Maj : ℤ → ℝ := fun h => ∑' i : ℤ, ‖cSin ((i : ℝ) - (h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))‖ *
    DT T (((h : ℝ) - i) * ((x ^ 2 % (4 * P) : ℕ) : ℝ) / ((4 * P : ℕ) : ℝ)) with hMaj
  have hMaj0 : ∀ h, 0 ≤ Maj h := fun h => tsum_nonneg (fun i => mul_nonneg (norm_nonneg _) (o3_DT_nonneg _ _))
  have hscop : Nat.Coprime (x ^ 2 % (4 * P)) (4 * P) := by
    unfold Nat.Coprime; rw [← Nat.gcd_rec]; exact Nat.Coprime.pow_right 2 hcop
  have X5 := sq_mass_par (m := 4 * P) hm (by exact ⟨2 * P, by ring⟩) hT (by omega) hscop cSin 1.29
    (fun t => o3_hL (m := 4 * P) (by omega) t)
  set R : ℝ := √((4 * P : ℕ) : ℝ) with hR
  set γ : ℤ → ℝ := fun h => if Even h then 1 / √2 else 1 with hγ
  have hγ0 : ∀ h, 0 ≤ γ h := by intro h; simp only [hγ]; split_ifs <;> positivity
  have hX5 : ∑' h : ℤ, Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * (γ h * Maj h) ≤
      (1 + 1 / √2) / 2 * 1.29 * ((4 * P : ℕ) : ℝ) / T := by
    refine le_of_eq_of_le (tsum_congr (fun h => ?_)) X5
    simp only [hγ, hMaj]; ring
  have hsplit := o3_split hP1
    (fun h => Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖)
    (fun h => R / T * (Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * (γ h * Maj h)))
    (fun h => by positivity [x1_Fmin_nonneg ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))])
    (fun h => by
      have := x1_Fmin_nonneg ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))
      have := hγ0 h; have := hMaj0 h; positivity)
    (2 * Fmin ((((4 * P : ℕ) : ℝ)) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Vsq (4 * P) x ε S v ((4 * P : ℕ) : ℤ)‖)
    (16 / (T : ℝ) ^ 2) (by positivity)
    (fun h h0 hlt hPh => by
      have hU := o3_UA hP hx1 hcop hT hTP k₀ h h0 hlt hPh
      have hF := x1_Fmin_nonneg ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))
      have hV := X4 h
      calc Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖
          ≤ Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ((if Even h then 1 / √2 else 1) * R / T) * Maj h := by
            gcongr
        _ = _ := by simp only [hγ]; ring)
    (fun h h0 hlt hPh h4 h4' => by
      have hU := o3_UB hP hP4 hx1 hod hT k₀ hτ1 hrel h h0 hlt hPh h4 h4'
      have hF := o3_Fmin_le_half ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))
      calc Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖
          ≤ (1 / 2) * (32 / (T : ℝ) ^ 2) * 1 := by
            apply mul_le_mul (mul_le_mul hF hU (norm_nonneg _) (by norm_num)) (hVle h) (norm_nonneg _)
              (by positivity)
        _ = 16 / (T : ℝ) ^ 2 := by ring)
    (by
      have e1 : (4 * (P : ℤ)) = ((4 * P : ℕ) : ℤ) := by push_cast; ring
      rw [e1]
      have hneg : ((-((4 * P : ℕ) : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1) =
          -((((4 * P : ℕ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) := by push_cast; ring
      rw [hneg, x1_Fmin_neg, o3_V_neg, show ((((4 * P : ℕ) : ℤ) : ℝ)) = (((4 * P : ℕ) : ℝ)) by push_cast; rfl]
      have hF0 := x1_Fmin_nonneg ((((4 * P : ℕ) : ℝ)) / (((4 * P : ℕ) : ℝ) + 1))
      have u1 := x1_norm_U (m := 4 * P) (x := x) hT k₀ ((4 * P : ℕ) : ℤ)
      have u2 := x1_norm_U (m := 4 * P) (x := x) hT k₀ (-((4 * P : ℕ) : ℤ))
      have hVn := norm_nonneg (Vsq (4 * P) x ε S v ((4 * P : ℕ) : ℤ))
      have a1 := mul_le_mul_of_nonneg_left u1 hF0
      have a2 := mul_le_mul_of_nonneg_left u2 hF0
      have b1 := mul_le_mul_of_nonneg_right a1 hVn
      have b2 := mul_le_mul_of_nonneg_right a2 hVn
      linarith)
  have hg : ∑ h ∈ (Finset.Ioo (-2 * ((4 * P : ℕ) : ℤ)) (2 * ((4 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0),
      R / T * (Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * (γ h * Maj h)) ≤
      R / T * ((1 + 1 / √2) / 2 * 1.29 * ((4 * P : ℕ) : ℝ) / T) := by
    rw [← Finset.mul_sum]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    exact (o3_sum_le_tsum (4 * P) (fun h => γ h * Maj h) (fun h => mul_nonneg (hγ0 h) (hMaj0 h)) _).trans hX5
  -- the numbers
  have hR2 : R ^ 2 = ((4 * P : ℕ) : ℝ) := Real.sq_sqrt (Nat.cast_nonneg _)
  have hR4 : 4000 ≤ R := by
    rw [hR, show (4000 : ℝ) = √(16000000) by
      rw [show (16000000 : ℝ) = 4000 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt hm16
  set b : ℝ := ((4 * P : ℕ) : ℝ) + 1 with hb
  have hTb' : 10 * b < 267 * T := by rw [hb]; exact_mod_cast hTb
  have hmed := o3_num_med hR4 (by rw [hR2, hb]; linarith) hTb' hT0
  have hQ : R * ((4 * P : ℕ) : ℝ) / (T : ℝ) ^ 2 ≤ 0.17825 := by
    refine le_trans ?_ hmed
    apply div_le_div_of_nonneg_right _ (by positivity)
    apply mul_le_mul_of_nonneg_left (by rw [hb]; linarith) (by positivity)
  have hDle : D ≤ 0.00221 := by
    have hs := o3_num_D (T := T) (b := b) hm16 (by rw [hb]; linarith) hTb'
    have hpos : 0 < (T : ℝ) * Real.sin (π * 181 / ((4 * P : ℕ) : ℝ)) := by linarith
    have hsq : (21.29 : ℝ) ^ 2 ≤ ((T : ℝ) * Real.sin (π * 181 / ((4 * P : ℕ) : ℝ))) ^ 2 :=
      pow_le_pow_left₀ (by norm_num) hs 2
    have e : (T : ℝ) ^ 2 * Real.sin (π * 181 / ((4 * P : ℕ) : ℝ)) ^ 2 =
        ((T : ℝ) * Real.sin (π * 181 / ((4 * P : ℕ) : ℝ))) ^ 2 := by ring
    rw [hD, e, div_le_iff₀ (pow_pos hpos 2)]
    linarith
  have hFm := o3_F_mb (m := 4 * P) (by omega)
  have hF2 : 2 * Fmin ((((4 * P : ℕ) : ℝ)) / b) ≤ 1 / 2 + 1 / b := by
    rw [← hb] at hFm; rw [show 2 / b = 2 * (1 / b) by ring] at hFm; linarith
  have hb16 : (16000000 : ℝ) ≤ b := by rw [hb]; linarith
  have hTT : (100000 : ℝ) ≤ T := by linarith
  have hgeq : R / T * ((1 + 1 / √2) / 2 * 1.29 * ((4 * P : ℕ) : ℝ) / T) =
      (1 + 1 / √2) / 2 * 1.29 * (R * ((4 * P : ℕ) : ℝ) / (T : ℝ) ^ 2) := by
    field_simp
  rw [hgeq] at hg
  exact o3_num_final hD0 hDle hcm hb16 hTT (by positivity) hQ hF2
    (by have := x1_Fmin_nonneg ((((4 * P : ℕ) : ℝ)) / b); positivity) hV0 (norm_nonneg _) hVm
    (by linarith)

end F12S.R10
