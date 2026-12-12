import DigitSumExact.Edge
import DigitSumExact.TheoremB

/-!
# §9.3 and §9.4 for any `D` (BLUEPRINT-T §2.2, §3.2; stage S1, milestone T2)

Copies of `epsB_le` (`Exact/Edge`) and `main_lower` (`Exact/TheoremB`) with `h : HypB …` replaced
by the hypotheses their proofs use.
-/

open Finset WeylTop Polynomial

namespace DigitSum

/-- §9.3 for any `D` (the proof of `epsB_le` with its uses of `HypB` replaced by hypotheses) -/
theorem epsB_le_gen {b w D : ℕ} (hb : 1000 ≤ b) (hD : 4 ≤ D) (hw : 2 * D ≤ w)
    (hN : 64 ≤ w - 2 * D) (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C)
    (hC : C ≤ 0.33 * Real.sqrt (Real.log w)) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) :
    epsU (w - 2 * D) * Real.exp (uB b w D s) < Real.exp (-nuM b w D s) ∧
    epsB b w D s ≤ 25 * ((C + 1) * D / Real.sqrt w) + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ)) := by
  have hDR : (4 : ℝ) ≤ D := by exact_mod_cast hD
  have hD4 := hD
  have h2D := hw
  have hN64 := hN
  have hb1000 : (1000 : ℝ) ≤ b := by exact_mod_cast hb
  have hwpos : 0 < w := by omega
  set W : ℝ := (w : ℝ) with hWdef
  have hW0 : 0 < W := by rw [hWdef]; exact_mod_cast hwpos
  set sq := Real.sqrt W with hsq
  have hsq0 : 0 < sq := Real.sqrt_pos.mpr hW0
  have hsqsq : sq ^ 2 = W := Real.sq_sqrt hW0.le
  set lam := (C + 1) * D / sq with hlamdef
  have hlamsq : lam * sq = (C + 1) * D := by rw [hlamdef]; field_simp
  have hlam0 : 0 ≤ lam := by positivity
  have hDsq : (D : ℝ) ≤ lam * sq := by rw [hlamsq]; nlinarith
  have hD1000 : 1000 * (D : ℝ) ≤ sq := by
    have : 1000 * (lam * sq) ≤ sq := by nlinarith
    linarith
  have hWD : 10 ^ 6 * (D : ℝ) ^ 2 ≤ W := by rw [← hsqsq]; nlinarith
  have hW6 : (10 : ℝ) ^ 6 ≤ W := by nlinarith
  have hW1 : (1 : ℝ) ≤ W := by linarith
  -- `N = w − 2D`
  set Nr : ℝ := ((w - 2 * D : ℕ) : ℝ) with hNrdef
  have hNr : Nr = W - 2 * D := by rw [hNrdef, Nat.cast_sub h2D]; push_cast; ring
  have hNW : 0.99999 * W ≤ Nr := by rw [hNr]; nlinarith
  have hNle : Nr ≤ W := by rw [hNr]; linarith
  have hN0 : 0 < Nr := by linarith
  have hbb : 0.99999 * (b : ℝ) ^ 2 ≤ (b : ℝ) ^ 2 - 1 := by nlinarith
  have hb2 : 0 < (b : ℝ) ^ 2 - 1 := by nlinarith
  have hσ : sig2 b (w - 2 * D) = Nr * ((b : ℝ) ^ 2 - 1) / 12 := by unfold sig2; rfl
  have hσ0 : 0 < sig2 b (w - 2 * D) := by rw [hσ]; positivity
  -- the window
  set y := (s : ℝ) - cen b w with hy
  have hL0 : 0 ≤ Real.log W := Real.log_nonneg hW1
  have hC2 : C ^ 2 ≤ 0.1089 * Real.log W := by
    have h1 : C ^ 2 ≤ (0.33 * Real.sqrt (Real.log W)) ^ 2 := pow_le_pow_left₀ hC0 hC 2
    rw [mul_pow, Real.sq_sqrt hL0] at h1; linarith
  have hy2 : y ^ 2 ≤ C ^ 2 * (b : ℝ) ^ 2 * W := by
    have h1 : |y| ^ 2 ≤ (C * b * sq) ^ 2 := pow_le_pow_left₀ (abs_nonneg _) hs 2
    rw [sq_abs, mul_pow, mul_pow, hsqsq] at h1; exact h1
  -- `u ≤ 0.6535 ln w`, `ε_U e^u ≤ 0.2101 q`
  have hu : uB b w D s ≤ 0.6535 * Real.log W := by
    unfold uB; rw [hσ]; exact u_le hW0 hNW hbb hL0 hy2 hC2
  set q := W ^ (-(1 / 3 : ℝ)) with hq
  have hq0 : 0 ≤ q := Real.rpow_nonneg hW0.le _
  have hq1 : q ≤ 1 / 100 := rpow_third_le hW6
  have heu := exp_le_mul_third hW1 hu
  have hεU := epsU_le hN64
  have hεU0 : 0 ≤ epsU (w - 2 * D) := by
    unfold epsU
    have : (0 : ℝ) ≤ ((w - 2 * D : ℕ) : ℝ) - 1 := by rw [← hNrdef]; linarith
    positivity
  set E := epsU (w - 2 * D) * Real.exp (uB b w D s) with hE
  have hE0 : 0 ≤ E := by positivity
  have hEq : E ≤ 0.2101 * q := by
    calc E ≤ 0.21 / Nr * (W * q) := mul_le_mul hεU heu (Real.exp_pos _).le (by positivity)
      _ = 0.21 * (W / Nr) * q := by ring
      _ ≤ 0.21 * (1 / 0.99999) * q := by
          have hWN : W / Nr ≤ 1 / 0.99999 := by
            rw [div_le_div_iff₀ hN0 (by norm_num)]; linarith
          exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hWN (by norm_num)) hq0
      _ ≤ 0.2101 * q := mul_le_mul_of_nonneg_right (by norm_num) hq0
  -- `ν₊ ≤ 12.001λ`, `ν₋ ≤ 12.008λ`
  have hNW' : 0.99999 * sq ^ 2 ≤ Nr := by rw [hsqsq]; exact hNW
  have hP : nuP b w D s ≤ 12.001 * lam := by
    unfold nuP; rw [← hy, hσ]
    exact nuP_bound hb1000 hC0 (by linarith) hsq0 hs hlamsq hlam0 hNW'
  have hM : nuM b w D s = nuP b w D s
      + (D * ((b : ℝ) - 1)) ^ 2 / (2 * sig2 b (w - 2 * D)) := by
    unfold nuM nuP; field_simp
  have hX : (D * ((b : ℝ) - 1)) ^ 2 / (2 * sig2 b (w - 2 * D)) ≤ 0.007 * lam := by
    rw [hσ]; exact nuX_bound (by linarith) hb1000 hDsq hD1000 hlam0 hsq0 hNW'
  have hP0 : 0 ≤ nuP b w D s := by
    unfold nuP
    exact div_nonneg (mul_nonneg (abs_nonneg _) (mul_nonneg (Nat.cast_nonneg _) (by linarith))) hσ0.le
  have hMl : nuM b w D s ≤ 12.008 * lam := by rw [hM]; linarith only [hP, hX]
  have hq := quot_bound hP0 hP hMl hlam hlam0 hE0 hEq hq0 hq1
  refine ⟨hq.1, ?_⟩
  unfold epsB
  rw [mul_assoc (2 : ℝ)]
  exact hq.2


