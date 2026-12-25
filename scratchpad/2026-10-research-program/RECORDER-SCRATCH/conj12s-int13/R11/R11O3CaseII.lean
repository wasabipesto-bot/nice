import R11O3a
import R10O3Ends

/-!
# Round 11, leg L15 (`R11O3CaseII`): O3 `odd_caseII8` (EB §§1.1, 1.3; E8 §4.3 for the digits `1`, `m − 1`)

Case II, `x³ = 8PA + τ` with `τ` odd and `|τ| ≤ 300`, is impossible for an odd digit with an end `≥ E8 P`:
* `x ∈ {1, m − 1}`: direct digit collisions from the concrete ends (round 10's `o3_ends`, any `m ≥ 8`, `E ≥ 9`);
* otherwise the window `Window.high`/`Window.low` with `T = ⌊(E − 5)/2⌋`; the median step gives `|τ| ≤ 15`
  (`l15_tau15`), the separation `|i·s|ₘ ≥ 181` (`l15_sep`), and the sine weights (X4b, X5b, X1, round 10's
  `o3_hL` with the sum `1.29`) give `V(0)/2 > .3122 > .3086 ≥` the cost (`l15_final`, through round 10's scalar
  lemma `o3_num_final`; the inactive frequencies cost `31·64/T² ≤ 15·16/10¹⁰`). The final inequality is proved
  as one chain; EB's intermediate step "cost < .196" is never used (design Part 2.3, audit note N1).
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

set_option maxHeartbeats 1600000 in
/-- EB §1.3, the sine weights: case II is impossible for `x ∉ {1, m − 1}` once `|τ| ≤ 15` -/
lemma l15_final {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hod : ¬ Even x)
    {A τ : ℤ} (hτ : Odd τ) (hτ1 : |τ| ≤ 300) (hτ15 : |τ| ≤ 15) (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ)
    (hx' : x ≠ 1 ∧ x ≠ 8 * P - 1)
    {E : ℕ} {ε A' lo hi : ℤ} (W : Window (8 * P) x E ε A' lo hi) (hε : ε = 1 ∨ ε = -1)
    {T : ℕ} (hT : 1 ≤ T) (hTP : T ≤ P) (hTb : 10 * (8 * P + 1) < 267 * T)
    {k₀ a₀ : ℤ} (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) (hA : A' ≤ a₀ - T + 1)
    (hA' : a₀ + T - 1 ≤ A' + E - 5) : False := by
  have hm : 2 ≤ 8 * P := by omega
  have hP1 : 1 ≤ P := by omega
  have hPx := l15_Px hP hP2 hτ hτ1 hrel
  have hcop := l15_cop hP hod hPx
  obtain ⟨A₀, ℓ, hprog⟩ := sq_prog hm hx1 hxm hε
  set S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1) with hS
  set v : ℤ → ℝ := fun a => wT T (a - a₀) *
    Real.sin (π * ((((ℓ + a * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) : ℤ) : ℝ) / ((8 * P : ℕ) : ℝ)))
    with hv
  have hv0 : ∀ a, 0 ≤ v a := by
    intro a
    have hw : 0 ≤ wT T (a - a₀) := by unfold wT; positivity
    have hm0 : (0 : ℝ) < ((8 * P : ℕ) : ℝ) := by positivity
    have hr0 : (0 : ℤ) ≤ (ℓ + a * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) :=
      Int.emod_nonneg _ (by omega)
    have hr1 : (ℓ + a * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) < ((8 * P : ℕ) : ℤ) :=
      Int.emod_lt_of_pos _ (by omega)
    have hr0' : (0 : ℝ) ≤ (((ℓ + a * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) : ℤ) : ℝ) := by
      exact_mod_cast hr0
    have hr1' : (((ℓ + a * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) : ℤ) : ℝ) ≤ ((8 * P : ℕ) : ℝ) := by
      have := hr1.le; exact_mod_cast this
    apply mul_nonneg hw
    apply Real.sin_nonneg_of_nonneg_of_le_pi (by positivity)
    rw [mul_div_assoc']; rw [div_le_iff₀ hm0]; nlinarith [Real.pi_pos]
  have hV1 : ∑ a ∈ S, v a ≤ 1 := by
    rw [← o3_wsum_shift hT a₀]
    refine Finset.sum_le_sum (fun a _ => ?_)
    have hw : 0 ≤ wT T (a - a₀) := by unfold wT; positivity
    have := Real.sin_le_one (π * ((((ℓ + a * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) : ℤ) : ℝ) /
      ((8 * P : ℕ) : ℝ)))
    simp only [hv]; nlinarith
  have C := cert1 hm W hT hlo hhi S (fun a ha => by
    simp only [hS, Finset.mem_Icc] at ha; constructor <;> linarith) v hv0 hV1
  -- X4b at h = 0 and h = m, X4 everywhere, X5b
  have X0 := sq_expand hm hx1 hxm hε hprog hT a₀ false 0
  have Xm := sq_expand hm hx1 hxm hε hprog hT a₀ false ((8 * P : ℕ) : ℤ)
  have X4 := fun h => sq_weight hm hx1 hxm hε hprog hT a₀ false h
  simp only [Bool.false_eq_true, ↓reduceIte] at X0 Xm X4
  rw [← hS, ← hv] at X0 Xm X4
  -- constants
  have hm362 : 362 ≤ 8 * P := by omega
  have hPr : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hm16 : (16000000 : ℝ) ≤ ((8 * P : ℕ) : ℝ) := by push_cast; linarith
  have hT0 : (0 : ℝ) < T := by exact_mod_cast hT
  set D : ℝ := 1 / ((T : ℝ) ^ 2 * Real.sin (π * 181 / ((8 * P : ℕ) : ℝ)) ^ 2) with hD
  have hD0 : 0 ≤ D := by positivity
  have hsep : ∀ i : ℤ, 1 ≤ |i| → |i| ≤ 35 → ∀ n : ℤ,
      181 ≤ |i * ((x ^ 2 % (8 * P) : ℕ) : ℤ) - n * ((8 * P : ℕ) : ℤ)| :=
    fun i h1 h2 n => l15_sep hP hP2 hx1 hxm hod hτ hτ15 hrel hx' i h1 h2 n
  have hVle : ∀ h, ‖Vsq (8 * P) x ε S v h‖ ≤ 1 := fun h => (x1_norm_V ε S v hv0 h).trans hV1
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
      have e : ((i : ℝ) - ((0 : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) = (i : ℝ) - 0 := by simp
      rw [e]
      simp only [hH0, if_neg hi]
      apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
      split_ifs with h35
      · exact o3_inner_le hm362 hT ℓ a₀ _ i 0 (dvd_zero _) (hsep i (by
          rcases le_or_gt 1 |i| with h | h
          · exact h
          · exfalso; exact absurd (Int.one_le_abs hi) (not_le.mpr h)) h35)
      · exact o3_inner_le_one (by omega) hT ℓ a₀ _ i 0 (dvd_zero _)) (hH0n 0) T0.1
    have hf0 : (cSin (((0 : ℤ) : ℝ) - ((0 : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) *
        ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (((0 - 0 : ℤ) : ℝ) *
          ((ℓ + (a₀ + κ) * ((x ^ 2 % (8 * P) : ℕ) : ℤ) : ℤ) : ℝ) / ((8 * P : ℕ) : ℝ))) = ((2 / π : ℝ) : ℂ) := by
      simp only [Int.cast_zero, zero_div, sub_zero, sub_self, zero_mul, x1_eX_zero, mul_one]
      rw [o3_c_zero, ← Complex.ofReal_sum, x1_wsum hT, Complex.ofReal_one, mul_one]
    have he0 : eX (((0 : ℤ) : ℝ) * (A₀ : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) = 1 := by
      simp only [Int.cast_zero, zero_mul, zero_div, x1_eX_zero]
    beta_reduce at hn
    rw [hf0, he0, one_mul, o3_Vsq_zero, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] at hn
    have := (abs_le.mp (hn.trans T0.2)).1
    linarith
  -- |V(m)| ≤ |c(−m/b)| + 1.29 D + (2/π)/69
  set t : ℝ := (((8 * P : ℕ) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1) with ht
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
  have hVm : ‖Vsq (8 * P) x ε S v ((8 * P : ℕ) : ℤ)‖ ≤ ‖cSin (((0 : ℤ) : ℝ) - t)‖ + D * 1.29 + 2 / π / 69 := by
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
  have hcm := o3_c_mb (m := 8 * P) (by omega)
  -- the majorant (X4) and its mass (X5b)
  set Maj : ℤ → ℝ := fun h => ∑' i : ℤ, ‖cSin ((i : ℝ) - (h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))‖ *
    DT T (((h : ℝ) - i) * ((x ^ 2 % (8 * P) : ℕ) : ℝ) / ((8 * P : ℕ) : ℝ)) with hMaj
  have hMaj0 : ∀ h, 0 ≤ Maj h := fun h => tsum_nonneg (fun i => mul_nonneg (norm_nonneg _) (o3_DT_nonneg _ _))
  have hscop : Nat.Coprime (x ^ 2 % (8 * P)) (8 * P) := by
    unfold Nat.Coprime; rw [← Nat.gcd_rec]; exact Nat.Coprime.pow_right 2 hcop
  have X5 := sq_mass_par (m := 8 * P) hm (by exact ⟨4 * P, by ring⟩) hT (by omega) hscop cSin 1.29
    (fun t => o3_hL (m := 8 * P) (by omega) t)
  set R : ℝ := √((8 * P : ℕ) : ℝ) with hR
  set γ : ℤ → ℝ := fun h => if Even h then 1 / √2 else 1 with hγ
  have hγ0 : ∀ h, 0 ≤ γ h := by intro h; simp only [hγ]; split_ifs <;> positivity
  have hX5 : ∑' h : ℤ, Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * (γ h * Maj h) ≤
      (1 + 1 / √2) / 2 * 1.29 * ((8 * P : ℕ) : ℝ) / T := by
    refine le_of_eq_of_le (tsum_congr (fun h => ?_)) X5
    simp only [hγ, hMaj]; ring
  have hsplit := l15_split hP1
    (fun h => Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖)
    (fun h => R / T * (Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * (γ h * Maj h)))
    (fun h => by positivity [x1_Fmin_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))])
    (fun h => by
      have := x1_Fmin_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
      have := hγ0 h; have := hMaj0 h; positivity)
    (2 * Fmin ((((8 * P : ℕ) : ℝ)) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Vsq (8 * P) x ε S v ((8 * P : ℕ) : ℤ)‖)
    (64 / (T : ℝ) ^ 2) (by positivity)
    (fun h h0 hlt hPh => by
      have hU := l15_UA hP hx1 hcop hT hTP k₀ h h0 hlt hPh
      have hF := x1_Fmin_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
      have hV := X4 h
      calc Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
          ≤ Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ((if Even h then 1 / √2 else 1) * R / T) * Maj h := by
            gcongr
        _ = _ := by simp only [hγ]; ring)
    (fun h h0 hlt hPh h4 h4' => by
      have hU := l15_UB hP hP2 hx1 hod hT k₀ hτ1 hrel h h0 hlt hPh h4 h4'
      have hF := o3_Fmin_le_half ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
      calc Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
          ≤ (1 / 2) * (128 / (T : ℝ) ^ 2) * 1 := by
            apply mul_le_mul (mul_le_mul hF hU (norm_nonneg _) (by norm_num)) (hVle h) (norm_nonneg _)
              (by positivity)
        _ = 64 / (T : ℝ) ^ 2 := by ring)
    (by
      have e1 : (8 * (P : ℤ)) = ((8 * P : ℕ) : ℤ) := by push_cast; ring
      rw [e1]
      have hneg : ((-((8 * P : ℕ) : ℤ) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1) =
          -((((8 * P : ℕ) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) := by push_cast; ring
      rw [hneg, x1_Fmin_neg, o3_V_neg, show ((((8 * P : ℕ) : ℤ) : ℝ)) = (((8 * P : ℕ) : ℝ)) by push_cast; rfl]
      have hF0 := x1_Fmin_nonneg ((((8 * P : ℕ) : ℝ)) / (((8 * P : ℕ) : ℝ) + 1))
      have u1 := x1_norm_U (m := 8 * P) (x := x) hT k₀ ((8 * P : ℕ) : ℤ)
      have u2 := x1_norm_U (m := 8 * P) (x := x) hT k₀ (-((8 * P : ℕ) : ℤ))
      have hVn := norm_nonneg (Vsq (8 * P) x ε S v ((8 * P : ℕ) : ℤ))
      have a1 := mul_le_mul_of_nonneg_left u1 hF0
      have a2 := mul_le_mul_of_nonneg_left u2 hF0
      have b1 := mul_le_mul_of_nonneg_right a1 hVn
      have b2 := mul_le_mul_of_nonneg_right a2 hVn
      linarith)
  have hg : ∑ h ∈ (Finset.Ioo (-2 * ((8 * P : ℕ) : ℤ)) (2 * ((8 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0),
      R / T * (Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * (γ h * Maj h)) ≤
      R / T * ((1 + 1 / √2) / 2 * 1.29 * ((8 * P : ℕ) : ℝ) / T) := by
    rw [← Finset.mul_sum]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    exact (o3_sum_le_tsum (8 * P) (fun h => γ h * Maj h) (fun h => mul_nonneg (hγ0 h) (hMaj0 h)) _).trans hX5
  -- the numbers
  have hR2 : R ^ 2 = ((8 * P : ℕ) : ℝ) := Real.sq_sqrt (Nat.cast_nonneg _)
  have hR4 : 4000 ≤ R := by
    rw [hR, show (4000 : ℝ) = √(16000000) by
      rw [show (16000000 : ℝ) = 4000 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt hm16
  set b : ℝ := ((8 * P : ℕ) : ℝ) + 1 with hb
  have hTb' : 10 * b < 267 * T := by rw [hb]; exact_mod_cast hTb
  have hmed := o3_num_med hR4 (by rw [hR2, hb]; linarith) hTb' hT0
  have hQ : R * ((8 * P : ℕ) : ℝ) / (T : ℝ) ^ 2 ≤ 0.17825 := by
    refine le_trans ?_ hmed
    apply div_le_div_of_nonneg_right _ (by positivity)
    apply mul_le_mul_of_nonneg_left (by rw [hb]; linarith) (by positivity)
  have hDle : D ≤ 0.00221 := by
    have hs := o3_num_D (T := T) (b := b) hm16 (by rw [hb]; linarith) hTb'
    have hpos : 0 < (T : ℝ) * Real.sin (π * 181 / ((8 * P : ℕ) : ℝ)) := by linarith
    have hsq : (21.29 : ℝ) ^ 2 ≤ ((T : ℝ) * Real.sin (π * 181 / ((8 * P : ℕ) : ℝ))) ^ 2 :=
      pow_le_pow_left₀ (by norm_num) hs 2
    have e : (T : ℝ) ^ 2 * Real.sin (π * 181 / ((8 * P : ℕ) : ℝ)) ^ 2 =
        ((T : ℝ) * Real.sin (π * 181 / ((8 * P : ℕ) : ℝ))) ^ 2 := by ring
    rw [hD, e, div_le_iff₀ (pow_pos hpos 2)]
    linarith
  have hFm := o3_F_mb (m := 8 * P) (by omega)
  have hF2 : 2 * Fmin ((((8 * P : ℕ) : ℝ)) / b) ≤ 1 / 2 + 1 / b := by
    rw [← hb] at hFm; rw [show 2 / b = 2 * (1 / b) by ring] at hFm; linarith
  have hb16 : (16000000 : ℝ) ≤ b := by rw [hb]; linarith
  have hTT : (300000 : ℝ) ≤ T := by linarith
  have hε31 : 31 * (64 / (T : ℝ) ^ 2) ≤ 15 * (16 / (100000 : ℝ) ^ 2) := by
    have hT2 : (300000 : ℝ) ^ 2 ≤ (T : ℝ) ^ 2 := pow_le_pow_left₀ (by norm_num) hTT 2
    have : 64 / (T : ℝ) ^ 2 ≤ 64 / (300000 : ℝ) ^ 2 := div_le_div_of_nonneg_left (by norm_num) (by norm_num) hT2
    norm_num at this ⊢
    linarith
  have hgeq : R / T * ((1 + 1 / √2) / 2 * 1.29 * ((8 * P : ℕ) : ℝ) / T) =
      (1 + 1 / √2) / 2 * 1.29 * (R * ((8 * P : ℕ) : ℝ) / (T : ℝ) ^ 2) := by
    field_simp
  rw [hgeq] at hg
  exact o3_num_final (T := 100000) hD0 hDle hcm hb16 (by norm_num) (by positivity) hQ hF2
    (by have := x1_Fmin_nonneg ((((8 * P : ℕ) : ℝ)) / b); positivity) hV0 (norm_nonneg _) hVm
    (by linarith)

/-- O3 `odd_caseII8` (EB §§1.1, 1.3, with E8 §4.3 for the digits `1`, `m − 1`): case II is impossible -/
theorem odd_caseII8 {P x : ℕ} {A τ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hod : ¬ Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) (hτ : Odd τ) (hτ1 : |τ| ≤ 300)
    (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ) : False := by
  have hm : 2 ≤ 8 * P := by omega
  have hEv : E8 P = (5994 * P + 10000 - 1) / 10000 := rfl
  set E := E8 P with hEdef
  have hE9 : 9 ≤ E := by omega
  set T := (E - 5) / 2 with hTdef
  have hT : 1 ≤ T := by omega
  have hTP : T ≤ P := by omega
  have hTb : 10 * (8 * P + 1) < 267 * T := by omega
  by_cases hx : x = 1 ∨ x = 8 * P - 1
  · exact o3_ends (m := 8 * P) (by omega) hE9 hx hend
  · have hx' : x ≠ 1 ∧ x ≠ 8 * P - 1 := by omega
    rcases hend with hJ | hK
    · have W := Lumen.Address.low (m := 8 * P) hm hx1 hxm hJ
      have hlo : -(E : ℤ) ≤ -(T : ℤ) - T + 1 := by omega
      have hhi : -(T : ℤ) + T - 1 ≤ -1 := by omega
      have hA : (3 : ℤ) ≤ ((T : ℤ) + 2) - T + 1 := by omega
      have hA' : ((T : ℤ) + 2) + T - 1 ≤ 3 + E - 5 := by omega
      have h15 := l15_tau15 hP hP2 hx1 hxm hod hτ hτ1 hrel W (Or.inr rfl) hT hTP hTb hlo hhi hA hA'
      exact l15_final hP hP2 hx1 hxm hod hτ hτ1 h15 hrel hx' W (Or.inr rfl) hT hTP hTb hlo hhi hA hA'
    · have W := Lumen.Address.high (m := 8 * P) hm hx1 hxm (by omega) hK
      have hlo : (2 : ℤ) ≤ ((T : ℤ) + 1) - T + 1 := by omega
      have hhi : ((T : ℤ) + 1) + T - 1 ≤ (E : ℤ) - 5 := by omega
      have hA : (1 : ℤ) ≤ (T : ℤ) - T + 1 := by omega
      have hA' : (T : ℤ) + T - 1 ≤ 1 + E - 5 := by omega
      have h15 := l15_tau15 hP hP2 hx1 hxm hod hτ hτ1 hrel W (Or.inl rfl) hT hTP hTb hlo hhi hA hA'
      exact l15_final hP hP2 hx1 hxm hod hτ hτ1 h15 hrel hx' W (Or.inl rfl) hT hTP hTb hlo hhi hA hA'

end F12S.R11
