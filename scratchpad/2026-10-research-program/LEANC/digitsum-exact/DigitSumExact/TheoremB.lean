import DigitSumExact.Eadd
import DigitSumExact.Edge

/-!
# Theorem B (PROOF §0.3; proof §9.2–§9.4; BLUEPRINT §3.16 `TheoremB`, §6.1)

`theoremB_i`, `theoremB_ii`, `theoremB_iii` are `Scratch/Defs.lean` verbatim; `theoremB_bracket` is
the bracket of (iii) (Lemma 9.1 with the bound on η_I of §9.1), which needs no window.
Here `p := params d b a' κ₀ A`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- **Theorem B (i).** -/
theorem theoremB_i {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (hpos : epsU (w - 2 * (params d b a' κ₀ A).D) * Real.exp (uB b w (params d b a' κ₀ A).D s)
      < Real.exp (-nuM b w (params d b a' κ₀ A).D s)) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s) - ((b : ℝ) - 1) * nu b P m₁ M s * U b w s|
      ≤ epsB b w (params d b a' κ₀ A).D s * (((b : ℝ) - 1) * nu b P m₁ M s * U b w s)
        + 2 * (b : ℝ) ^ (-1.2 * A - 3 / 2) := by
  obtain ⟨-, -, hb151, -⟩ := K_of_B0 h.hd h.hb
  have hb64 : 64 ≤ b := le_trans (by norm_num) hb151
  have h4 := item4 h.hd h.hb h.hκ h.hA h.hw.1
  have h8 := item8 h.hd h.hb h.hκ h.hA h.hw.1
  have hep := edge_pair hb64 h4.2.2.2 (by have := h8.2.2.2; omega) s hpos
  dsimp only at hep
  obtain ⟨hLo, hflat, hratio⟩ := hep
  have hB := core_B (invTop d (by have := h.hd; omega)) (by have := h.hd; omega) (exact_coreHyp h)
    h.PD s _ _ hLo hflat
  rw [hratio] at hB
  have hE := Eadd_le h
  linarith

/-- **Theorem B (ii).** -/
theorem theoremB_ii {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * (params d b a' κ₀ A).D / Real.sqrt w ≤ 1 / 1000) :
    epsU (w - 2 * (params d b a' κ₀ A).D) * Real.exp (uB b w (params d b a' κ₀ A).D s)
      < Real.exp (-nuM b w (params d b a' κ₀ A).D s) ∧
    epsB b w (params d b a' κ₀ A).D s
      ≤ 25 * ((C + 1) * (params d b a' κ₀ A).D / Real.sqrt w) + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ)) :=
  epsB_le h s C hC0 hC hs hlam

/-- **Theorem B (iii)**, the bracket: `(b − 1)ν_I(s) ∈ [R_P(s)(1 − η_I), R_P(s)(1 + η_I)]` with
`η_I = (b − 1)/M < 2b^{1−(w−κ₀−a')/d}` -/
theorem theoremB_bracket {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ}
    (h : HypB d b a' κ₀ w M A P m₁) (s : ℤ) :
    |((b : ℝ) - 1) * nu b P m₁ M s - RP b P s| ≤ RP b P s * (((b : ℝ) - 1) / M) ∧
    ((b : ℝ) - 1) / M < 2 * (b : ℝ) ^ (1 - ((w : ℝ) - κ₀ - a') / d) := by
  obtain ⟨-, -, hb151, -⟩ := K_of_B0 h.hd h.hb
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb151
  clear hb151
  have hd := h.hd
  have PD := h.PD
  have hbZ : (2 : ℤ) ≤ b := by exact_mod_cast hb2
  have hM : 1 ≤ M := by
    by_contra h0
    have hM0 : M = 0 := by omega
    have hs := PD.size
    rw [hM0, Nat.cast_zero, zero_pow (by omega), mul_zero, zero_mul] at hs
    have : (0 : ℤ) < (b : ℤ) ^ w := by positivity
    linarith
  refine ⟨nu_bracket hb2 hM P m₁ s, ?_⟩
  -- N32: `b^E ≤ 2M` with `E = (w − κ₀ − a')/d`
  set B : ℝ := (b : ℝ) with hBdef
  have hB2 : (2 : ℝ) ≤ B := by rw [hBdef]; exact_mod_cast hb2
  have hB0 : 0 < B := by linarith
  have hMR : (1 : ℝ) ≤ M := by exact_mod_cast hM
  have hdR : (0 : ℝ) < d := by have : (2 : ℝ) ≤ d := by exact_mod_cast hd
                               linarith
  have hsize : B ^ w ≤ 2 * B ^ a' * (M : ℝ) ^ d * B ^ κ₀ := by
    have h1 : ((b : ℤ) ^ w : ℤ) ≤ 2 * (b : ℤ) ^ a' * (M : ℤ) ^ d * (b : ℤ) ^ κ₀ := by
      calc (b : ℤ) ^ w ≤ 2 * P.leadingCoeff * (M : ℤ) ^ d * (b : ℤ) ^ κ₀ := PD.size
        _ ≤ 2 * (b : ℤ) ^ a' * (M : ℤ) ^ d * (b : ℤ) ^ κ₀ := by
            have := PD.lead_le
            gcongr
    have h2 : (((b : ℤ) ^ w : ℤ) : ℝ) ≤ ((2 * (b : ℤ) ^ a' * (M : ℤ) ^ d * (b : ℤ) ^ κ₀ : ℤ) : ℝ) := by
      exact_mod_cast h1
    push_cast at h2
    exact h2
  set E : ℝ := ((w : ℝ) - κ₀ - a') / d with hEdef
  have hBE : (B ^ E) ^ d ≤ (2 * (M : ℝ)) ^ d := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hB0.le, hEdef, div_mul_cancel₀ _ hdR.ne',
      Real.rpow_sub hB0, Real.rpow_sub hB0, Real.rpow_natCast, Real.rpow_natCast, Real.rpow_natCast]
    rw [div_le_iff₀ (by positivity), div_le_iff₀ (by positivity), mul_pow]
    have h2d : (2 : ℝ) ≤ 2 ^ d := by
      calc (2 : ℝ) = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ d := pow_le_pow_right₀ (by norm_num) (by omega)
    calc B ^ w ≤ 2 * B ^ a' * (M : ℝ) ^ d * B ^ κ₀ := hsize
      _ = 2 * ((M : ℝ) ^ d * B ^ κ₀ * B ^ a') := by ring
      _ ≤ 2 ^ d * ((M : ℝ) ^ d * B ^ κ₀ * B ^ a') := by gcongr
      _ = 2 ^ d * (M : ℝ) ^ d * B ^ a' * B ^ κ₀ := by ring
  have hBE' : B ^ E ≤ 2 * M :=
    (pow_le_pow_iff_left₀ (Real.rpow_nonneg hB0.le _) (by positivity) (by omega)).mp hBE
  have hBEpos : 0 < B ^ E := Real.rpow_pos_of_pos hB0 _
  rw [Real.rpow_sub hB0, Real.rpow_one]
  rw [div_lt_iff₀ (by linarith)]
  have : 2 * (B / B ^ E) * M ≥ B := by
    rw [ge_iff_le, div_eq_mul_inv]
    have hinv : (2 * (M : ℝ))⁻¹ ≤ (B ^ E)⁻¹ := inv_anti₀ hBEpos hBE'
    have : B * (2 * (M : ℝ))⁻¹ * (2 * M) = B := by field_simp
    nlinarith [mul_le_mul_of_nonneg_left hinv (show 0 ≤ 2 * B * M by positivity)]
  linarith

/-- `σ_N√(2π) ≤ 0.7237·b√N` (N18; the step `hS` inside `T2_le`, copied) -/
theorem S_le {b N : ℕ} (hb : 64 ≤ b) :
    Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) ≤ 0.7237 * b * Real.sqrt N := by
  have hb64 : (64 : ℝ) ≤ b := by exact_mod_cast hb
  rw [sig_eq (by omega), Real.sqrt_le_iff]
  refine ⟨by positivity, ?_⟩
  rw [mul_pow, Real.sq_sqrt (by positivity), div_le_iff₀ Real.pi_pos]
  unfold aN
  have hpi := Real.pi_lt_d6
  have hpi0 := Real.pi_pos
  have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have : Real.pi ^ 2 * N * ((b : ℝ) ^ 2 - 1) / 6 ≤ Real.pi * (Real.pi / 6) * N * (b : ℝ) ^ 2 := by
    have : Real.pi ^ 2 * N * ((b : ℝ) ^ 2 - 1) ≤ Real.pi ^ 2 * N * (b : ℝ) ^ 2 := by
      have : 0 ≤ Real.pi ^ 2 * N := by positivity
      nlinarith
    nlinarith
  refine this.trans ?_
  have h6 : Real.pi / 6 ≤ 0.7237 ^ 2 := by nlinarith
  have : 0 ≤ Real.pi * N * (b : ℝ) ^ 2 := by positivity
  nlinarith

/-- §9.3: `λ = (C + 1)D/√w ≤ 10⁻³` gives `w ≥ 10⁶D²` and `√w ≥ 1000D` -/
theorem w_ge_sq {C D W : ℝ} (hC0 : 0 ≤ C) (hD : 0 ≤ D) (hW : 0 < W)
    (hlam : (C + 1) * D / Real.sqrt W ≤ 1 / 1000) : 10 ^ 6 * D ^ 2 ≤ W ∧ 1000 * D ≤ Real.sqrt W := by
  have hsq0 : 0 < Real.sqrt W := Real.sqrt_pos.mpr hW
  rw [div_le_iff₀ hsq0] at hlam
  have h1 : 1000 * D ≤ Real.sqrt W := by nlinarith
  refine ⟨?_, h1⟩
  have h2 := pow_le_pow_left₀ (by positivity) h1 2
  rw [Real.sq_sqrt hW.le] at h2
  nlinarith

/-- §9.4 (as the crude `m_large`): `M ≥ b²` once `w ≥ a' + 2d + κ₀ + 2` -/
theorem M_ge_sq {P : ℤ[X]} {b w d a' κ₀ M : ℕ} {m₁ : ℤ} (hb2 : 2 ≤ b)
    (PD : PolyData b w d a' κ₀ P m₁ M) (hw : a' + 2 * d + κ₀ + 2 ≤ w) : b ^ 2 ≤ M := by
  by_contra hlt
  rw [not_le] at hlt
  have hB : (2 : ℤ) ≤ b := by exact_mod_cast hb2
  have hMZ : (M : ℤ) ≤ (b : ℤ) ^ 2 := by exact_mod_cast hlt.le
  have hs := PD.size
  have hl := PD.lead_le
  have h1 : (b : ℤ) ^ w ≤ 2 * (b : ℤ) ^ a' * ((b : ℤ) ^ 2) ^ d * (b : ℤ) ^ κ₀ := by
    calc (b : ℤ) ^ w ≤ 2 * P.leadingCoeff * (M : ℤ) ^ d * (b : ℤ) ^ κ₀ := hs
      _ ≤ 2 * (b : ℤ) ^ a' * ((b : ℤ) ^ 2) ^ d * (b : ℤ) ^ κ₀ := by gcongr
  have h2 : 2 * (b : ℤ) ^ a' * ((b : ℤ) ^ 2) ^ d * (b : ℤ) ^ κ₀
      ≤ (b : ℤ) ^ (a' + 2 * d + κ₀ + 1) := by
    calc 2 * (b : ℤ) ^ a' * ((b : ℤ) ^ 2) ^ d * (b : ℤ) ^ κ₀
        ≤ (b : ℤ) * (b : ℤ) ^ a' * ((b : ℤ) ^ 2) ^ d * (b : ℤ) ^ κ₀ := by gcongr
      _ = (b : ℤ) ^ (a' + 2 * d + κ₀ + 1) := by ring
  have h3 : (b : ℤ) ^ (a' + 2 * d + κ₀ + 2) ≤ (b : ℤ) ^ w :=
    pow_le_pow_right₀ (by linarith) hw
  have h6 : (b : ℤ) ^ (a' + 2 * d + κ₀ + 2) = b * (b : ℤ) ^ (a' + 2 * d + κ₀ + 1) := by ring
  have h7 : 0 < (b : ℤ) ^ (a' + 2 * d + κ₀ + 1) := by positivity
  nlinarith

/-- §9.4: the main term from below, `(b − 1)ν_I(s)U_w(s) ≥ 1.36·b^{−1}w^{−1.1535}` -/
theorem main_lower {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * (params d b a' κ₀ A).D / Real.sqrt w ≤ 1 / 1000) (hR : RP b P s ≠ 0) :
    1.36 * (b : ℝ)⁻¹ * (w : ℝ) ^ (-1.1535 : ℝ) ≤ ((b : ℝ) - 1) * nu b P m₁ M s * U b w s := by
  obtain ⟨-, -, hb151, -⟩ := K_of_B0 h.hd h.hb
  have hb64 : 64 ≤ b := le_trans (by norm_num) hb151
  have hbR : (2 : ℝ) ^ 151 ≤ b := by exact_mod_cast hb151
  have hb1000 : (1000 : ℝ) ≤ b := le_trans (by norm_num) hbR
  have hb2 : 2 ≤ b := by omega
  clear hbR hb151
  have hd := h.hd
  have PD := h.PD
  have h4 := item4 h.hd h.hb h.hκ h.hA h.hw.1
  have h5 := item5 (a' := a') h.hd h.hb h.hκ h.hA
  have hdf : d ≤ expF d := (expo_props d hd).2.2.1
  have hK1 : (params d b a' κ₀ A).K₁ = expE d * (params d b a' κ₀ A).m₀ + a' + 1 := rfl
  have hK2 : (params d b a' κ₀ A).K₂ = expF d * (params d b a' κ₀ A).m₀ + κ₀ + 1 := rfl
  have hm0 : 4 ≤ (params d b a' κ₀ A).m₀ := by simp only [params]; omega
  have hDa : a' + κ₀ + 4 * d + 4 ≤ (params d b a' κ₀ A).D := by
    have : d * 4 ≤ expF d * (params d b a' κ₀ A).m₀ := Nat.mul_le_mul hdf hm0
    omega
  set D := (params d b a' κ₀ A).D with hDdef
  have h2D : 2 * D ≤ w := h4.2.2.2
  have hD1 : (1 : ℝ) ≤ D := by exact_mod_cast (show 1 ≤ D by omega)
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
  have hMb : b ^ 2 ≤ M := M_ge_sq hb2 PD (by omega)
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

/-- §9.4, the last clause: `1.48·b^{−1.2A−1/2}w^{1.1535} ≤ 1.48·b^{−1/2}` when `w ≤ b^A`, `A ≥ 0` -/
theorem err_le_half {B W A : ℝ} (hB : 1 ≤ B) (hW0 : 0 ≤ W) (hWA : W ≤ B ^ A) (hA : 0 ≤ A) :
    1.48 * B ^ (-1.2 * A - 1 / 2) * W ^ (1.1535 : ℝ) ≤ 1.48 * B ^ (-(1 / 2 : ℝ)) := by
  have hB0 : 0 < B := by linarith
  have h1 : W ^ (1.1535 : ℝ) ≤ B ^ (A * 1.1535) := by
    rw [Real.rpow_mul hB0.le]; exact Real.rpow_le_rpow hW0 hWA (by norm_num)
  have h2 : B ^ (-1.2 * A - 1 / 2) * B ^ (A * 1.1535) ≤ B ^ (-(1 / 2 : ℝ)) := by
    rw [← Real.rpow_add hB0]; exact Real.rpow_le_rpow_of_exponent_le hB (by linarith)
  have h3 : 0 ≤ B ^ (-1.2 * A - 1 / 2) := Real.rpow_nonneg hB0.le _
  calc 1.48 * B ^ (-1.2 * A - 1 / 2) * W ^ (1.1535 : ℝ)
      ≤ 1.48 * B ^ (-1.2 * A - 1 / 2) * B ^ (A * 1.1535) := by gcongr
    _ = 1.48 * (B ^ (-1.2 * A - 1 / 2) * B ^ (A * 1.1535)) := by ring
    _ ≤ 1.48 * B ^ (-(1 / 2 : ℝ)) := by gcongr

/-- §9.4, the additive error: `2b^{−1.2A−3/2}/(1.36·b^{−1}w^{−1.1535}) ≤ 1.48·b^{−1.2A−1/2}w^{1.1535}` -/
theorem eadd_ratio {B W A : ℝ} (hB : 0 < B) (hW : 0 < W) :
    2 * B ^ (-1.2 * A - 3 / 2) / (1.36 * B⁻¹ * W ^ (-1.1535 : ℝ))
      ≤ 1.48 * B ^ (-1.2 * A - 1 / 2) * W ^ (1.1535 : ℝ) := by
  have e1 : B ^ (-1.2 * A - 1 / 2) = B ^ (-1.2 * A - 3 / 2) * B := by
    rw [show (-1.2 * A - 1 / 2) = (-1.2 * A - 3 / 2) + 1 by ring, Real.rpow_add_one hB.ne']
  have e2 : W ^ (-1.1535 : ℝ) = (W ^ (1.1535 : ℝ))⁻¹ := Real.rpow_neg hW.le _
  rw [e1, e2]
  set X := B ^ (-1.2 * A - 3 / 2) with hX
  set Y := W ^ (1.1535 : ℝ) with hY
  have hX0 : 0 < X := Real.rpow_pos_of_pos hB _
  have hY0 : 0 < Y := Real.rpow_pos_of_pos hW _
  have hb1 : B * B⁻¹ = 1 := mul_inv_cancel₀ hB.ne'
  have hy1 : Y * Y⁻¹ = 1 := mul_inv_cancel₀ hY0.ne'
  rw [div_le_iff₀ (by positivity)]
  have e3 : 1.48 * (X * B) * Y * (1.36 * B⁻¹ * Y⁻¹) = 2.0128 * X := by
    linear_combination (2.0128 * X * (Y * Y⁻¹)) * hb1 + (2.0128 * X) * hy1
  rw [e3]
  linarith

/-- **Theorem B (iii)**, the zero case and the relative form. -/
theorem theoremB_iii {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * (params d b a' κ₀ A).D / Real.sqrt w ≤ 1 / 1000) :
    (RP b P s = 0 → prob M (fun t => (sP b w P m₁ t : ℤ) = s) = 0 ∧ nu b P m₁ M s = 0) ∧
    (RP b P s ≠ 0 →
      1.36 * (b : ℝ)⁻¹ * (w : ℝ) ^ (-1.1535 : ℝ) ≤ ((b : ℝ) - 1) * nu b P m₁ M s * U b w s ∧
      ∃ ϑ : ℝ, |ϑ| ≤ 25 * ((C + 1) * (params d b a' κ₀ A).D / Real.sqrt w)
            + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))
            + 1.48 * (b : ℝ) ^ (-1.2 * A - 1 / 2) * (w : ℝ) ^ (1.1535 : ℝ) ∧
        prob M (fun t => (sP b w P m₁ t : ℤ) = s)
          = ((b : ℝ) - 1) * nu b P m₁ M s * U b w s * (1 + ϑ)) ∧
    1.48 * (b : ℝ) ^ (-1.2 * A - 1 / 2) * (w : ℝ) ^ (1.1535 : ℝ) ≤ 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) := by
  obtain ⟨-, -, hb151, -⟩ := K_of_B0 h.hd h.hb
  have hb64 : 64 ≤ b := le_trans (by norm_num) hb151
  clear hb151
  have hb2 : 2 ≤ b := by omega
  have hB64 : (64 : ℝ) ≤ b := by exact_mod_cast hb64
  have hB0 : (0 : ℝ) < b := by linarith
  have hB1 : (1 : ℝ) ≤ b := by linarith
  have h4 := item4 h.hd h.hb h.hκ h.hA h.hw.1
  have h8 := item8 h.hd h.hb h.hκ h.hA h.hw.1
  have hN64 := h8.2.2.2
  have hw0 : 0 < w := by omega
  have hW0 : (0 : ℝ) < w := by exact_mod_cast hw0
  have h3 := err_le_half hB1 (Nat.cast_nonneg w) h.hw.2 (by linarith [h.hA])
  refine ⟨fun h0 => ⟨(RP_zero hb2 h.PD.range h0).2, (RP_zero hb2 h.PD.range h0).1⟩, fun hR => ?_, h3⟩
  have hml := main_lower h s C hC0 hC hs hlam hR
  obtain ⟨hpos, hεB⟩ := epsB_le h s C hC0 hC hs hlam
  have hep := edge_pair hb64 h4.2.2.2 (by omega) s hpos
  dsimp only at hep
  obtain ⟨hLo, hflat, hratio⟩ := hep
  have hmpos : 0 < 1.36 * (b : ℝ)⁻¹ * (w : ℝ) ^ (-1.1535 : ℝ) :=
    mul_pos (mul_pos (by norm_num) (inv_pos.mpr hB0)) (Real.rpow_pos_of_pos hW0 _)
  obtain ⟨ϑ, hϑ, hprob⟩ := core_rel (invTop d (by have := h.hd; omega)) (by have := h.hd; omega)
    (exact_coreHyp h) h.PD s _ _ hLo hflat _ _ hmpos hml (Eadd_le h)
  refine ⟨hml, ϑ, ?_, hprob⟩
  rw [hratio] at hϑ
  have hr := eadd_ratio (A := A) hB0 hW0
  linarith

end DigitSum
