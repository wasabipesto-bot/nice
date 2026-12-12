import DigitSumLow.Dyadic.Main
import DigitSumExact.Headline

/-!
# The headline forms of Theorem T at the lower thresholds (runner TH; audit gap G1)

Design: `PUSH24/TH/DESIGN.md`. For each stage (written exponents `low_C_written`, Theorem A′ `low_C`,
dyadic arcs `low_C_dy`), with the stage's thresholds `(ln b + 4)^(k·g) ≤ b^(k−1)` and its separate
2-power condition as hypotheses:

* (i) `low_C_*_large`: Theorem T for every `w ≥ b`, under the explicit condition (R) on `b`
  (`4·10⁶·D₁²·(2 + 0.44 ln b) ≤ b`, `4·W₁ ≤ b`, `D₁`, `W₁` the parameters at `A = 1`);
* (ii) `digit_sum_local_limit_*`: the local limit theorem, `∀ ε > 0, ∃ m₀, …` (verbatim the statement of
  `DigitSumExact.digit_sum_local_limit` with `B₀(d) ≤ b` replaced by the stage's conditions);
* (iii) `digit_sum_local_limit_gaussian_*`: the same with the Gaussian main term;
* a corollary of (ii), (iii) for stage 3 at `k = 4`: `b ≥ 2^40, 2^237, 2^1190` for `d = 2, 3, 4`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-! ## The parameters are affine in `A` -/

private theorem aff_le {c x A : ℕ} (hA : 1 ≤ A) (hx : x ≤ c + A) : x ≤ A * (c + 1) := by
  have : c ≤ A * c := Nat.le_mul_of_pos_left c hA
  nlinarith

theorem lowParams_D_le (e f k b a' A : ℕ) (hb : 2 ≤ b) (hA : 1 ≤ A) :
    (lowParams e f k b a' 1 A).D ≤ A * (lowParams e f k b a' 1 1).D := by
  set p := lowParams e f k b a' 1 A with hp
  set q := lowParams e f k b a' 1 1 with hq
  have hDp : p.D = ⌈lam b * p.K₁⌉₊ + 2 * p.K₁ + p.K₂ + A + p.Y + 2 := rfl
  have hDq : q.D = ⌈lam b * q.K₁⌉₊ + 2 * q.K₁ + q.K₂ + 1 + q.Y + 2 := rfl
  have hYp : p.Y = (k - 1) * p.m + a' + 1 + 2 * A + 4 := rfl
  have hYq : q.Y = (k - 1) * q.m + a' + 1 + 2 * 1 + 4 := rfl
  have hK1p : p.K₁ = e * k * p.m + a' + 1 := rfl
  have hK1q : q.K₁ = e * k * q.m + a' + 1 := rfl
  have hK2p : p.K₂ = f * k * p.m + 1 + 1 := rfl
  have hK2q : q.K₂ = f * k * q.m + 1 + 1 := rfl
  have hmp : p.m = a' + 1 + 2 * A + 3 + p.k₂ := rfl
  have hmq : q.m = a' + 1 + 2 * 1 + 3 + q.k₂ := rfl
  have hk2 : p.k₂ = q.k₂ := rfl
  clear_value p q
  have hm : p.m ≤ A * q.m := by
    rw [hmp, hmq, hk2]; linarith [Nat.le_mul_of_pos_left (a' + 1 + 3 + q.k₂) hA,
      Nat.le_mul_of_pos_left (2 * (a' + 1 + 2 * q.k₂ + 7)) hA]
  have hK1 : p.K₁ ≤ A * q.K₁ := by
    rw [hK1p, hK1q]
    have := Nat.mul_le_mul_left (e * k) hm
    linarith [Nat.le_mul_of_pos_left (a' + 1) hA]
  have hK2 : p.K₂ ≤ A * q.K₂ := by
    rw [hK2p, hK2q]
    have := Nat.mul_le_mul_left (f * k) hm
    linarith [Nat.le_mul_of_pos_left 2 hA]
  have hY : p.Y ≤ A * q.Y := by
    rw [hYp, hYq]
    have := Nat.mul_le_mul_left (k - 1) hm
    linarith [Nat.le_mul_of_pos_left (a' + 1 + 4) hA]
  have hlam : (0 : ℝ) ≤ lam b := le_trans zero_le_one (one_le_lam hb)
  have hc : ⌈lam b * p.K₁⌉₊ ≤ A * ⌈lam b * q.K₁⌉₊ := by
    apply Nat.ceil_le.mpr
    have h1 : ((p.K₁ : ℕ) : ℝ) ≤ (A : ℝ) * q.K₁ := by exact_mod_cast hK1
    have h2 := Nat.le_ceil (lam b * q.K₁)
    push_cast
    calc lam b * p.K₁ ≤ lam b * ((A : ℝ) * q.K₁) := mul_le_mul_of_nonneg_left h1 hlam
      _ = (A : ℝ) * (lam b * q.K₁) := by ring
      _ ≤ (A : ℝ) * ⌈lam b * q.K₁⌉₊ := mul_le_mul_of_nonneg_left h2 (Nat.cast_nonneg _)
  rw [hDp, hDq]
  linarith [Nat.le_mul_of_pos_left 2 hA]

theorem lowParams_W_le (e f k b a' A : ℕ) (hb : 2 ≤ b) (hA : 1 ≤ A) :
    (lowParams e f k b a' 1 A).W ≤ A ^ 2 * (lowParams e f k b a' 1 1).W := by
  have hD := lowParams_D_le e f k b a' A hb hA
  set p := lowParams e f k b a' 1 A with hp
  set q := lowParams e f k b a' 1 1 with hq
  have hWp : p.W = 2 * p.D + 17 * (p.K₁ + 2) * p.Y * (Nat.log 2 b + 1) := rfl
  have hWq : q.W = 2 * q.D + 17 * (q.K₁ + 2) * q.Y * (Nat.log 2 b + 1) := rfl
  have hYp : p.Y = (k - 1) * p.m + a' + 1 + 2 * A + 4 := rfl
  have hYq : q.Y = (k - 1) * q.m + a' + 1 + 2 * 1 + 4 := rfl
  have hK1p : p.K₁ = e * k * p.m + a' + 1 := rfl
  have hK1q : q.K₁ = e * k * q.m + a' + 1 := rfl
  have hmp : p.m = a' + 1 + 2 * A + 3 + p.k₂ := rfl
  have hmq : q.m = a' + 1 + 2 * 1 + 3 + q.k₂ := rfl
  have hk2 : p.k₂ = q.k₂ := rfl
  clear_value p q
  have hm : p.m ≤ A * q.m := by
    rw [hmp, hmq, hk2]; linarith [Nat.le_mul_of_pos_left (a' + 1 + 3 + q.k₂) hA,
      Nat.le_mul_of_pos_left (2 * (a' + 1 + 2 * q.k₂ + 7)) hA]
  have hK1 : p.K₁ + 2 ≤ A * (q.K₁ + 2) := by
    rw [hK1p, hK1q]
    have := Nat.mul_le_mul_left (e * k) hm
    linarith [Nat.le_mul_of_pos_left (a' + 1) hA]
  have hY : p.Y ≤ A * q.Y := by
    rw [hYp, hYq]
    have := Nat.mul_le_mul_left (k - 1) hm
    linarith [Nat.le_mul_of_pos_left (a' + 1 + 4) hA]
  have hAA : A ≤ A ^ 2 := by rw [sq]; exact Nat.le_mul_of_pos_left A hA
  have h1 : 2 * p.D ≤ A ^ 2 * (2 * q.D) := by
    have := Nat.mul_le_mul_right q.D hAA
    linarith
  have h2 : 17 * (p.K₁ + 2) * p.Y * (Nat.log 2 b + 1)
      ≤ 17 * (A * (q.K₁ + 2)) * (A * q.Y) * (Nat.log 2 b + 1) :=
    Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (le_refl 17) hK1) hY) (le_refl _)
  have e2 : 17 * (A * (q.K₁ + 2)) * (A * q.Y) * (Nat.log 2 b + 1)
      = A ^ 2 * (17 * (q.K₁ + 2) * q.Y * (Nat.log 2 b + 1)) := by ring
  rw [e2] at h2
  rw [hWp, hWq]
  calc 2 * p.D + 17 * (p.K₁ + 2) * p.Y * (Nat.log 2 b + 1)
      ≤ A ^ 2 * (2 * q.D) + A ^ 2 * (17 * (q.K₁ + 2) * q.Y * (Nat.log 2 b + 1)) := add_le_add h1 h2
    _ = A ^ 2 * (2 * q.D + 17 * (q.K₁ + 2) * q.Y * (Nat.log 2 b + 1)) := by ring

theorem lowParamsD_D_le (e f k b a' A : ℕ) (hb : 2 ≤ b) (hA : 1 ≤ A) :
    (lowParamsD e f k b a' 1 A).D ≤ A * (lowParamsD e f k b a' 1 1).D := by
  set p := lowParamsD e f k b a' 1 A with hp
  set q := lowParamsD e f k b a' 1 1 with hq
  have hDp : p.D = ⌈lam b * p.K₁⌉₊ + 2 * p.K₁ + p.K₂ + A + p.Y + 2 := rfl
  have hDq : q.D = ⌈lam b * q.K₁⌉₊ + 2 * q.K₁ + q.K₂ + 1 + q.Y + 2 := rfl
  have hYp : p.Y = 2 * (k - 1) * p.m + a' + 1 + 2 * A + 4 := rfl
  have hYq : q.Y = 2 * (k - 1) * q.m + a' + 1 + 2 * 1 + 4 := rfl
  have hK1p : p.K₁ = e * k * p.m + a' + 1 := rfl
  have hK1q : q.K₁ = e * k * q.m + a' + 1 := rfl
  have hK2p : p.K₂ = f * k * p.m + 1 + 1 := rfl
  have hK2q : q.K₂ = f * k * q.m + 1 + 1 := rfl
  have hmp : p.m = 2 * (a' + 1 + 2 * A + 2 * p.k₂ + 7) := rfl
  have hmq : q.m = 2 * (a' + 1 + 2 * 1 + 2 * q.k₂ + 7) := rfl
  have hk2 : p.k₂ = q.k₂ := rfl
  clear_value p q
  have hm : p.m ≤ A * q.m := by
    rw [hmp, hmq, hk2]; linarith [Nat.le_mul_of_pos_left (a' + 1 + 3 + q.k₂) hA,
      Nat.le_mul_of_pos_left (2 * (a' + 1 + 2 * q.k₂ + 7)) hA]
  have hK1 : p.K₁ ≤ A * q.K₁ := by
    rw [hK1p, hK1q]
    have := Nat.mul_le_mul_left (e * k) hm
    linarith [Nat.le_mul_of_pos_left (a' + 1) hA]
  have hK2 : p.K₂ ≤ A * q.K₂ := by
    rw [hK2p, hK2q]
    have := Nat.mul_le_mul_left (f * k) hm
    linarith [Nat.le_mul_of_pos_left 2 hA]
  have hY : p.Y ≤ A * q.Y := by
    rw [hYp, hYq]
    have := Nat.mul_le_mul_left (2 * (k - 1)) hm
    linarith [Nat.le_mul_of_pos_left (a' + 1 + 4) hA]
  have hlam : (0 : ℝ) ≤ lam b := le_trans zero_le_one (one_le_lam hb)
  have hc : ⌈lam b * p.K₁⌉₊ ≤ A * ⌈lam b * q.K₁⌉₊ := by
    apply Nat.ceil_le.mpr
    have h1 : ((p.K₁ : ℕ) : ℝ) ≤ (A : ℝ) * q.K₁ := by exact_mod_cast hK1
    have h2 := Nat.le_ceil (lam b * q.K₁)
    push_cast
    calc lam b * p.K₁ ≤ lam b * ((A : ℝ) * q.K₁) := mul_le_mul_of_nonneg_left h1 hlam
      _ = (A : ℝ) * (lam b * q.K₁) := by ring
      _ ≤ (A : ℝ) * ⌈lam b * q.K₁⌉₊ := mul_le_mul_of_nonneg_left h2 (Nat.cast_nonneg _)
  rw [hDp, hDq]
  linarith [Nat.le_mul_of_pos_left 2 hA]

theorem lowParamsD_W_le (e f k b a' A : ℕ) (hb : 2 ≤ b) (hA : 1 ≤ A) :
    (lowParamsD e f k b a' 1 A).W ≤ A ^ 2 * (lowParamsD e f k b a' 1 1).W := by
  have hD := lowParamsD_D_le e f k b a' A hb hA
  set p := lowParamsD e f k b a' 1 A with hp
  set q := lowParamsD e f k b a' 1 1 with hq
  have hWp : p.W = 2 * p.D + 17 * (p.K₁ + 2) * p.Y * (Nat.log 2 b + 1) := rfl
  have hWq : q.W = 2 * q.D + 17 * (q.K₁ + 2) * q.Y * (Nat.log 2 b + 1) := rfl
  have hYp : p.Y = 2 * (k - 1) * p.m + a' + 1 + 2 * A + 4 := rfl
  have hYq : q.Y = 2 * (k - 1) * q.m + a' + 1 + 2 * 1 + 4 := rfl
  have hK1p : p.K₁ = e * k * p.m + a' + 1 := rfl
  have hK1q : q.K₁ = e * k * q.m + a' + 1 := rfl
  have hmp : p.m = 2 * (a' + 1 + 2 * A + 2 * p.k₂ + 7) := rfl
  have hmq : q.m = 2 * (a' + 1 + 2 * 1 + 2 * q.k₂ + 7) := rfl
  have hk2 : p.k₂ = q.k₂ := rfl
  clear_value p q
  have hm : p.m ≤ A * q.m := by
    rw [hmp, hmq, hk2]; linarith [Nat.le_mul_of_pos_left (a' + 1 + 3 + q.k₂) hA,
      Nat.le_mul_of_pos_left (2 * (a' + 1 + 2 * q.k₂ + 7)) hA]
  have hK1 : p.K₁ + 2 ≤ A * (q.K₁ + 2) := by
    rw [hK1p, hK1q]
    have := Nat.mul_le_mul_left (e * k) hm
    linarith [Nat.le_mul_of_pos_left (a' + 1) hA]
  have hY : p.Y ≤ A * q.Y := by
    rw [hYp, hYq]
    have := Nat.mul_le_mul_left (2 * (k - 1)) hm
    linarith [Nat.le_mul_of_pos_left (a' + 1 + 4) hA]
  have hAA : A ≤ A ^ 2 := by rw [sq]; exact Nat.le_mul_of_pos_left A hA
  have h1 : 2 * p.D ≤ A ^ 2 * (2 * q.D) := by
    have := Nat.mul_le_mul_right q.D hAA
    linarith
  have h2 : 17 * (p.K₁ + 2) * p.Y * (Nat.log 2 b + 1)
      ≤ 17 * (A * (q.K₁ + 2)) * (A * q.Y) * (Nat.log 2 b + 1) :=
    Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (le_refl 17) hK1) hY) (le_refl _)
  have e2 : 17 * (A * (q.K₁ + 2)) * (A * q.Y) * (Nat.log 2 b + 1)
      = A ^ 2 * (17 * (q.K₁ + 2) * q.Y * (Nat.log 2 b + 1)) := by ring
  rw [e2] at h2
  rw [hWp, hWq]
  calc 2 * p.D + 17 * (p.K₁ + 2) * p.Y * (Nat.log 2 b + 1)
      ≤ A ^ 2 * (2 * q.D) + A ^ 2 * (17 * (q.K₁ + 2) * q.Y * (Nat.log 2 b + 1)) := add_le_add h1 h2
    _ = A ^ 2 * (2 * q.D + 17 * (q.K₁ + 2) * q.Y * (Nat.log 2 b + 1)) := by ring

/-! ## The range for `w ≥ b` under (R) -/

private theorem cube_le (j : ℕ) : (j + 2) ^ 3 ≤ 8 * 8 ^ j := by
  induction j with
  | zero => norm_num
  | succ n ih =>
    have h : (n + 1 + 2) ^ 3 ≤ 8 * (n + 2) ^ 3 :=
      (Nat.pow_le_pow_left (by omega : n + 1 + 2 ≤ 2 * (n + 2)) 3).trans (by ring_nf; omega)
    calc (n + 1 + 2) ^ 3 ≤ 8 * (n + 2) ^ 3 := h
      _ ≤ 8 * (8 * 8 ^ n) := Nat.mul_le_mul_left 8 ih
      _ = 8 * 8 ^ (n + 1) := by ring

private theorem sq_le (j : ℕ) : (j + 2) ^ 2 ≤ 4 * 4 ^ j := by
  induction j with
  | zero => norm_num
  | succ n ih =>
    have h : (n + 1 + 2) ^ 2 ≤ 4 * (n + 2) ^ 2 :=
      (Nat.pow_le_pow_left (by omega : n + 1 + 2 ≤ 2 * (n + 2)) 2).trans (by ring_nf; omega)
    calc (n + 1 + 2) ^ 2 ≤ 4 * (n + 2) ^ 2 := h
      _ ≤ 4 * (4 * 4 ^ n) := Nat.mul_le_mul_left 4 ih
      _ = 4 * 4 ^ (n + 1) := by ring

/-- `A = 1` and `w = b`, or `A = j + 2` and `b^(j+1) < w`, for `w ≥ b`, `A = max(1, ⌈log_b w⌉)` -/
theorem A_cases {b w A : ℕ} (hb : 2 ≤ b) (hbw : b ≤ w) (hA : A = max 1 (Nat.clog b w)) :
    (A = 1 ∧ b ≤ w) ∨ ∃ j, A = j + 2 ∧ b ^ (j + 1) < w := by
  by_cases h : Nat.clog b w ≤ 1
  · left; exact ⟨by rw [hA]; omega, hbw⟩
  · right
    refine ⟨Nat.clog b w - 2, by rw [hA]; omega, ?_⟩
    have := Nat.pow_pred_clog_lt_self b (by omega : 1 < w)
    rwa [Nat.pred_eq_sub_one, show Nat.clog b w - 1 = Nat.clog b w - 2 + 1 by omega] at this

/-- `(C + 1)² ≤ 2 + 0.2178·ln w` for `0 ≤ C ≤ 0.33√(ln w)` -/
theorem C_sq_le {C x : ℝ} (hx : 0 ≤ x) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt x) :
    (C + 1) ^ 2 ≤ 2 + 0.2178 * x := by
  have h := pow_le_pow_left₀ hC0 hC 2
  rw [mul_pow, Real.sq_sqrt hx] at h
  nlinarith [sq_nonneg (C - 1)]

/-- **(R) gives both range hypotheses of Theorem T for every `w ≥ b`.** -/
theorem range_large {b w A D W D₁ W₁ : ℕ} (hb : 8 ≤ b) (hbw : b ≤ w)
    (hA : A = max 1 (Nat.clog b w)) (hD : D ≤ A * D₁) (hW : W ≤ A ^ 2 * W₁)
    (hR1 : 4 * 10 ^ 6 * (D₁ : ℝ) ^ 2 * (2 + 0.44 * Real.log b) ≤ b) (hR2 : 4 * W₁ ≤ b)
    {C : ℝ} (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w)) :
    W ≤ w ∧ (C + 1) * D / Real.sqrt w ≤ 1 / 1000 := by
  have hwA : w ≤ b ^ A := by
    rw [hA]
    exact (Nat.le_pow_clog (by omega) w).trans (Nat.pow_le_pow_right (by omega) (le_max_right _ _))
  have hbR : (8 : ℝ) ≤ b := by exact_mod_cast hb
  have hwR : (b : ℝ) ≤ w := by exact_mod_cast hbw
  have hw0 : (0 : ℝ) < w := by linarith
  set L := Real.log b with hLdef
  have hL : 0 ≤ L := Real.log_nonneg (by linarith)
  have hlw : Real.log w ≤ A * L := by
    have h1 : (w : ℝ) ≤ (b : ℝ) ^ A := by exact_mod_cast hwA
    have := Real.log_le_log hw0 h1
    rwa [Real.log_pow] at this
  have hlw0 : 0 ≤ Real.log w := Real.log_nonneg (by linarith)
  have hC2 := C_sq_le hlw0 hC0 hC
  have hDR : (D : ℝ) ≤ A * D₁ := by exact_mod_cast hD
  have hD0 : (0 : ℝ) ≤ D := Nat.cast_nonneg _
  have hD1 : (0 : ℝ) ≤ D₁ := Nat.cast_nonneg _
  -- it suffices: `10⁶ (C+1)² D² ≤ w`
  suffices key : W ≤ w ∧ 10 ^ 6 * ((C + 1) * D) ^ 2 ≤ (w : ℝ) by
    refine ⟨key.1, ?_⟩
    have hX : 0 ≤ (C + 1) * D := by positivity
    have hs : 1000 * ((C + 1) * D) ≤ Real.sqrt w := by
      apply Real.le_sqrt_of_sq_le; nlinarith [key.2]
    have hsq : 0 < Real.sqrt w := Real.sqrt_pos.mpr hw0
    rw [div_le_iff₀ hsq]; linarith
  have hCD : ((C + 1) * D) ^ 2 ≤ (2 + 0.2178 * (A * L)) * ((A : ℝ) * D₁) ^ 2 := by
    rw [mul_pow]
    apply mul_le_mul (hC2.trans (by nlinarith)) (pow_le_pow_left₀ hD0 hDR 2) (by positivity)
      (by positivity)
  rcases A_cases (by omega) hbw hA with ⟨rfl, -⟩ | ⟨j, rfl, hjw⟩
  · refine ⟨?_, ?_⟩
    · have : W ≤ W₁ := by simpa using hW
      omega
    · simp only [Nat.cast_one, one_mul] at hCD
      nlinarith
  · have hjw' : b ^ (j + 1) + 1 ≤ w := hjw
    refine ⟨?_, ?_⟩
    · have h1 : (j + 2) ^ 2 * W₁ ≤ 4 ^ j * (4 * W₁) :=
        (Nat.mul_le_mul_right W₁ (sq_le j)).trans (le_of_eq (by ring))
      have h2 : 4 ^ j * (4 * W₁) ≤ b ^ j * b :=
        Nat.mul_le_mul (Nat.pow_le_pow_left (by omega) j) hR2
      have h3 : b ^ j * b = b ^ (j + 1) := by ring
      omega
    · push_cast at hCD
      set a : ℝ := (j : ℝ) + 2 with hadef
      have ha2 : (2 : ℝ) ≤ a := by have : (0 : ℝ) ≤ j := Nat.cast_nonneg _; linarith
      have hc : ((j + 2) ^ 3 : ℕ) ≤ 8 * 8 ^ j := cube_le j
      have hcR : a ^ 3 ≤ 8 * (b : ℝ) ^ j := by
        have h8 : (8 : ℝ) ^ j ≤ (b : ℝ) ^ j := pow_le_pow_left₀ (by norm_num) hbR j
        have : a ^ 3 ≤ 8 * (8 : ℝ) ^ j := by rw [hadef]; exact_mod_cast hc
        linarith
      have hwj : (b : ℝ) ^ (j + 1) + 1 ≤ w := by exact_mod_cast hjw'
      -- `(2 + 0.2178 a L)·a²·D₁² ≤ a³/8 · 4(2 + 0.44 L)D₁²`
      have hE : (2 + 0.2178 * (a * L)) * (a * D₁) ^ 2
          ≤ a ^ 3 / 8 * (4 * (D₁ : ℝ) ^ 2 * (2 + 0.44 * L)) := by
        have h1 : (2 + 0.2178 * (a * L)) * a ^ 2 ≤ a ^ 3 / 8 * (4 * (2 + 0.44 * L)) := by
          have i1 := mul_le_mul_of_nonneg_left ha2 (sq_nonneg a)
          have i2 : 0 ≤ a ^ 3 * L := mul_nonneg (by positivity) hL
          have e : a ^ 3 / 8 * (4 * (2 + 0.44 * L)) - (2 + 0.2178 * (a * L)) * a ^ 2
              = (a ^ 2 * a - a ^ 2 * 2) + 0.0022 * (a ^ 3 * L) := by ring
          linarith
        have := mul_le_mul_of_nonneg_right h1 (sq_nonneg (D₁ : ℝ))
        linarith
      have hR1' : 10 ^ 6 * (4 * (D₁ : ℝ) ^ 2 * (2 + 0.44 * L)) ≤ b := by linarith
      have hb3 : a ^ 3 / 8 * (b : ℝ) ≤ (b : ℝ) ^ (j + 1) := by
        calc a ^ 3 / 8 * (b : ℝ) ≤ (b : ℝ) ^ j * b :=
              mul_le_mul_of_nonneg_right (by linarith) (by positivity)
          _ = (b : ℝ) ^ (j + 1) := by ring
      have h4 := mul_le_mul_of_nonneg_left hR1' (by positivity : (0 : ℝ) ≤ a ^ 3 / 8)
      have h5 := mul_le_mul_of_nonneg_left (hCD.trans hE) (by norm_num : (0 : ℝ) ≤ 10 ^ 6)
      linarith

/-! ## The range for all large `w` -/

/-- `A ≤ 1 + 2 ln w` for `A = max(1, ⌈log_b w⌉)`, `b ≥ 2`, `w ≥ 1` -/
theorem A_le_log {b w A : ℕ} (hb : 2 ≤ b) (hw : 1 ≤ w) (hA : A = max 1 (Nat.clog b w)) :
    (A : ℝ) ≤ 1 + 2 * Real.log w := by
  have hw1 : (1 : ℝ) ≤ w := by exact_mod_cast hw
  have hlw : 0 ≤ Real.log w := Real.log_nonneg hw1
  by_cases h : Nat.clog b w ≤ 1
  · have : A = 1 := by rw [hA]; omega
    rw [this]; push_cast; linarith
  · have hA' : A = Nat.clog b w - 1 + 1 := by rw [hA]; omega
    have hw2 : 1 < w := by
      by_contra hc
      have := Nat.clog_of_right_le_one (by omega : w ≤ 1) b
      omega
    have hlt := Nat.pow_pred_clog_lt_self b hw2
    rw [Nat.pred_eq_sub_one] at hlt
    set n := Nat.clog b w - 1
    have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb
    have h1 : ((b : ℝ) ^ n) ≤ w := by exact_mod_cast hlt.le
    have h2 := Real.log_le_log (by positivity) h1
    rw [Real.log_pow] at h2
    have hl2 : (1 / 2 : ℝ) ≤ Real.log b := by
      have := Real.log_two_gt_d9
      have := Real.log_le_log (by norm_num) hbR
      linarith
    have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg _
    rw [hA']; push_cast
    nlinarith

/-- **For fixed `b`, `D₁`, `W₁`, `C` and every `e > 0`, every large `w` satisfies the range hypotheses
of Theorem T and the error bound `≤ e`** (for `D ≤ A·D₁`, `W ≤ A²·W₁`). -/
theorem range_tendsto (b : ℕ) (hb : 2 ≤ b) (D₁ W₁ : ℕ) (C : ℝ) (hC : 0 ≤ C) (e : ℝ) (he : 0 < e) :
    ∃ W₀ : ℕ, ∀ w : ℕ, W₀ ≤ w → ∀ A D W : ℕ, A = max 1 (Nat.clog b w) → D ≤ A * D₁ →
      W ≤ A ^ 2 * W₁ →
      64 ≤ w ∧ W ≤ w ∧ C ≤ 0.33 * Real.sqrt (Real.log w) ∧
        (C + 1) * D / Real.sqrt w ≤ 1 / 1000 ∧
        25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ≤ e := by
  set e' : ℝ := min e 1 with he'def
  have he' : 0 < e' := lt_min he one_pos
  have he'1 : e' ≤ 1 := min_le_right _ _
  have he'e : e' ≤ e := min_le_left _ _
  have hD1 : (0 : ℝ) ≤ D₁ := Nat.cast_nonneg _
  have hW1 : (0 : ℝ) ≤ W₁ := Nat.cast_nonneg _
  set K : ℝ := 61000 * (C + 1) * D₁ + 3721 * W₁ + 1 with hKdef
  have hK1 : 1 ≤ K := by have := mul_nonneg (by linarith : (0 : ℝ) ≤ 61000 * (C + 1)) hD1; linarith
  set Q : ℝ := K / e' with hQdef
  have hKQ : K ≤ Q := by rw [hQdef, le_div_iff₀ he']; nlinarith
  refine ⟨max 64 (max ⌈Q ^ 3⌉₊ ⌈Real.exp (C ^ 2 / 0.1089)⌉₊), ?_⟩
  intro w hw A D W hA hD hW
  have hw64 : 64 ≤ w := le_trans (le_max_left _ _) hw
  have hy64 : (64 : ℝ) ≤ (w : ℝ) := by exact_mod_cast hw64
  have hyQ : Q ^ 3 ≤ (w : ℝ) := by
    have h1 := Nat.le_ceil (Q ^ 3)
    have h2 : ((⌈Q ^ 3⌉₊ : ℕ) : ℝ) ≤ (w : ℝ) := by
      have : ⌈Q ^ 3⌉₊ ≤ w := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hw
      exact_mod_cast this
    linarith
  have hyE : Real.exp (C ^ 2 / 0.1089) ≤ (w : ℝ) := by
    have h1 := Nat.le_ceil (Real.exp (C ^ 2 / 0.1089))
    have h2 : ((⌈Real.exp (C ^ 2 / 0.1089)⌉₊ : ℕ) : ℝ) ≤ (w : ℝ) := by
      have : ⌈Real.exp (C ^ 2 / 0.1089)⌉₊ ≤ w :=
        le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hw
      exact_mod_cast this
    linarith
  have hA61' := A_le_log hb (by omega) hA
  have hDR : (D : ℝ) ≤ A * D₁ := by exact_mod_cast hD
  have hWR : (W : ℝ) ≤ (A : ℝ) ^ 2 * W₁ := by exact_mod_cast hW
  suffices hfin : (W : ℝ) ≤ (w : ℝ) ∧ C ≤ 0.33 * Real.sqrt (Real.log w) ∧
      (C + 1) * D / Real.sqrt w ≤ 1 / 1000 ∧
      25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ≤ e by
    exact ⟨hw64, by exact_mod_cast hfin.1, hfin.2⟩
  set y : ℝ := (w : ℝ) with hydef
  have hy0 : 0 < y := by linarith
  -- `v = y^(1/30)`
  set v : ℝ := y ^ ((1 : ℝ) / 30) with hvdef
  have hv0 : 0 < v := Real.rpow_pos_of_pos hy0 _
  have hv1 : 1 ≤ v := Real.one_le_rpow (by linarith) (by norm_num)
  have hv30 : v ^ 30 = y := by
    rw [hvdef, show (1 : ℝ) / 30 = ((30 : ℕ) : ℝ)⁻¹ by norm_num]
    exact Real.rpow_inv_natCast_pow hy0.le (by norm_num)
  have hlog : Real.log y ≤ 30 * v := by
    have := Real.log_le_rpow_div hy0.le (by norm_num : (0 : ℝ) < 1 / 30)
    rw [← hvdef] at this
    linarith [show v / (1 / 30) = 30 * v by ring]
  have hsq : Real.sqrt y = v ^ 15 := by
    rw [← hv30, show v ^ 30 = (v ^ 15) ^ 2 by ring]
    exact Real.sqrt_sq (by positivity)
  have hcube : y ^ (-(1 / 3 : ℝ)) = (v ^ 10)⁻¹ := by
    rw [Real.rpow_neg hy0.le, ← hv30, show v ^ 30 = (v ^ 10) ^ 3 by ring,
      show (1 / 3 : ℝ) = ((3 : ℕ) : ℝ)⁻¹ by norm_num]
    rw [Real.pow_rpow_inv_natCast (by positivity) (by norm_num)]
  set V : ℝ := v ^ 10 with hVdef
  have hV1 : 1 ≤ V := one_le_pow₀ hv1
  have hV0 : 0 < V := by linarith
  have hQV : Q ≤ V := by
    have hQ0 : 0 ≤ Q := by linarith
    apply le_of_pow_le_pow_left₀ (by norm_num : (3 : ℕ) ≠ 0) (by positivity)
    rw [hVdef, ← pow_mul]; rw [hv30]; exact hyQ
  have hKV : K ≤ V := hKQ.trans hQV
  -- `A ≤ 61 v`
  have hA61 : (A : ℝ) ≤ 61 * v := by linarith
  have hA0 : (0 : ℝ) ≤ A := Nat.cast_nonneg _
  have hD61 : (D : ℝ) ≤ 61 * v * D₁ := hDR.trans (mul_le_mul_of_nonneg_right hA61 hD1)
  have hv15 : v * V ≤ v ^ 15 := by
    rw [hVdef, ← pow_succ']; exact pow_le_pow_right₀ hv1 (by norm_num)
  -- the λ-quotient: `(C + 1)·D/√w ≤ 61(C + 1)D₁/V`
  have hlamq : (C + 1) * D / Real.sqrt y ≤ 61 * (C + 1) * D₁ / V := by
    rw [hsq, div_le_div_iff₀ (by positivity) hV0]
    have h1 : (C + 1) * D ≤ (C + 1) * (61 * v * D₁) :=
      mul_le_mul_of_nonneg_left hD61 (by linarith)
    have h2 : 0 ≤ 61 * (C + 1) * D₁ := by positivity
    have h3 := mul_le_mul_of_nonneg_left hv15 h2
    have h4 := mul_le_mul_of_nonneg_right h1 hV0.le
    linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  -- `W ≤ w`
  · have h1 : (A : ℝ) ^ 2 ≤ 3721 * v ^ 2 := by nlinarith
    have h2 : (W : ℝ) ≤ 3721 * v ^ 2 * W₁ := hWR.trans (mul_le_mul_of_nonneg_right h1 hW1)
    have h3 : 3721 * (W₁ : ℝ) ≤ V := by
      have := mul_nonneg (by linarith : (0 : ℝ) ≤ 61000 * (C + 1)) hD1; linarith
    have h4 : v ^ 2 * V ≤ y := by
      rw [← hv30, hVdef, ← pow_add]; exact pow_le_pow_right₀ hv1 (by norm_num)
    have h6 := mul_le_mul_of_nonneg_left h3 (by positivity : (0 : ℝ) ≤ v ^ 2)
    linarith
  -- `C ≤ 0.33√(ln w)`
  · have h2 : C ^ 2 / 0.1089 ≤ Real.log y := (Real.le_log_iff_exp_le hy0).mpr hyE
    have hL : 0 ≤ Real.log y := Real.log_nonneg (by linarith)
    have h3 : C ^ 2 ≤ 0.1089 * Real.log y := by
      rw [div_le_iff₀ (by norm_num)] at h2; linarith
    have ht := Real.sq_sqrt hL
    have ht0 := Real.sqrt_nonneg (Real.log y)
    nlinarith
  -- `(C + 1)D/√w ≤ 10⁻³`
  · refine hlamq.trans ?_
    rw [div_le_iff₀ hV0]
    have := mul_nonneg (by linarith : (0 : ℝ) ≤ 3721) hW1
    linarith
  -- the error
  · have e1 : 25 * (C + 1) * D / Real.sqrt y = 25 * ((C + 1) * D / Real.sqrt y) := by ring
    rw [e1, hcube]
    have h1 := mul_le_mul_of_nonneg_left hlamq (by norm_num : (0 : ℝ) ≤ 25)
    have h2 : 25 * (61 * (C + 1) * D₁ / V) + 0.45 * V⁻¹ = (1525 * (C + 1) * D₁ + 0.45) / V := by
      field_simp; ring
    have h3 : (1525 * (C + 1) * D₁ + 0.45) / V ≤ K / V := by
      apply div_le_div_of_nonneg_right _ hV0.le
      have := mul_nonneg (by linarith : (0 : ℝ) ≤ 59475 * (C + 1)) hD1
      linarith
    have h4 : K / V ≤ K / Q := div_le_div_of_nonneg_left (by linarith) (by linarith) hQV
    have h5 : K / Q = e' := by rw [hQdef]; field_simp
    linarith

/-! ## The Gaussian form of `U_w(s)` (the body of `theoremC_gaussian` with `4096 ≤ b` for `B₀(d) ≤ b`) -/

/-- `U_w(s) = e^{−(s−c_w)²/(2σ_w²)}/(σ_w√(2π))·(1 + r')`, `|r'| ≤ 0.21·w^{−0.3465999}`, in the window -/
theorem low_gaussian (b : ℕ) (hb : 4096 ≤ b) (w : ℕ) (hw : 64 ≤ w)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w) :
    ∃ r' : ℝ, |r'| ≤ 0.21 * (w : ℝ) ^ (-0.3465999 : ℝ) ∧
      U b w s = Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w))
        / (Real.sqrt (sig2 b w) * Real.sqrt (2 * Real.pi)) * (1 + r') := by
  have hb64 : 64 ≤ b := le_trans (by norm_num) hb
  have hbR : (4096 : ℝ) ≤ b := by exact_mod_cast hb
  have hwR : (64 : ℝ) ≤ w := by exact_mod_cast hw
  have hw0 : (0 : ℝ) < w := by linarith
  have hG := U_gaussian b w hb64 (by omega) s
  have hε := epsU_le hw
  set S := Real.sqrt (sig2 b w) * Real.sqrt (2 * Real.pi) with hSdef
  have hsig : 0 < sig2 b w := by
    have : (0 : ℝ) < (b : ℝ) ^ 2 - 1 := by nlinarith
    unfold sig2; exact div_pos (mul_pos hw0 this) (by norm_num)
  have hS : 0 < S := mul_pos (Real.sqrt_pos.mpr hsig) (Real.sqrt_pos.mpr (by positivity))
  set E := Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) with hEdef
  have hE : 0 < E := Real.exp_pos _
  set L := Real.log w with hLdef
  have hL : 0 ≤ L := Real.log_nonneg (by linarith)
  have hC2 : C ^ 2 ≤ 0.1089 * L := by
    have h := pow_le_pow_left₀ hC0 hC 2
    rw [mul_pow, Real.sq_sqrt hL] at h
    linarith
  have hy2 : ((s : ℝ) - cen b w) ^ 2 ≤ C ^ 2 * (b : ℝ) ^ 2 * w := by
    have h := pow_le_pow_left₀ (abs_nonneg _) hs 2
    rw [sq_abs, mul_pow, mul_pow, Real.sq_sqrt hw0.le] at h
    exact h
  have hexp : ((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w) ≤ 0.6534001 * L := by
    rw [div_le_iff₀ (by linarith)]
    unfold sig2
    have hbb : 0.1089 * (b : ℝ) ^ 2 ≤ 0.6534001 * ((b : ℝ) ^ 2 - 1) / 6 := by nlinarith
    have h1 := mul_le_mul_of_nonneg_left hbb (mul_nonneg hL hw0.le)
    have h2 := mul_le_mul_of_nonneg_right hC2 (by positivity : (0 : ℝ) ≤ (b : ℝ) ^ 2 * w)
    nlinarith
  have hEw : (w : ℝ) ^ (-0.6534001 : ℝ) ≤ E := by
    rw [Real.rpow_def_of_pos hw0, hEdef, Real.exp_le_exp, neg_div]
    linarith
  have hEw0 : 0 < (w : ℝ) ^ (-0.6534001 : ℝ) := Real.rpow_pos_of_pos hw0 _
  refine ⟨(S * U b w s - E) / E, ?_, ?_⟩
  · rw [abs_div, abs_of_pos hE]
    have h1 : |S * U b w s - E| ≤ 0.21 / w := hG.trans hε
    calc |S * U b w s - E| / E ≤ (0.21 / w) / E := div_le_div_of_nonneg_right h1 hE.le
      _ ≤ (0.21 / w) / (w : ℝ) ^ (-0.6534001 : ℝ) :=
          div_le_div_of_nonneg_left (by positivity) hEw0 hEw
      _ = 0.21 * (w : ℝ) ^ (-0.3465999 : ℝ) := by
          rw [div_eq_iff hEw0.ne', mul_assoc, ← Real.rpow_add hw0,
            show (-0.3465999 : ℝ) + -0.6534001 = -1 by norm_num, Real.rpow_neg_one, div_eq_mul_inv]
  · field_simp
    ring

/-- `4096 ≤ b` from `(K_k)` with `g ≥ 6` -/
theorem b_ge4096 {k g b : ℕ} (hk : 2 ≤ k) (hg : 6 ≤ g)
    (hK : (Real.log b + 4) ^ (k * g) ≤ (b : ℝ) ^ (k - 1)) : 4096 ≤ b := by
  have h1 := G_le hk hK
  have h2 : (4 : ℝ) ^ 6 ≤ (Real.log b + 4) ^ 6 := pow_le_pow_left₀ (by norm_num) (G_four_le b) 6
  have h3 : (Real.log b + 4) ^ 6 ≤ (Real.log b + 4) ^ g :=
    pow_le_pow_right₀ (G_one_le b) hg
  have h4 : (4096 : ℝ) ≤ b := by norm_num at h2; linarith
  exact_mod_cast h4

/-- `(K_k)` at `b₀` gives `(K_k)` at every `b ≥ b₀`, when `k·g ≤ (k − 1)(ln b₀ + 4)` -/
theorem hK_mono (k g b₀ b : ℕ) (hb₀ : 1 ≤ b₀) (hb : b₀ ≤ b)
    (hc : ((k * g : ℕ) : ℝ) ≤ ((k - 1 : ℕ) : ℝ) * (Real.log b₀ + 4))
    (h₀ : (Real.log b₀ + 4) ^ (k * g) ≤ (b₀ : ℝ) ^ (k - 1)) :
    (Real.log b + 4) ^ (k * g) ≤ (b : ℝ) ^ (k - 1) := by
  have hb₀R : (1 : ℝ) ≤ b₀ := by exact_mod_cast hb₀
  have hbR : (b₀ : ℝ) ≤ b := by exact_mod_cast hb
  set y := Real.log b₀ with hy
  set x := Real.log b with hx
  have hy0 : 0 ≤ y := Real.log_nonneg hb₀R
  have hxy : y ≤ x := Real.log_le_log (by linarith) hbR
  have hY : 0 < y + 4 := by linarith
  have hX : 0 < x + 4 := by linarith
  have hN : (0 : ℝ) ≤ ((k * g : ℕ) : ℝ) := Nat.cast_nonneg _
  -- logarithms of `h₀`
  have h0 : ((k * g : ℕ) : ℝ) * Real.log (y + 4) ≤ ((k - 1 : ℕ) : ℝ) * y := by
    have := Real.log_le_log (by positivity) h₀
    rwa [Real.log_pow, Real.log_pow] at this
  -- `ln(x + 4) − ln(y + 4) ≤ (x − y)/(y + 4)`
  have hl : Real.log (x + 4) - Real.log (y + 4) ≤ (x - y) / (y + 4) := by
    rw [← Real.log_div hX.ne' hY.ne']
    have := Real.log_le_sub_one_of_pos (div_pos hX hY)
    have e : (x + 4) / (y + 4) - 1 = (x - y) / (y + 4) := by field_simp; ring
    linarith
  have h1 : ((k * g : ℕ) : ℝ) * (Real.log (x + 4) - Real.log (y + 4)) ≤ ((k - 1 : ℕ) : ℝ) * (x - y) := by
    have h2 : ((k * g : ℕ) : ℝ) * ((x - y) / (y + 4)) ≤ ((k - 1 : ℕ) : ℝ) * (x - y) := by
      rw [mul_div_assoc', div_le_iff₀ hY]
      have := mul_le_mul_of_nonneg_right hc (by linarith : (0 : ℝ) ≤ x - y)
      nlinarith
    exact (mul_le_mul_of_nonneg_left hl hN).trans h2
  have h3 : ((k * g : ℕ) : ℝ) * Real.log (x + 4) ≤ ((k - 1 : ℕ) : ℝ) * x := by nlinarith
  have hb0 : (0 : ℝ) < b := by linarith
  rw [← Real.log_le_log_iff (by positivity) (by positivity), Real.log_pow, Real.log_pow]
  exact h3

/-! ## The generic headline (any stage, through its Theorem T `hT`) -/

/-- the common core of the headline statements at the lower thresholds (the route of
`DigitSumExact.headline_core`, with `range_tendsto`): for `0 < e ≤ 1` and all large `m`, in the window,
`count = m·R_P(s)·U_w(s)·(1 + δ)` with `|δ| ≤ 3e`, and `U_w(s) = G·(1 + r)` with `|r| ≤ e` -/
theorem low_headline_core (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : 4096 ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff) (C : ℝ) (hC : 0 ≤ C)
    (Df Wf : ℕ → ℕ) (D₁ W₁ : ℕ) (hDf : ∀ A, 1 ≤ A → Df A ≤ A * D₁)
    (hWf : ∀ A, 1 ≤ A → Wf A ≤ A ^ 2 * W₁)
    (hT : ∀ m : ℕ, (d * height P) ^ 2 ≤ m → ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ A : ℕ, A = max 1 (Nat.clog b w) → Wf A ≤ w →
      ∀ C : ℝ, 0 ≤ C → C ≤ 0.33 * Real.sqrt (Real.log w) →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
      (C + 1) * (Df A : ℝ) / Real.sqrt w ≤ 1 / 1000 →
      (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
          ((b : ℝ) - 1) * nu b P 0 m s = RP b P s * (1 + η)) ∧
      (RP b P s = 0 → ((Ico 0 (0 + m)).filter fun n : ℕ =>
          ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card = 0) ∧
      (RP b P s ≠ 0 → ∃ ϑ : ℝ,
          |ϑ| ≤ 25 * (C + 1) * (Df A : ℝ) / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
          ((((Ico 0 (0 + m)).filter fun n : ℕ =>
            ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            = m * ((b : ℝ) - 1) * nu b P 0 m s * U b w s * (1 + ϑ))) :
    ∀ e : ℝ, 0 < e → e ≤ 1 → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        (∃ δ : ℝ, |δ| ≤ 3 * e ∧
          ((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            = m * RP b P s * U b w s * (1 + δ)) ∧
        ∃ r : ℝ, |r| ≤ e ∧
          U b w s = Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w))
            / Real.sqrt (2 * Real.pi * sig2 b w) * (1 + r) := by
  intro e he he1
  have hb2 : 2 ≤ b := by omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  obtain ⟨W₀, hW₀⟩ := range_tendsto b hb2 D₁ W₁ C hC e he
  obtain ⟨hH1, hH⟩ := height_spec P
  rw [hdeg] at hH
  refine ⟨max (max ((d * height P) ^ 2) (b ^ W₀ + 2)) (⌈(b : ℝ) / e⌉₊ + 1),
    fun m hm w hw s hs => ?_⟩
  have hm1 : (d * height P) ^ 2 ≤ m := le_trans (le_max_left _ _) (le_trans (le_max_left _ _) hm)
  have hm2 : b ^ W₀ + 2 ≤ m := le_trans (le_max_right _ _) (le_trans (le_max_left _ _) hm)
  have hm3 : ⌈(b : ℝ) / e⌉₊ + 1 ≤ m := le_trans (le_max_right _ _) hm
  -- `w ≥ W₀` (as in `theoremC_tendsto`)
  have hPm : ((b ^ W₀ : ℕ) : ℤ) ≤ P.eval (m : ℤ) := by
    have hs := (poly_size hdeg hd hlead hH1 hH hm1).1
    have hmZ : (b ^ W₀ : ℤ) + 2 ≤ (m : ℤ) := by exact_mod_cast hm2
    have hb0 : (0 : ℤ) ≤ (b : ℤ) ^ W₀ := by positivity
    have h1 : (m : ℤ) ^ 2 ≤ (m : ℤ) ^ d := pow_le_pow_right₀ (by linarith) hd
    have h2 : (m : ℤ) ^ d ≤ P.leadingCoeff * (m : ℤ) ^ d :=
      le_mul_of_one_le_left (by positivity) hlead
    have h3 : 2 * (m : ℤ) ≤ (m : ℤ) ^ 2 := by nlinarith
    push_cast
    linarith
  have hwW : W₀ ≤ w := by
    have h0 : 0 ≤ P.eval (m : ℤ) := le_trans (by positivity) hPm
    have : b ^ W₀ ≤ (P.eval (m : ℤ)).toNat := (Int.le_toNat h0).mpr hPm
    rw [hw]; exact ((Nat.lt_digits_length_iff (by omega) _).mpr this).le
  have hA1 : 1 ≤ max 1 (Nat.clog b w) := le_max_left _ _
  obtain ⟨hw64, hWw, hCw, hlam, herr⟩ := hW₀ w hwW (max 1 (Nat.clog b w)) _ _ rfl
    (hDf _ hA1) (hWf _ hA1)
  -- `(b − 1)/m ≤ e`
  have hηe : ((b : ℝ) - 1) / m ≤ e := by
    have hmR : (⌈(b : ℝ) / e⌉₊ : ℝ) + 1 ≤ m := by exact_mod_cast hm3
    have hc := Nat.le_ceil ((b : ℝ) / e)
    have hmpos : (0 : ℝ) < m := by linarith [Nat.cast_nonneg (α := ℝ) ⌈(b : ℝ) / e⌉₊]
    rw [div_le_iff₀ hmpos]
    rw [div_le_iff₀ he] at hc
    nlinarith
  have hwR : (64 : ℝ) ≤ w := by exact_mod_cast hw64
  have hw0 : (0 : ℝ) < w := by linarith
  have h13 : 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ≤ e := by
    have : 0 ≤ 25 * (C + 1) * ((Df (max 1 (Nat.clog b w)) : ℕ) : ℝ) / Real.sqrt w := by positivity
    linarith
  obtain ⟨⟨η, hη1, hη2⟩, hz, hmain⟩ := hT m hm1 w hw _ rfl hWw C hC hCw s hs hlam
  have hIco : Ico 0 (0 + m) = range m := by rw [zero_add, Finset.range_eq_Ico]
  rw [hIco] at hz hmain
  refine ⟨?_, ?_⟩
  · by_cases hR : RP b P s = 0
    · refine ⟨0, by simp; linarith, ?_⟩
      rw [hz hR, hR]
      simp
    · obtain ⟨ϑ, hϑ1, hϑ2⟩ := hmain hR
      have hηe' : |η| ≤ e := hη1.trans hηe
      have hϑe : |ϑ| ≤ e := hϑ1.trans herr
      refine ⟨(1 + η) * (1 + ϑ) - 1, ?_, ?_⟩
      · have h := abs_prod_sub_one hηe' hϑe
        have : e * e ≤ e := by nlinarith
        linarith
      · rw [hϑ2]
        linear_combination ((m : ℝ) * U b w s * (1 + ϑ)) * hη2
  · obtain ⟨r, hr1, hr2⟩ := low_gaussian b hb w hw64 C hC hCw s hs
    refine ⟨r, ?_, ?_⟩
    · have h1 : (w : ℝ) ^ (-0.3465999 : ℝ) ≤ (w : ℝ) ^ (-(1 / 3 : ℝ)) :=
        Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
      have h2 : 0 ≤ (w : ℝ) ^ (-(1 / 3 : ℝ)) := by positivity
      linarith
    · rw [hr2, Real.sqrt_mul (by positivity : (0 : ℝ) ≤ 2 * Real.pi),
        mul_comm (Real.sqrt (2 * Real.pi))]

/-- the local limit theorem from a stage's Theorem T (generic form of (ii)) -/
theorem low_local_limit_gen (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : 4096 ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff) (C : ℝ) (hC : 0 ≤ C)
    (Df Wf : ℕ → ℕ) (D₁ W₁ : ℕ) (hDf : ∀ A, 1 ≤ A → Df A ≤ A * D₁)
    (hWf : ∀ A, 1 ≤ A → Wf A ≤ A ^ 2 * W₁)
    (hT : ∀ m : ℕ, (d * height P) ^ 2 ≤ m → ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ A : ℕ, A = max 1 (Nat.clog b w) → Wf A ≤ w →
      ∀ C : ℝ, 0 ≤ C → C ≤ 0.33 * Real.sqrt (Real.log w) →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
      (C + 1) * (Df A : ℝ) / Real.sqrt w ≤ 1 / 1000 →
      (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
          ((b : ℝ) - 1) * nu b P 0 m s = RP b P s * (1 + η)) ∧
      (RP b P s = 0 → ((Ico 0 (0 + m)).filter fun n : ℕ =>
          ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card = 0) ∧
      (RP b P s ≠ 0 → ∃ ϑ : ℝ,
          |ϑ| ≤ 25 * (C + 1) * (Df A : ℝ) / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
          ((((Ico 0 (0 + m)).filter fun n : ℕ =>
            ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            = m * ((b : ℝ) - 1) * nu b P 0 m s * U b w s * (1 + ϑ))) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s * U b w s| ≤ ε * (m * RP b P s * U b w s) := by
  intro ε hε
  set e : ℝ := min 1 (ε / 7) with hedef
  have he : 0 < e := lt_min one_pos (by positivity)
  have he1 : e ≤ 1 := min_le_left _ _
  have he7 : e ≤ ε / 7 := min_le_right _ _
  obtain ⟨m₀, hm₀⟩ := low_headline_core d hd b hb P hdeg hlead C hC Df Wf D₁ W₁ hDf hWf hT e he he1
  refine ⟨m₀, fun m hm w hw s hs => ?_⟩
  obtain ⟨⟨δ, hδ, heq⟩, -⟩ := hm₀ m hm w hw s hs
  rw [heq]
  have hX : 0 ≤ (m : ℝ) * (RP b P s : ℝ) * U b w s := by
    have := U_nonneg b w s; positivity
  have h := abs_mul_one_add_sub hX hδ
  have h3 : 3 * e ≤ ε := by linarith
  exact h.trans (mul_le_mul_of_nonneg_right h3 hX)

/-- the Gaussian local limit theorem from a stage's Theorem T (generic form of (iii)) -/
theorem low_local_limit_gaussian_gen (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : 4096 ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff) (C : ℝ) (hC : 0 ≤ C)
    (Df Wf : ℕ → ℕ) (D₁ W₁ : ℕ) (hDf : ∀ A, 1 ≤ A → Df A ≤ A * D₁)
    (hWf : ∀ A, 1 ≤ A → Wf A ≤ A ^ 2 * W₁)
    (hT : ∀ m : ℕ, (d * height P) ^ 2 ≤ m → ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ A : ℕ, A = max 1 (Nat.clog b w) → Wf A ≤ w →
      ∀ C : ℝ, 0 ≤ C → C ≤ 0.33 * Real.sqrt (Real.log w) →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
      (C + 1) * (Df A : ℝ) / Real.sqrt w ≤ 1 / 1000 →
      (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
          ((b : ℝ) - 1) * nu b P 0 m s = RP b P s * (1 + η)) ∧
      (RP b P s = 0 → ((Ico 0 (0 + m)).filter fun n : ℕ =>
          ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card = 0) ∧
      (RP b P s ≠ 0 → ∃ ϑ : ℝ,
          |ϑ| ≤ 25 * (C + 1) * (Df A : ℝ) / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
          ((((Ico 0 (0 + m)).filter fun n : ℕ =>
            ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            = m * ((b : ℝ) - 1) * nu b P 0 m s * U b w s * (1 + ϑ))) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))|
          ≤ ε * (m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))) := by
  intro ε hε
  set e : ℝ := min 1 (ε / 7) with hedef
  have he : 0 < e := lt_min one_pos (by positivity)
  have he1 : e ≤ 1 := min_le_left _ _
  have he7 : e ≤ ε / 7 := min_le_right _ _
  obtain ⟨m₀, hm₀⟩ := low_headline_core d hd b hb P hdeg hlead C hC Df Wf D₁ W₁ hDf hWf hT e he he1
  refine ⟨m₀, fun m hm w hw s hs => ?_⟩
  obtain ⟨⟨δ, hδ, heq⟩, r, hr, hU⟩ := hm₀ m hm w hw s hs
  set G := Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w)
    with hGdef
  have hG : 0 ≤ G := by positivity
  have hX : 0 ≤ (m : ℝ) * (RP b P s : ℝ) * G := by positivity
  rw [heq, hU, show (m : ℝ) * (RP b P s : ℝ) * (G * (1 + r)) * (1 + δ)
      = (m : ℝ) * (RP b P s : ℝ) * G * (1 + ((1 + δ) * (1 + r) - 1)) by ring]
  have hp := abs_prod_sub_one hδ hr
  have hee : 3 * e * e ≤ 3 * e := by nlinarith
  have h7 : |(1 + δ) * (1 + r) - 1| ≤ ε := by linarith
  exact (abs_mul_one_add_sub hX h7)

/-! ## Stage 3 (dyadic arcs; `g″_d = e′_d + f′_d` = 6, 24, 92) -/

/-- **(ii), stage 3**: the local limit theorem for every base with
`(ln b + 4)^(k·g″_d) ≤ b^(k−1)` and `5·2^(2a′_d+c′_d+4) ≤ b` (the hypotheses of `low_C_dy`) -/
theorem digit_sum_local_limit_dy (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gD d) ≤ (b : ℝ) ^ (k - 1))
    (hb3 : 5 * 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s * U b w s| ≤ ε * (m * RP b P s * U b w s) := by
  have hb := b_ge4096 hk (gD_ge d hd) hK
  have ha' := le_pow_toNat (by omega : 2 ≤ b) P.leadingCoeff
  exact low_local_limit_gen d hd b hb P hdeg hlead C hC
    (fun A => (lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b P.leadingCoeff.toNat 1 A).D)
    (fun A => (lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b P.leadingCoeff.toNat 1 A).W) _ _
    (fun A hA => lowParamsD_D_le _ _ _ _ _ A (by omega) hA)
    (fun A hA => lowParamsD_W_le _ _ _ _ _ A (by omega) hA)
    (fun m hm w hw A hA hW C hC0 hC s hs hlam =>
      low_C_dy d hd k hk b hK hb3 P hdeg hlead hpos _ ha' m hm 0 (Nat.zero_le 1) w hw A hA _ rfl hW
        C hC0 hC s hs hlam)

/-- **(iii), stage 3**: the same with the Gaussian main term -/
theorem digit_sum_local_limit_gaussian_dy (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gD d) ≤ (b : ℝ) ^ (k - 1))
    (hb3 : 5 * 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))|
          ≤ ε * (m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))) := by
  have hb := b_ge4096 hk (gD_ge d hd) hK
  have ha' := le_pow_toNat (by omega : 2 ≤ b) P.leadingCoeff
  exact low_local_limit_gaussian_gen d hd b hb P hdeg hlead C hC
    (fun A => (lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b P.leadingCoeff.toNat 1 A).D)
    (fun A => (lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b P.leadingCoeff.toNat 1 A).W) _ _
    (fun A hA => lowParamsD_D_le _ _ _ _ _ A (by omega) hA)
    (fun A hA => lowParamsD_W_le _ _ _ _ _ A (by omega) hA)
    (fun m hm w hw A hA hW C hC0 hC s hs hlam =>
      low_C_dy d hd k hk b hK hb3 P hdeg hlead hpos _ ha' m hm 0 (Nat.zero_le 1) w hw A hA _ rfl hW
        C hC0 hC s hs hlam)

/-- **(i), stage 3**: Theorem T (`low_C_dy`) for every `w ≥ b`, under (R) -/
theorem low_C_dy_large (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gD d) ≤ (b : ℝ) ^ (k - 1))
    (hb3 : 5 * 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (hR1 : 4 * 10 ^ 6 * ((lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 1).D : ℝ) ^ 2
      * (2 + 0.44 * Real.log b) ≤ b)
    (hR2 : 4 * (lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 1).W ≤ b)
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length) (hbw : b ≤ w)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D : ℕ) (hD : D = (lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A).D)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := by
  have hb := b_ge4096 hk (gD_ge d hd) hK
  have hA1 : 1 ≤ A := by rw [hAdef]; exact le_max_left _ _
  have hDle : D ≤ A * (lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 1).D := by
    rw [hD]; exact lowParamsD_D_le _ _ _ _ _ A (by omega) hA1
  obtain ⟨hW, hlam⟩ := range_large (by omega) hbw hAdef hDle
    (lowParamsD_W_le _ _ _ _ _ A (by omega) hA1) hR1 hR2 hC0 hC
  exact low_C_dy d hd k hk b hK hb3 P hdeg hlead hpos a' ha' m hm m₁ hm₁ w hw A hAdef D hD hW
    C hC0 hC s hs hlam

/-- `6 ≤ g′_d` -/
theorem gL_ge (d : ℕ) (hd : 2 ≤ d) : 6 ≤ gL d := by
  have := gD_ge d hd; unfold gD at this; unfold gL; omega

/-- `6 ≤ g_d` (the written exponents) -/
theorem gE_ge (d : ℕ) (hd : 2 ≤ d) : 6 ≤ gE d := by
  have := (expo_props d hd).1; unfold gE; omega

/-! ## Stage 2 (Theorem A′; `g′_d = 2e′_d + f′_d` = 8, 34, 134) -/

/-- **(ii), stage 2**: the local limit theorem for every base with
`(ln b + 4)^(k·g) ≤ b^(k−1)` and the separate 2-power condition (the hypotheses of `low_C`) -/
theorem digit_sum_local_limit_low (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gL d) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s * U b w s| ≤ ε * (m * RP b P s * U b w s) := by
  have hb := b_ge4096 hk (gL_ge d hd) hK
  have ha' := le_pow_toNat (by omega : 2 ≤ b) P.leadingCoeff
  exact low_local_limit_gen d hd b hb P hdeg hlead C hC
    (fun A => (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b P.leadingCoeff.toNat 1 A).D)
    (fun A => (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b P.leadingCoeff.toNat 1 A).W) _ _
    (fun A hA => lowParams_D_le _ _ _ _ _ A (by omega) hA)
    (fun A hA => lowParams_W_le _ _ _ _ _ A (by omega) hA)
    (fun m hm w hw A hA hW C hC0 hC s hs hlam =>
      low_C d hd k hk b hK hb2 P hdeg hlead hpos _ ha' m hm 0 (Nat.zero_le 1) w hw A hA _ rfl hW
        C hC0 hC s hs hlam)

/-- **(iii), stage 2**: the same with the Gaussian main term -/
theorem digit_sum_local_limit_gaussian_low (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gL d) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))|
          ≤ ε * (m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))) := by
  have hb := b_ge4096 hk (gL_ge d hd) hK
  have ha' := le_pow_toNat (by omega : 2 ≤ b) P.leadingCoeff
  exact low_local_limit_gaussian_gen d hd b hb P hdeg hlead C hC
    (fun A => (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b P.leadingCoeff.toNat 1 A).D)
    (fun A => (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b P.leadingCoeff.toNat 1 A).W) _ _
    (fun A hA => lowParams_D_le _ _ _ _ _ A (by omega) hA)
    (fun A hA => lowParams_W_le _ _ _ _ _ A (by omega) hA)
    (fun m hm w hw A hA hW C hC0 hC s hs hlam =>
      low_C d hd k hk b hK hb2 P hdeg hlead hpos _ ha' m hm 0 (Nat.zero_le 1) w hw A hA _ rfl hW
        C hC0 hC s hs hlam)

/-- **(i), stage 2**: Theorem T (`low_C`) for every `w ≥ b`, under (R) -/
theorem low_C_large (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gL d) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (hR1 : 4 * 10 ^ 6 * ((lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 1).D : ℝ) ^ 2
      * (2 + 0.44 * Real.log b) ≤ b)
    (hR2 : 4 * (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 1).W ≤ b)
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length) (hbw : b ≤ w)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D : ℕ) (hD : D = (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A).D)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := by
  have hb := b_ge4096 hk (gL_ge d hd) hK
  have hA1 : 1 ≤ A := by rw [hAdef]; exact le_max_left _ _
  have hDle : D ≤ A * (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 1).D := by
    rw [hD]; exact lowParams_D_le _ _ _ _ _ A (by omega) hA1
  obtain ⟨hW, hlam⟩ := range_large (by omega) hbw hAdef hDle
    (lowParams_W_le _ _ _ _ _ A (by omega) hA1) hR1 hR2 hC0 hC
  exact low_C d hd k hk b hK hb2 P hdeg hlead hpos a' ha' m hm m₁ hm₁ w hw A hAdef D hD hW
    C hC0 hC s hs hlam

/-! ## Stage 1 (the written exponents; `g_d = 2e_d + f_d` = 10, 46, 218) -/

/-- **(ii), stage 1**: the local limit theorem for every base with
`(ln b + 4)^(k·g) ≤ b^(k−1)` and the separate 2-power condition (the hypotheses of `low_C_written`) -/
theorem digit_sum_local_limit_written (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gE d) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s * U b w s| ≤ ε * (m * RP b P s * U b w s) := by
  have hb := b_ge4096 hk (gE_ge d hd) hK
  have ha' := le_pow_toNat (by omega : 2 ≤ b) P.leadingCoeff
  exact low_local_limit_gen d hd b hb P hdeg hlead C hC
    (fun A => (lowParams (expE d) (expF d) k b P.leadingCoeff.toNat 1 A).D)
    (fun A => (lowParams (expE d) (expF d) k b P.leadingCoeff.toNat 1 A).W) _ _
    (fun A hA => lowParams_D_le _ _ _ _ _ A (by omega) hA)
    (fun A hA => lowParams_W_le _ _ _ _ _ A (by omega) hA)
    (fun m hm w hw A hA hW C hC0 hC s hs hlam =>
      low_C_written d hd k hk b hK hb2 P hdeg hlead hpos _ ha' m hm 0 (Nat.zero_le 1) w hw A hA _ rfl hW
        C hC0 hC s hs hlam)

/-- **(iii), stage 1**: the same with the Gaussian main term -/
theorem digit_sum_local_limit_gaussian_written (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gE d) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))|
          ≤ ε * (m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))) := by
  have hb := b_ge4096 hk (gE_ge d hd) hK
  have ha' := le_pow_toNat (by omega : 2 ≤ b) P.leadingCoeff
  exact low_local_limit_gaussian_gen d hd b hb P hdeg hlead C hC
    (fun A => (lowParams (expE d) (expF d) k b P.leadingCoeff.toNat 1 A).D)
    (fun A => (lowParams (expE d) (expF d) k b P.leadingCoeff.toNat 1 A).W) _ _
    (fun A hA => lowParams_D_le _ _ _ _ _ A (by omega) hA)
    (fun A hA => lowParams_W_le _ _ _ _ _ A (by omega) hA)
    (fun m hm w hw A hA hW C hC0 hC s hs hlam =>
      low_C_written d hd k hk b hK hb2 P hdeg hlead hpos _ ha' m hm 0 (Nat.zero_le 1) w hw A hA _ rfl hW
        C hC0 hC s hs hlam)

/-- **(i), stage 1**: Theorem T (`low_C_written`) for every `w ≥ b`, under (R) -/
theorem low_C_written_large (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gE d) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (hR1 : 4 * 10 ^ 6 * ((lowParams (expE d) (expF d) k b a' 1 1).D : ℝ) ^ 2
      * (2 + 0.44 * Real.log b) ≤ b)
    (hR2 : 4 * (lowParams (expE d) (expF d) k b a' 1 1).W ≤ b)
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length) (hbw : b ≤ w)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D : ℕ) (hD : D = (lowParams (expE d) (expF d) k b a' 1 A).D)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := by
  have hb := b_ge4096 hk (gE_ge d hd) hK
  have hA1 : 1 ≤ A := by rw [hAdef]; exact le_max_left _ _
  have hDle : D ≤ A * (lowParams (expE d) (expF d) k b a' 1 1).D := by
    rw [hD]; exact lowParams_D_le _ _ _ _ _ A (by omega) hA1
  obtain ⟨hW, hlam⟩ := range_large (by omega) hbw hAdef hDle
    (lowParams_W_le _ _ _ _ _ A (by omega) hA1) hR1 hR2 hC0 hC
  exact low_C_written d hd k hk b hK hb2 P hdeg hlead hpos a' ha' m hm m₁ hm₁ w hw A hAdef D hD hW
    C hC0 hC s hs hlam

/-! ## Stage 3 at `k = 4`: explicit powers of two (least such: 2^40, 2^237, 2^1190) -/

set_option exponentiation.threshold 4000 in
/-- the hypotheses of stage 3 at `k = 4` for `b ≥ 2^40, 2^237, 2^1190` (`d = 2, 3, 4`) -/
theorem dy_k4 (d b : ℕ)
    (hdb : (d = 2 ∧ 2 ^ 40 ≤ b) ∨ (d = 3 ∧ 2 ^ 237 ≤ b) ∨ (d = 4 ∧ 2 ^ 1190 ≤ b)) :
    2 ≤ d ∧ (Real.log b + 4) ^ (4 * gD d) ≤ (b : ℝ) ^ (4 - 1) ∧
      5 * 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b := by
  obtain ⟨t2, t3, t4⟩ := WeylLow.lowExpo_table
  have l2 := Real.log_two_lt_d9
  have g2 := Real.log_two_gt_d9
  rcases hdb with ⟨rfl, hb⟩ | ⟨rfl, hb⟩ | ⟨rfl, hb⟩
  · have hg : gD 2 = 6 := by unfold gD WeylLow.lowE WeylLow.lowF; rw [t2]; rfl
    have ha : WeylLow.lowA 2 = 3 := by unfold WeylLow.lowA; rw [t2]
    have hc : WeylLow.lowC 2 = 13 := by unfold WeylLow.lowC; rw [t2]
    rw [hg, ha, hc]
    refine ⟨le_refl _, ?_, le_trans (by norm_num) hb⟩
    have hL : Real.log ((2 ^ 40 : ℕ) : ℝ) = 40 * Real.log 2 := by
      rw [Nat.cast_pow, Real.log_pow]; norm_num
    apply hK_mono 4 6 (2 ^ 40) b (Nat.one_le_two_pow) hb
    · rw [hL]; push_cast; nlinarith
    · rw [hL]
      have hx : 40 * Real.log 2 + 4 ≤ 32 := by linarith
      calc (40 * Real.log 2 + 4) ^ (4 * 6) ≤ (32 : ℝ) ^ (4 * 6) :=
            pow_le_pow_left₀ (by linarith) hx _
        _ = ((2 ^ 40 : ℕ) : ℝ) ^ (4 - 1) := by norm_num
  · have hg : gD 3 = 24 := by unfold gD WeylLow.lowE WeylLow.lowF; rw [t3]; rfl
    have ha : WeylLow.lowA 3 = 25 := by unfold WeylLow.lowA; rw [t3]
    have hc : WeylLow.lowC 3 = 39 := by unfold WeylLow.lowC; rw [t3]
    rw [hg, ha, hc]
    refine ⟨by norm_num, ?_, le_trans (by norm_num) hb⟩
    have hL : Real.log ((2 ^ 237 : ℕ) : ℝ) = 237 * Real.log 2 := by
      rw [Nat.cast_pow, Real.log_pow]; norm_num
    apply hK_mono 4 24 (2 ^ 237) b (Nat.one_le_two_pow) hb
    · rw [hL]; push_cast; nlinarith
    · rw [hL]
      have hx : 237 * Real.log 2 + 4 ≤ 169 := by linarith
      have hN : (169 : ℕ) ^ (4 * 24) ≤ (2 ^ 237) ^ (4 - 1) := by norm_num
      calc (237 * Real.log 2 + 4) ^ (4 * 24) ≤ (169 : ℝ) ^ (4 * 24) :=
            pow_le_pow_left₀ (by linarith) hx _
        _ = (((169 : ℕ) ^ (4 * 24) : ℕ) : ℝ) := by push_cast; ring
        _ ≤ (((2 ^ 237) ^ (4 - 1) : ℕ) : ℝ) := by exact_mod_cast hN
        _ = ((2 ^ 237 : ℕ) : ℝ) ^ (4 - 1) := by push_cast; ring
  · have hg : gD 4 = 92 := by unfold gD WeylLow.lowE WeylLow.lowF; rw [t4]; rfl
    have ha : WeylLow.lowA 4 = 117 := by unfold WeylLow.lowA; rw [t4]
    have hc : WeylLow.lowC 4 = 141 := by unfold WeylLow.lowC; rw [t4]
    rw [hg, ha, hc]
    refine ⟨by norm_num, ?_, le_trans ?_ hb⟩
    swap
    · calc 5 * 2 ^ 379 ≤ 2 ^ 3 * 2 ^ 379 := Nat.mul_le_mul_right _ (by norm_num)
        _ = 2 ^ 382 := by rw [← pow_add]
        _ ≤ 2 ^ 1190 := Nat.pow_le_pow_right (by norm_num) (by norm_num)
    have hL : Real.log ((2 ^ 1190 : ℕ) : ℝ) = 1190 * Real.log 2 := by
      rw [Nat.cast_pow, Real.log_pow]; norm_num
    apply hK_mono 4 92 (2 ^ 1190) b (Nat.one_le_two_pow) hb
    · rw [hL]; push_cast; nlinarith
    · rw [hL]
      have hx : 1190 * Real.log 2 + 4 ≤ 829 := by linarith
      have hN : (829 : ℕ) ^ (4 * 92) ≤ (2 ^ 1190) ^ (4 - 1) := by norm_num
      calc (1190 * Real.log 2 + 4) ^ (4 * 92) ≤ (829 : ℝ) ^ (4 * 92) :=
            pow_le_pow_left₀ (by linarith) hx _
        _ = (((829 : ℕ) ^ (4 * 92) : ℕ) : ℝ) := by push_cast; ring
        _ ≤ (((2 ^ 1190) ^ (4 - 1) : ℕ) : ℝ) := by exact_mod_cast hN
        _ = ((2 ^ 1190 : ℕ) : ℝ) ^ (4 - 1) := by push_cast; ring

/-- **The local limit theorem for squares, cubes and quartics in every base `b ≥ 2^40, 2^237, 2^1190`**
(stage 3 at `k = 4`) -/
theorem digit_sum_local_limit_pow2 (d b : ℕ)
    (hdb : (d = 2 ∧ 2 ^ 40 ≤ b) ∨ (d = 3 ∧ 2 ^ 237 ≤ b) ∨ (d = 4 ∧ 2 ^ 1190 ≤ b))
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s * U b w s| ≤ ε * (m * RP b P s * U b w s) := by
  obtain ⟨hd, hK, hb3⟩ := dy_k4 d b hdb
  exact digit_sum_local_limit_dy d hd 4 (by norm_num) b hK hb3 P hdeg hlead hpos C hC

/-- **The same with the Gaussian main term** -/
theorem digit_sum_local_limit_gaussian_pow2 (d b : ℕ)
    (hdb : (d = 2 ∧ 2 ^ 40 ≤ b) ∨ (d = 3 ∧ 2 ^ 237 ≤ b) ∨ (d = 4 ∧ 2 ^ 1190 ≤ b))
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))|
          ≤ ε * (m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))) := by
  obtain ⟨hd, hK, hb3⟩ := dy_k4 d b hdb
  exact digit_sum_local_limit_gaussian_dy d hd 4 (by norm_num) b hK hb3 P hdeg hlead hpos C hC

end DigitSum
