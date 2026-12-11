import DigitSumExact.Threshold
import DigitSumExact.Lambda
import DigitSumCore.Generic

/-!
# The standing inequalities and the generic hypotheses for the written parameters

BLUEPRINT §3.16 `Params`, §6.1; PROOF Lemma 7.4 (c) items 1–8, Proposition 7.5 (the small sums, D4).
Throughout `p := params d b a' κ₀ A` and `(a, e, c, f) := (expA d, expE d, expC d, expF d)`;
`T₀ = b^{m₀}`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `E_small` of the exact package: `6.82·b·G^{3+2a'+κ₀}·b^{−2m₀/3}`, `G = ln b + 4` (D4) -/
noncomputable def Esm (d b a' κ₀ : ℕ) (A : ℝ) : ℝ :=
  6.82 * b * (Real.log b + 4) ^ (3 + 2 * a' + κ₀) *
    (b : ℝ) ^ (-(2 * ((params d b a' κ₀ A).m₀ : ℝ)) / 3)

section items

variable {d b a' κ₀ : ℕ} {A : ℝ}

/-! ### The fields of `params`, by definition -/

theorem params_m₀ : (params d b a' κ₀ A).m₀ = ⌈1.8 * A + (2 * a' + κ₀ : ℝ) / (2 * gE d)⌉₊ + 4 := rfl
theorem params_K₁ : (params d b a' κ₀ A).K₁ = expE d * (params d b a' κ₀ A).m₀ + a' + 1 := rfl
theorem params_K₂ : (params d b a' κ₀ A).K₂ = expF d * (params d b a' κ₀ A).m₀ + κ₀ + 1 := rfl
theorem params_τ₁ : (params d b a' κ₀ A).τ₁ = (2 * a' + κ₀ + 2 : ℝ) / (3 * gE d) := rfl
theorem params_Y : (params d b a' κ₀ A).Y =
    ((params d b a' κ₀ A).m₀ : ℝ) / 3 + 1.2 * A + 2 + (params d b a' κ₀ A).τ₁ := rfl
theorem params_cρ : (params d b a' κ₀ A).cρ = 17 * (params d b a' κ₀ A).Y := rfl
theorem params_D : (params d b a' κ₀ A).D = ⌈lam b * (params d b a' κ₀ A).K₁⌉₊ + (params d b a' κ₀ A).K₂
    + a' + ⌈2.2 * A + ((params d b a' κ₀ A).m₀ : ℝ) / 3⌉₊ + 4 := rfl
theorem params_Wlow : (params d b a' κ₀ A).Wlow = 2 * (params d b a' κ₀ A).D
    + ((params d b a' κ₀ A).K₁ + 2) * ⌈(params d b a' κ₀ A).cρ * Real.logb 2 b⌉₊ := rfl

/-- the standing facts used below (Lemma 7.4 (b), Lemma 1.5 (c)) -/
theorem standing (hd : 2 ≤ d) (hb : B0 d ≤ b) :
    (Real.log b + 4) ^ (3 * gE d) ≤ (b : ℝ) ∧ 151 < Real.log b ∧ 2 ^ 151 ≤ b ∧
      2 ^ (2 * expA d + expC d + 4) ≤ b ∧ (10 : ℝ) ≤ gE d ∧ expE d ≤ expF d :=
  let h := K_of_B0 hd hb
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2, gE_ge_ten hd, (expo_props d hd).2.1⟩

theorem b_ge_of_B0 (hd : 2 ≤ d) (hb : B0 d ≤ b) : 2 ^ 151 ≤ b := (K_of_B0 hd hb).2.2.1

/-- `K₁ ≤ ⌈λ_b K₁⌉` -/
theorem K₁_le_ceil (hb : 2 ≤ b) (K : ℕ) : K ≤ ⌈lam b * K⌉₊ := by
  have h1 := one_le_lam hb
  have hK : (0 : ℝ) ≤ K := Nat.cast_nonneg _
  have : (K : ℝ) ≤ ⌈lam b * K⌉₊ := le_trans (by nlinarith) (Nat.le_ceil _)
  exact_mod_cast this

/-- `D ≥ K₁ + K₂ + a' + ⌈2.2A + m₀/3⌉ + 4` -/
theorem D_ge (hb : 2 ≤ b) :
    (params d b a' κ₀ A).K₁ + (params d b a' κ₀ A).K₂ + a'
      + ⌈2.2 * A + ((params d b a' κ₀ A).m₀ : ℝ) / 3⌉₊ + 4 ≤ (params d b a' κ₀ A).D := by
  rw [params_D]
  have := K₁_le_ceil hb (params d b a' κ₀ A).K₁
  omega

/-- `m₀ ≥ 6` -/
theorem m₀_ge (hd : 2 ≤ d) (hA : 1 ≤ A) : 6 ≤ (params d b a' κ₀ A).m₀ := by
  rw [params_m₀]
  have hg := gE_ge_ten hd
  have h0 : (0 : ℝ) ≤ (2 * a' + κ₀ : ℝ) / (2 * gE d) := by positivity
  have h1 : (1 : ℝ) < 1.8 * A + (2 * a' + κ₀ : ℝ) / (2 * gE d) := by linarith
  have : 1 < ⌈1.8 * A + (2 * a' + κ₀ : ℝ) / (2 * gE d)⌉₊ := Nat.lt_ceil.mpr (by exact_mod_cast h1)
  omega

/-- `Y ≥ 2` (indeed `Y ≥ m₀/3 + 1.2A + 2`) -/
theorem Y_ge (hd : 2 ≤ d) (hA : 1 ≤ A) :
    ((params d b a' κ₀ A).m₀ : ℝ) / 3 + 1.2 * A + 2 ≤ (params d b a' κ₀ A).Y ∧
      (2 : ℝ) ≤ (params d b a' κ₀ A).Y := by
  rw [params_Y, params_τ₁]
  have hg := gE_ge_ten hd
  have h0 : (0 : ℝ) ≤ (2 * a' + κ₀ + 2 : ℝ) / (3 * gE d) := by positivity
  have hm : (0 : ℝ) ≤ ((params d b a' κ₀ A).m₀ : ℝ) := Nat.cast_nonneg _
  constructor <;> linarith

/-- `L = log₂ b ≥ 1` -/
theorem one_le_L (hb : 2 ≤ b) : (1 : ℝ) ≤ Real.logb 2 b := by
  have h2 : (2 : ℝ) ≤ b := by exact_mod_cast hb
  rw [← Real.logb_self_eq_one (by norm_num : (1 : ℝ) < 2)]
  exact (Real.logb_le_logb (by norm_num) (by norm_num) (by linarith)).mpr h2

/-- the two powers of `2` below `b` (Lemma 7.4 (c) 1) -/
theorem two_pows_le (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b) :
    2 ^ expA d ≤ b ∧ 2 ^ (expC d + 3) ≤ b ∧ 2 ^ (2 * expA d + 1) ≤ b :=
  ⟨(Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2,
    (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2,
    (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2⟩

/-- Lemma 7.4 (c) 1: `Q_{T₀} ≤ b^{K₁}`, `V_{T₀} ≤ b^{K₂}` -/
theorem item1 (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A) :
    QT b (expA d) (expE d) a' (b ^ (params d b a' κ₀ A).m₀) ≤ b ^ (params d b a' κ₀ A).K₁ ∧
    VT b (expC d) (expF d) κ₀ (b ^ (params d b a' κ₀ A).m₀) ≤ b ^ (params d b a' κ₀ A).K₂ := by
  obtain ⟨-, -, -, hb2, -, -⟩ := standing hd hb
  obtain ⟨ha, hc, -⟩ := two_pows_le hb2
  have hc1 : 2 ^ (expC d + 1) ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hc
  rw [params_K₁, params_K₂]
  generalize (params d b a' κ₀ A).m₀ = m
  unfold QT VT
  rw [← pow_mul, ← pow_mul]
  constructor
  · calc 2 ^ expA d * b ^ a' * b ^ (m * expE d) ≤ b * b ^ a' * b ^ (m * expE d) := by gcongr
      _ = b ^ (expE d * m + a' + 1) := by ring
  · calc 2 ^ (expC d + 1) * b ^ κ₀ * b ^ (m * expF d) ≤ b * b ^ κ₀ * b ^ (m * expF d) := by gcongr
      _ = b ^ (expF d * m + κ₀ + 1) := by ring

/-- Lemma 7.4 (c) 2: `p₀ = 2K₁ − 1`, `s₀ ≤ K₂`, `p₀ + s₀ ≤ g·m₀ + 2a' + κ₀ + 2` -/
theorem item2 (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A) :
    pT b (expA d) (expE d) a' (b ^ (params d b a' κ₀ A).m₀) = 2 * (params d b a' κ₀ A).K₁ - 1 ∧
    sT b (expC d) (expF d) κ₀ (b ^ (params d b a' κ₀ A).m₀) ≤ (params d b a' κ₀ A).K₂ ∧
    pT b (expA d) (expE d) a' (b ^ (params d b a' κ₀ A).m₀)
        + sT b (expC d) (expF d) κ₀ (b ^ (params d b a' κ₀ A).m₀)
      ≤ gE d * (params d b a' κ₀ A).m₀ + 2 * a' + κ₀ + 2 := by
  obtain ⟨-, -, hb151, hb2, -, -⟩ := standing hd hb
  obtain ⟨-, hc, ha1⟩ := two_pows_le hb2
  have hb1 : 1 < b := lt_of_lt_of_le (by norm_num) hb151
  have hbpos : 0 < b := by omega
  rw [params_K₁, params_K₂]
  have hgE : gE d = 2 * expE d + expF d := rfl
  rw [hgE]
  generalize (params d b a' κ₀ A).m₀ = m
  have hp : pT b (expA d) (expE d) a' (b ^ m) = 2 * expE d * m + 2 * a' + 1 := by
    unfold pT QT
    have e : 2 * (2 ^ expA d * b ^ a' * (b ^ m) ^ expE d) ^ 2
        = 2 ^ (2 * expA d + 1) * b ^ (2 * expE d * m + 2 * a') := by
      rw [← pow_mul]; ring
    rw [e]
    apply le_antisymm
    · rw [Nat.clog_le_iff_le_pow hb1]
      calc 2 ^ (2 * expA d + 1) * b ^ (2 * expE d * m + 2 * a')
          ≤ b * b ^ (2 * expE d * m + 2 * a') := by gcongr
        _ = b ^ (2 * expE d * m + 2 * a' + 1) := by ring
    · rw [Nat.succ_le_iff, Nat.lt_clog_iff_pow_lt hb1]
      have h2 : 1 < 2 ^ (2 * expA d + 1) := Nat.one_lt_two_pow (by omega)
      have hp : 0 < b ^ (2 * expE d * m + 2 * a') := pow_pos hbpos _
      nlinarith
  have hs : sT b (expC d) (expF d) κ₀ (b ^ m) ≤ expF d * m + κ₀ + 1 := by
    unfold sT VT
    rw [Nat.clog_le_iff_le_pow hb1, ← pow_mul]
    have hV : 0 < 2 ^ (expC d + 1) * b ^ κ₀ * b ^ (m * expF d) := by positivity
    calc 2 * (2 ^ (expC d + 1) * b ^ κ₀ * b ^ (m * expF d)) + 1
        ≤ 2 ^ (expC d + 3) * b ^ κ₀ * b ^ (m * expF d) := by
          have e : 2 ^ (expC d + 3) * b ^ κ₀ * b ^ (m * expF d)
              = 4 * (2 ^ (expC d + 1) * b ^ κ₀ * b ^ (m * expF d)) := by ring
          omega
      _ ≤ b * b ^ κ₀ * b ^ (m * expF d) := by gcongr
      _ = b ^ (expF d * m + κ₀ + 1) := by ring
  have e1 : 2 * expE d * m = 2 * (expE d * m) := by ring
  have e2 : (2 * expE d + expF d) * m = 2 * (expE d * m) + expF d * m := by ring
  refine ⟨by rw [hp]; omega, hs, ?_⟩
  rw [hp]
  omega

/-- `b^{n−1} < x` for `1 < x`, `n = ⌈log_b x⌉` -/
private theorem pow_clog_pred_lt {b x : ℕ} (hx : 1 < x) : b ^ (Nat.clog b x - 1) < x :=
  Nat.pow_pred_clog_lt_self b hx

/-- Lemma 7.4 (c) 3: `p_T + s_T ≤ 3 + 2a' + κ₀ + g·log_b T` for every `T ≥ 1` -/
theorem item3 (hd : 2 ≤ d) (hb : B0 d ≤ b) (T : ℕ) (hT : 1 ≤ T) :
    ((pT b (expA d) (expE d) a' T + sT b (expC d) (expF d) κ₀ T : ℕ) : ℝ)
      ≤ 3 + 2 * a' + κ₀ + gE d * Real.logb b T := by
  obtain ⟨-, -, hb151, hb2, -, -⟩ := standing hd hb
  have hb1 : 1 < b := lt_of_lt_of_le (by norm_num) hb151
  have hbpos : 0 < b := by omega
  set Q := QT b (expA d) (expE d) a' T with hQ
  set V := VT b (expC d) (expF d) κ₀ T with hV
  have hQ1 : 1 ≤ Q := Nat.mul_pos (Nat.mul_pos (by positivity) (pow_pos hbpos _)) (pow_pos hT _)
  have hV1 : 1 ≤ V := Nat.mul_pos (Nat.mul_pos (by positivity) (pow_pos hbpos _)) (pow_pos hT _)
  set p := pT b (expA d) (expE d) a' T with hp
  set s := sT b (expC d) (expF d) κ₀ T with hs
  have hp1 : b ^ (p - 1) < 2 * Q ^ 2 := pow_clog_pred_lt (by nlinarith)
  have hs1 : b ^ (s - 1) < 2 * V + 1 := pow_clog_pred_lt (by omega)
  have hpos : 1 ≤ p := Nat.clog_pos hb1 (by nlinarith)
  have hspos : 1 ≤ s := Nat.clog_pos hb1 (by omega)
  have hprod : b ^ (p - 1 + (s - 1)) < b ^ (1 + 2 * a' + κ₀) * T ^ gE d := by
    rw [pow_add]
    calc b ^ (p - 1) * b ^ (s - 1) < (2 * Q ^ 2) * (2 * V + 1) :=
          Nat.mul_lt_mul'' hp1 hs1
      _ ≤ (2 * Q ^ 2) * (4 * V) := Nat.mul_le_mul_left _ (by omega)
      _ = 2 ^ (2 * expA d + expC d + 4) * (b ^ (2 * a' + κ₀) * T ^ gE d) := by
          rw [hQ, hV]; unfold QT VT gE; ring
      _ ≤ b * (b ^ (2 * a' + κ₀) * T ^ gE d) := Nat.mul_le_mul_right _ hb2
      _ = b ^ (1 + 2 * a' + κ₀) * T ^ gE d := by ring
  have hR : (b : ℝ) ^ (p - 1 + (s - 1)) < (b : ℝ) ^ (1 + 2 * a' + κ₀) * (T : ℝ) ^ gE d := by
    exact_mod_cast hprod
  have hbR : (0 : ℝ) < b := by exact_mod_cast hbpos
  have hTR : (0 : ℝ) < T := by exact_mod_cast hT
  have hlog := Real.log_lt_log (by positivity) hR
  rw [Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow, Real.log_pow] at hlog
  have hlb : 0 < Real.log b := Real.log_pos (by exact_mod_cast hb1)
  have hcast : ((p - 1 + (s - 1) : ℕ) : ℝ) = (p : ℝ) + s - 2 := by
    rw [Nat.cast_add, Nat.cast_sub hpos, Nat.cast_sub hspos]; push_cast; ring
  rw [hcast] at hlog
  push_cast at hlog ⊢
  rw [Real.logb, mul_div_assoc']
  rw [← sub_nonneg]
  have key : ((p : ℝ) + s) * Real.log b ≤ (3 + 2 * a' + κ₀) * Real.log b + gE d * Real.log T := by
    nlinarith
  have : 3 + 2 * (a' : ℝ) + κ₀ + gE d * Real.log T / Real.log b - (p + s)
      = ((3 + 2 * a' + κ₀) * Real.log b + gE d * Real.log T - (p + s) * Real.log b) / Real.log b := by
    field_simp
  rw [this]
  apply div_nonneg _ hlb.le
  linarith

/-- Lemma 7.4 (c) 4: `p₀ ≤ D`, `s₀ ≤ D`, `p₀ + s₀ ≤ 2D ≤ w` -/
theorem item4 {w : ℕ} (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A)
    (hw : (params d b a' κ₀ A).Wlow ≤ w) :
    pT b (expA d) (expE d) a' (b ^ (params d b a' κ₀ A).m₀) ≤ (params d b a' κ₀ A).D ∧
    sT b (expC d) (expF d) κ₀ (b ^ (params d b a' κ₀ A).m₀) ≤ (params d b a' κ₀ A).D ∧
    pT b (expA d) (expE d) a' (b ^ (params d b a' κ₀ A).m₀)
        + sT b (expC d) (expF d) κ₀ (b ^ (params d b a' κ₀ A).m₀) ≤ 2 * (params d b a' κ₀ A).D ∧
    2 * (params d b a' κ₀ A).D ≤ w := by
  obtain ⟨-, -, hb151, -, -, hef⟩ := standing hd hb
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb151
  obtain ⟨hp, hs, -⟩ := item2 (a' := a') hd hb hκ hA
  have hD := D_ge (d := d) (a' := a') (κ₀ := κ₀) (A := A) hb2
  have hW := params_Wlow (d := d) (b := b) (a' := a') (κ₀ := κ₀) (A := A)
  have hK₁ := params_K₁ (d := d) (b := b) (a' := a') (κ₀ := κ₀) (A := A)
  have hK₂ := params_K₂ (d := d) (b := b) (a' := a') (κ₀ := κ₀) (A := A)
  have hem : expE d * (params d b a' κ₀ A).m₀ ≤ expF d * (params d b a' κ₀ A).m₀ :=
    Nat.mul_le_mul_right _ hef
  refine ⟨by omega, by omega, by omega, by omega⟩

/-- Lemma 7.4 (c) 5: `D ≥ K₁ + K₂ + 2`, `D ≥ K₂ + 4`, `D ≥ K₁ + 1`, `D ≥ ⌈λ_b K₁⌉` -/
theorem item5 (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A) :
    (params d b a' κ₀ A).K₁ + (params d b a' κ₀ A).K₂ + 2 ≤ (params d b a' κ₀ A).D ∧
    (params d b a' κ₀ A).K₂ + 4 ≤ (params d b a' κ₀ A).D ∧
    (params d b a' κ₀ A).K₁ + 1 ≤ (params d b a' κ₀ A).D ∧
    ⌈lam b * (params d b a' κ₀ A).K₁⌉₊ ≤ (params d b a' κ₀ A).D := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) (b_ge_of_B0 hd hb)
  have hD := D_ge (d := d) (a' := a') (κ₀ := κ₀) (A := A) hb2
  have hD' := params_D (d := d) (b := b) (a' := a') (κ₀ := κ₀) (A := A)
  refine ⟨by omega, by omega, by omega, by omega⟩

/-- Lemma 7.4 (c) 6: `D − K₂ ≥ A + Y + log_b(2π)` -/
theorem item6 (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A) :
    A + (params d b a' κ₀ A).Y + Real.logb b (2 * Real.pi)
      ≤ ((params d b a' κ₀ A).D : ℝ) - (params d b a' κ₀ A).K₂ := by
  obtain ⟨-, -, hb151, -, hg, -⟩ := standing hd hb
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb151
  have hb8 : (8 : ℝ) ≤ b := by
    have : 8 ≤ b := le_trans (by norm_num) hb151
    exact_mod_cast this
  -- log_b(2π) ≤ 1
  have hl : Real.logb b (2 * Real.pi) ≤ 1 := by
    rw [← Real.logb_self_eq_one (by linarith : (1 : ℝ) < b)]
    exact (Real.logb_le_logb (by linarith) (by positivity) (by linarith)).mpr
      (by linarith [Real.pi_le_four])
  -- τ₁ ≤ a' + 1
  have hτ : (params d b a' κ₀ A).τ₁ ≤ a' + 1 := by
    rw [params_τ₁, div_le_iff₀ (by linarith)]
    have hκR : (κ₀ : ℝ) ≤ gE d := by exact_mod_cast hκ.2
    have ha : (0 : ℝ) ≤ a' := Nat.cast_nonneg _
    nlinarith
  have hD := D_ge (d := d) (a' := a') (κ₀ := κ₀) (A := A) hb2
  have hDR : ((params d b a' κ₀ A).K₁ + (params d b a' κ₀ A).K₂ + a'
      + ⌈2.2 * A + ((params d b a' κ₀ A).m₀ : ℝ) / 3⌉₊ + 4 : ℕ) ≤ ((params d b a' κ₀ A).D : ℝ) := by
    exact_mod_cast hD
  push_cast at hDR
  have hc := Nat.le_ceil (2.2 * A + ((params d b a' κ₀ A).m₀ : ℝ) / 3)
  have hK₁ : (a' : ℝ) + 1 ≤ (params d b a' κ₀ A).K₁ := by
    rw [params_K₁]; push_cast
    have : (0 : ℝ) ≤ expE d * (params d b a' κ₀ A).m₀ := by positivity
    linarith
  rw [params_Y]
  linarith

/-- Lemma 7.4 (c) 7: `2m₀/3 ≥ 1.2A + (2a' + κ₀)/(3g) + 8/3` -/
theorem item7 (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A) :
    1.2 * A + (2 * a' + κ₀ : ℝ) / (3 * gE d) + 8 / 3 ≤ 2 * ((params d b a' κ₀ A).m₀ : ℝ) / 3 := by
  have hg := gE_ge_ten hd
  have hc := Nat.le_ceil (1.8 * A + (2 * a' + κ₀ : ℝ) / (2 * gE d))
  have hm : ((params d b a' κ₀ A).m₀ : ℝ)
      = (⌈1.8 * A + (2 * a' + κ₀ : ℝ) / (2 * gE d)⌉₊ : ℝ) + 4 := by
    rw [params_m₀]; push_cast; ring
  have e : (2 * a' + κ₀ : ℝ) / (3 * gE d) = 2 / 3 * ((2 * a' + κ₀ : ℝ) / (2 * gE d)) := by
    field_simp
  rw [hm, e]
  linarith

/-- Lemma 7.4 (c) 8: `M' = w − 2D ≥ (K₁ + 2)⌈c_ρL⌉`, `⌊M'/(K₁ + 2)⌋ ≥ ⌈c_ρL⌉`, `M' ≥ K₁ + 2 + Y`,
`M' ≥ 64` -/
theorem item8 {w : ℕ} (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A)
    (hw : (params d b a' κ₀ A).Wlow ≤ w) :
    ((params d b a' κ₀ A).K₁ + 2) * ⌈(params d b a' κ₀ A).cρ * Real.logb 2 b⌉₊
        ≤ w - 2 * (params d b a' κ₀ A).D ∧
    ⌈(params d b a' κ₀ A).cρ * Real.logb 2 b⌉₊
        ≤ (w - 2 * (params d b a' κ₀ A).D) / ((params d b a' κ₀ A).K₁ + 2) ∧
    ((params d b a' κ₀ A).K₁ : ℝ) + 2 + (params d b a' κ₀ A).Y
        ≤ ((w - 2 * (params d b a' κ₀ A).D : ℕ) : ℝ) ∧
    64 ≤ w - 2 * (params d b a' κ₀ A).D := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) (b_ge_of_B0 hd hb)
  have hW := params_Wlow (d := d) (b := b) (a' := a') (κ₀ := κ₀) (A := A)
  obtain ⟨-, hY2⟩ := Y_ge (b := b) (a' := a') (κ₀ := κ₀) hd hA
  have hL := one_le_L hb2
  set n := ⌈(params d b a' κ₀ A).cρ * Real.logb 2 b⌉₊ with hn
  set x := (params d b a' κ₀ A).K₁ + 2 with hx
  set N := w - 2 * (params d b a' κ₀ A).D with hN
  have h1 : x * n ≤ N := by omega
  -- `17 Y ≤ c_ρ L ≤ n`
  have hcL : 17 * (params d b a' κ₀ A).Y ≤ (n : ℝ) := by
    refine le_trans ?_ (Nat.le_ceil _)
    rw [params_cρ]; nlinarith
  have hn34 : 34 ≤ n := by
    have : (34 : ℝ) ≤ n := by linarith
    exact_mod_cast this
  have hx3 : 3 ≤ x := by
    have := params_K₁ (d := d) (b := b) (a' := a') (κ₀ := κ₀) (A := A)
    omega
  refine ⟨h1, (Nat.le_div_iff_mul_le (k := x) (by omega)).mpr (by rw [mul_comm]; exact h1), ?_, ?_⟩
  · have hxn : x + n ≤ x * n := by nlinarith
    have hR : ((x + n : ℕ) : ℝ) ≤ (N : ℝ) := by exact_mod_cast hxn.trans h1
    push_cast at hR
    have hxR : ((params d b a' κ₀ A).K₁ : ℝ) + 2 = (x : ℝ) := by rw [hx]; push_cast; ring
    rw [hxR]
    linarith
  · nlinarith

end items

/-- `r = 2^{−2/3} ≤ 0.63` (N8, by cubing) -/
theorem r_le : (2 : ℝ) ^ (-(2 / 3 : ℝ)) ≤ 0.63 := by
  have h0 : (0 : ℝ) ≤ (2 : ℝ) ^ (-(2 / 3 : ℝ)) := by positivity
  have h3 : ((2 : ℝ) ^ (-(2 / 3 : ℝ))) ^ 3 = 1 / 4 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num),
      show (-(2 / 3 : ℝ)) * ((3 : ℕ) : ℝ) = ((-2 : ℤ) : ℝ) by norm_num, Real.rpow_intCast]
    norm_num
  rw [← pow_le_pow_iff_left₀ h0 (by norm_num) (by norm_num : (3 : ℕ) ≠ 0), h3]
  norm_num

/-- `t^{1/3}/t = b^{−2m/3}·(2^{−2/3})^j` for `t = b^m·2^j` -/
theorem cube_root_ratio {b : ℕ} (hb : 0 < b) (m j : ℕ) :
    ((b : ℝ) ^ m * 2 ^ j) ^ (1 / 3 : ℝ) / ((b : ℝ) ^ m * 2 ^ j)
      = (b : ℝ) ^ (-(2 * (m : ℝ)) / 3) * ((2 : ℝ) ^ (-(2 / 3 : ℝ))) ^ j := by
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb
  have ht : (0 : ℝ) < (b : ℝ) ^ m * 2 ^ j := by positivity
  have e1 : ((b : ℝ) ^ m * 2 ^ j) ^ (1 / 3 : ℝ) / ((b : ℝ) ^ m * 2 ^ j)
      = ((b : ℝ) ^ m * 2 ^ j) ^ (-(2 / 3 : ℝ)) := by
    rw [show (-(2 / 3 : ℝ)) = 1 / 3 - 1 by norm_num, Real.rpow_sub ht, Real.rpow_one]
  rw [e1, Real.mul_rpow (by positivity) (by positivity)]
  congr 1
  · rw [← Real.rpow_natCast (b : ℝ) m, ← Real.rpow_mul hbR.le]
    congr 1
    ring
  · rw [← Real.rpow_natCast (2 : ℝ) j, ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 2),
      ← Real.rpow_natCast ((2 : ℝ) ^ (-(2 / 3 : ℝ))) j, ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 2)]
    congr 1
    ring

/-- one term of `hsmall` (D4, exact summation, `k = 3`) -/
theorem exact_term {d b a' κ₀ : ℕ} {A : ℝ} (hd : 2 ≤ d) (hb : B0 d ≤ b) (j : ℕ) :
    2 * (b : ℝ) * (Real.log b + 4) ^
        (pT b (expA d) (expE d) a' (b ^ (params d b a' κ₀ A).m₀ * 2 ^ (j + 1))
          + sT b (expC d) (expF d) κ₀ (b ^ (params d b a' κ₀ A).m₀ * 2 ^ (j + 1)))
        / ((b ^ (params d b a' κ₀ A).m₀ * 2 ^ j : ℕ) : ℝ)
      ≤ (2 * 1.26 * (b : ℝ) * (Real.log b + 4) ^ (3 + 2 * a' + κ₀)
          * (b : ℝ) ^ (-(2 * ((params d b a' κ₀ A).m₀ : ℝ)) / 3)) * ((2 : ℝ) ^ (-(2 / 3 : ℝ))) ^ j := by
  obtain ⟨hK, hlog, hb151, hb2, hg, -⟩ := standing hd hb
  have hb1 : 2 ≤ b := le_trans (by norm_num) hb151
  have hbpos : 0 < b := by omega
  have hbR : (0 : ℝ) < b := by exact_mod_cast hbpos
  set m := (params d b a' κ₀ A).m₀
  set G := Real.log b + 4 with hGdef
  have hG1 : 1 ≤ G := by linarith
  have hk : G ^ (3 * (2 * expE d + expF d)) ≤ (b : ℝ) := hK
  have hT' : 1 ≤ b ^ m * 2 ^ (j + 1) := Nat.mul_pos (pow_pos hbpos _) (by positivity)
  have hX := G_pow_le (k := 3) (a' := a') (κ₀ := κ₀) (by omega) hG1 hb2 hk hT'
  set p := pT b (expA d) (expE d) a' (b ^ m * 2 ^ (j + 1))
  set s := sT b (expC d) (expF d) κ₀ (b ^ m * 2 ^ (j + 1))
  set X := G ^ (p + s - (2 * a' + κ₀ + 3)) with hXdef
  set t : ℝ := (b : ℝ) ^ m * 2 ^ j with htdef
  have ht : 0 < t := by positivity
  have hcast : ((b ^ m * 2 ^ (j + 1) : ℕ) : ℝ) = 2 * t := by rw [htdef]; push_cast; ring
  have hcastj : ((b ^ m * 2 ^ j : ℕ) : ℝ) = t := by rw [htdef]; push_cast; ring
  rw [hcast] at hX
  have hX0 : 0 ≤ X := by positivity
  have hcube : (t ^ (1 / 3 : ℝ)) ^ 3 = t := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul ht.le]; norm_num
  have hX' : X ≤ 1.26 * t ^ (1 / 3 : ℝ) := by
    rw [← pow_le_pow_iff_left₀ hX0 (by positivity) (by norm_num : (3 : ℕ) ≠ 0), mul_pow, hcube]
    nlinarith
  have hps : G ^ (p + s) ≤ G ^ (3 + 2 * a' + κ₀) * X := by
    rw [hXdef, ← pow_add]
    exact pow_le_pow_right₀ hG1 (by omega)
  have hid := cube_root_ratio hbpos m j
  rw [← htdef] at hid
  rw [hcastj]
  calc 2 * (b : ℝ) * G ^ (p + s) / t ≤ 2 * (b : ℝ) * (G ^ (3 + 2 * a' + κ₀) * (1.26 * t ^ (1 / 3 : ℝ))) / t := by
        gcongr
        exact hps.trans (mul_le_mul_of_nonneg_left hX' (by positivity))
    _ = 2 * 1.26 * (b : ℝ) * G ^ (3 + 2 * a' + κ₀) * (t ^ (1 / 3 : ℝ) / t) := by ring
    _ = _ := by rw [hid]; ring

/-- §6.1: the generic hypotheses hold for the written parameters, with `Λ = ⌈λ_b K₁⌉`,
`T₀ = b^{m₀}`, `T_j = b^{m₀}·2^j`, `G = ln b + 4`, `E_small = Esm` -/
theorem exact_coreHyp {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ}
    (h : HypB d b a' κ₀ w M A P m₁) :
    CoreHyp b w (params d b a' κ₀ A).D (expA d) (expE d) (expC d) (expF d) a' κ₀
      (params d b a' κ₀ A).K₁ (params d b a' κ₀ A).K₂ ⌈lam b * (params d b a' κ₀ A).K₁⌉₊
      (b ^ (params d b a' κ₀ A).m₀) (Real.log b + 4)
      (fun j => b ^ (params d b a' κ₀ A).m₀ * 2 ^ j) (Esm d b a' κ₀ A) := by
  have hb151 := b_ge_of_B0 h.hd h.hb
  have hbpos : 0 < b := lt_of_lt_of_le (by norm_num) hb151
  obtain ⟨i1Q, i1V⟩ := item1 (a' := a') h.hd h.hb h.hκ h.hA
  obtain ⟨i4p, i4s, -, i4w⟩ := item4 (a' := a') h.hd h.hb h.hκ h.hA h.hw.1
  obtain ⟨i5a, -, -, i5d⟩ := item5 (a' := a') h.hd h.hb h.hκ h.hA
  refine ⟨le_trans (by norm_num) hb151, i4w, le_refl _, Nat.one_le_pow _ _ hbpos, i1Q, i1V, i5a,
    stabIndex_lam (le_trans (by norm_num) hb151) _, i5d, i4p, i4s, ?_, by simp, ?_⟩
  · refine strictMono_nat_of_lt_succ fun j => ?_
    have : 0 < b ^ (params d b a' κ₀ A).m₀ * 2 ^ j := Nat.mul_pos (pow_pos hbpos _) (by positivity)
    show b ^ (params d b a' κ₀ A).m₀ * 2 ^ j < b ^ (params d b a' κ₀ A).m₀ * 2 ^ (j + 1)
    rw [pow_succ, ← mul_assoc]
    omega
  · intro J
    set Cst := 2 * 1.26 * (b : ℝ) * (Real.log b + 4) ^ (3 + 2 * a' + κ₀)
          * (b : ℝ) ^ (-(2 * ((params d b a' κ₀ A).m₀ : ℝ)) / 3) with hC
    set r := (2 : ℝ) ^ (-(2 / 3 : ℝ)) with hr
    have hr0 : 0 ≤ r := by positivity
    have hr1 := r_le
    rw [← hr] at hr1
    have hlog : 0 ≤ Real.log b := Real.log_nonneg (by exact_mod_cast hbpos)
    have hβ : 0 ≤ (b : ℝ) ^ (-(2 * ((params d b a' κ₀ A).m₀ : ℝ)) / 3) := by positivity
    have hGc : 0 ≤ (Real.log b + 4) ^ (3 + 2 * a' + κ₀) := by positivity
    have hgeom : ∑ j ∈ range J, r ^ j ≤ 1 / (1 - r) := by
      rw [Finset.range_eq_Ico]
      have := geom_sum_Ico_le_of_lt_one (m := 0) (n := J) hr0 (by linarith)
      simpa using this
    calc _ ≤ ∑ j ∈ range J, Cst * r ^ j := Finset.sum_le_sum fun j _ => exact_term h.hd h.hb j
      _ = Cst * ∑ j ∈ range J, r ^ j := by rw [Finset.mul_sum]
      _ ≤ Cst * (1 / (1 - r)) := by
          gcongr
      _ ≤ Esm d b a' κ₀ A := by
          unfold Esm
          rw [hC]
          have h1r : 0 < 1 - r := by linarith
          have hq : 2 * 1.26 * (1 / (1 - r)) ≤ (6.82 : ℝ) := by
            rw [mul_one_div, div_le_iff₀ h1r]; nlinarith
          have hbase : 0 ≤ (b : ℝ) * (Real.log b + 4) ^ (3 + 2 * a' + κ₀)
              * (b : ℝ) ^ (-(2 * ((params d b a' κ₀ A).m₀ : ℝ)) / 3) := by positivity
          calc 2 * 1.26 * (b : ℝ) * (Real.log b + 4) ^ (3 + 2 * a' + κ₀)
                * (b : ℝ) ^ (-(2 * ((params d b a' κ₀ A).m₀ : ℝ)) / 3) * (1 / (1 - r))
              = (2 * 1.26 * (1 / (1 - r))) * ((b : ℝ) * (Real.log b + 4) ^ (3 + 2 * a' + κ₀)
                * (b : ℝ) ^ (-(2 * ((params d b a' κ₀ A).m₀ : ℝ)) / 3)) := by ring
            _ ≤ 6.82 * ((b : ℝ) * (Real.log b + 4) ^ (3 + 2 * a' + κ₀)
                * (b : ℝ) ^ (-(2 * ((params d b a' κ₀ A).m₀ : ℝ)) / 3)) :=
                mul_le_mul_of_nonneg_right hq hbase
            _ = _ := by ring

end DigitSum