/-- §9.4 for any `D` -/
theorem main_lower_gen {b w d a' κ₀ M D : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hb : 1000 ≤ b)
    (PD : PolyData b w d a' κ₀ P m₁ M) (hD : 1 ≤ D) (hwd : a' + 2 * d + κ₀ + 2 ≤ w)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) (hR : RP b P s ≠ 0) :
    1.36 * (b : ℝ)⁻¹ * (w : ℝ) ^ (-1.1535 : ℝ) ≤ ((b : ℝ) - 1) * nu b P m₁ M s * U b w s := by
  have hb64 : 64 ≤ b := le_trans (by norm_num) hb
  have hb1000 : (1000 : ℝ) ≤ b := by exact_mod_cast hb
  have hb2 : 2 ≤ b := by omega
  have hD1 : (1 : ℝ) ≤ D := by exact_mod_cast hD
  have hw0 : 0 < w := by omega
  set W : ℝ := (w : ℝ) with hWdef
  have hW0 : 0 < W := by rw [hWdef]; exact_mod_cast hw0
  obtain ⟨hWD, hsqD⟩ := w_ge_sq hC0 (by linarith) hW0 hlam
  have hW6 : (10 : ℝ) ^ 6 ≤ W := by nlinarith only [hWD, hD1]
  have hW1 : (1 : ℝ) ≤ W := by linarith
  have hw64 : 64 ≤ w := by
    have : (64 : ℝ) ≤ W := by linarith
    rw [hWdef] at this; exact_mod_cast this
  -- `M ≥ b²`
  have hwD : D + 1 ≤ w := by
    have : (D : ℝ) + 1 ≤ W := by nlinarith only [hWD, hD1]
    rw [hWdef] at this; exact_mod_cast this
  have hMb : b ^ 2 ≤ M := M_ge_sq hb2 PD hwd
  -- `(b − 1)ν ≥ 0.999`
  have hM1 : 1 ≤ M := le_trans (Nat.one_le_pow _ _ (by omega)) hMb
  have hnb := nu_bracket hb2 hM1 P m₁ s
  have hRP : (1 : ℝ) ≤ RP b P s := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hR
  have hqM : ((b : ℝ) - 1) / M ≤ 1 / 1000 := by
    have hMR : (b : ℝ) ^ 2 ≤ M := by exact_mod_cast hMb
    rw [div_le_iff₀ (by nlinarith only [hMR, hb1000])]; nlinarith only [hMR, hb1000]
  have hnu : 0.999 ≤ ((b : ℝ) - 1) * nu b P m₁ M s := by
    have h1 := (abs_le.mp hnb).1
    have h2 := mul_le_mul_of_nonneg_left hqM (by linarith : (0 : ℝ) ≤ RP b P s)
    linarith
  -- `U_w(s)` from below (Lemma 8.1 at `N = w`)
  have hbb : 0.99999 * (b : ℝ) ^ 2 ≤ (b : ℝ) ^ 2 - 1 := by nlinarith
  have hL0 : 0 ≤ Real.log W := Real.log_nonneg hW1
  have hC2 : C ^ 2 ≤ 0.1089 * Real.log W := by
    have h1 : C ^ 2 ≤ (0.33 * Real.sqrt (Real.log W)) ^ 2 := pow_le_pow_left₀ hC0 hC 2
    rw [mul_pow, Real.sq_sqrt hL0] at h1; linarith
  have hy2 : ((s : ℝ) - cen b w) ^ 2 ≤ C ^ 2 * (b : ℝ) ^ 2 * W := by
    have h1 : |(s : ℝ) - cen b w| ^ 2 ≤ (C * b * Real.sqrt W) ^ 2 :=
      pow_le_pow_left₀ (abs_nonneg _) hs 2
    rw [sq_abs, mul_pow, mul_pow, Real.sq_sqrt hW0.le] at h1; exact h1
  have hu : ((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w) ≤ 0.6535 * Real.log W := by
    unfold sig2
    exact u_le hW0 (by linarith) hbb hL0 hy2 hC2
  have hGs := U_gaussian b w hb64 (by omega) s
  have hεw := epsU_le hw64
  have hsig : 0 < sig2 b w := by
    unfold sig2
    have : (0 : ℝ) < (b : ℝ) ^ 2 - 1 := by nlinarith
    positivity
  set S := Real.sqrt (sig2 b w) * Real.sqrt (2 * Real.pi) with hSdef
  have hS : S ≤ 0.7237 * b * Real.sqrt W := S_le hb64
  set G := W ^ (-0.6535 : ℝ) with hGdef
  have hG0 : 0 < G := Real.rpow_pos_of_pos hW0 _
  have hexp : G ≤ Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) := by
    rw [hGdef, Real.rpow_def_of_pos hW0, Real.exp_le_exp, neg_div]; linarith
  have hsmall : 0.21 / W ≤ 0.01 * G := by
    have hq := rpow_third_le hW6
    have e : W⁻¹ = G * W ^ (-0.3465 : ℝ) := by
      rw [hGdef, ← Real.rpow_add hW0, show (-0.6535 : ℝ) + -0.3465 = -1 by norm_num,
        Real.rpow_neg_one]
    have hm : W ^ (-0.3465 : ℝ) ≤ W ^ (-(1 / 3 : ℝ)) :=
      Real.rpow_le_rpow_of_exponent_le hW1 (by norm_num)
    have hm0 : 0 ≤ W ^ (-0.3465 : ℝ) := Real.rpow_nonneg hW0.le _
    rw [div_eq_mul_inv, e]
    have := mul_le_mul_of_nonneg_left (hm.trans hq) hG0.le
    linarith only [this, hG0]
  have hSU : 0.99 * G ≤ S * U b w s := by
    have := (abs_le.mp hGs).1
    linarith
  have hU0 := U_nonneg b w s
  set T := (b : ℝ) * Real.sqrt W with hT
  have hT0 : 0 < T := by positivity
  have hUT : 0.99 * G ≤ 0.7237 * (U b w s * T) := by
    have := mul_le_mul_of_nonneg_left hS hU0
    rw [hT]; linarith only [this, hSU]
  have e2 : W ^ (-1.1535 : ℝ) = G * (Real.sqrt W)⁻¹ := by
    rw [hGdef, Real.sqrt_eq_rpow, ← Real.rpow_neg hW0.le, ← Real.rpow_add hW0]; norm_num
  have e3 : 1.36 * (b : ℝ)⁻¹ * (G * (Real.sqrt W)⁻¹) = 1.36 * G / T := by
    rw [hT]; field_simp
  rw [e2, e3, div_le_iff₀ hT0]
  have h1 := mul_le_mul_of_nonneg_right hnu (show 0 ≤ U b w s * T by positivity)
  linarith only [h1, hUT, hG0]


end DigitSum
