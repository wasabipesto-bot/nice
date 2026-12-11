import DigitSumExact.Params

/-!
# The range conditions of Theorem C (BLUEPRINT §3.16 `Range`, §6.2 N33; PROOF §10.1, §10.2)

`range_alpha` takes `a' ≤ log₂ w` (which is what §10.2 uses: `a' ≤ 1.4427·ln w`) instead of
`a' ≤ log₂ b`; it follows from `a' ≤ log₂ b` and `b ≤ w` in Theorem C, and from `2^{a'} ≤ w` in the
Remark (`theoremC_large`). `last_term_le` is the last step of §10.1 (both cases); it is not named in
the blueprint.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- the ceiling in `m₀`, from above -/
theorem m₀_le_real {d b a' κ₀ : ℕ} {A : ℝ} (hd : 2 ≤ d) (hA : 0 ≤ A) :
    ((params d b a' κ₀ A).m₀ : ℝ) ≤ 1.8 * A + (2 * a' + κ₀ : ℝ) / (2 * gE d) + 5 := by
  have hg := gE_ge_ten hd
  have h0 : (0 : ℝ) ≤ 1.8 * A + (2 * a' + κ₀ : ℝ) / (2 * gE d) := by positivity
  have hc := Nat.ceil_lt_add_one h0
  rw [params_m₀]; push_cast; linarith

/-- the two ceilings in `D`, from above: `D ≤ λ_bK₁ + K₂ + a' + 2.2A + m₀/3 + 6` -/
theorem D_le_real {d b a' κ₀ : ℕ} {A : ℝ} (hb : 2 ≤ b) (hA : 0 ≤ A) :
    ((params d b a' κ₀ A).D : ℝ) ≤ lam b * (params d b a' κ₀ A).K₁ + (params d b a' κ₀ A).K₂
      + a' + 2.2 * A + ((params d b a' κ₀ A).m₀ : ℝ) / 3 + 6 := by
  have hl := one_le_lam hb
  have h1 := Nat.ceil_lt_add_one
    (mul_nonneg (by linarith : (0 : ℝ) ≤ lam b) (Nat.cast_nonneg (params d b a' κ₀ A).K₁))
  have h2 := Nat.ceil_lt_add_one
    (show (0 : ℝ) ≤ 2.2 * A + ((params d b a' κ₀ A).m₀ : ℝ) / 3 by positivity)
  rw [params_D]; push_cast; linarith

/-- §10.2, the arithmetic, on abstract reals (`x = ln w`, `E, F, G = e, f, g`, `lm = λ_b`,
`L = log₂ b`, `s = √x`) -/
theorem range_num {x A a E F G lm L M0 K1 K2 D Y cr cl W C s : ℝ}
    (hx : 151 < x) (hA1 : 1 ≤ A) (hAx : A ≤ x / 151) (ha0 : 0 ≤ a) (ha : a ≤ 1.4427 * x)
    (hL0 : 0 ≤ L) (hL : L ≤ 1.4427 * x) (hlm : lm ≤ L) (hE0 : 0 ≤ E) (hE9 : E ≤ x / 9)
    (hF3 : F ≤ x / 3) (hG : 10 ≤ G) (hm : M0 ≤ 1.8 * A + (2 * a + 1) / (2 * G) + 5) (hM00 : 0 ≤ M0)
    (hK1 : K1 = E * M0 + a + 1) (hK2 : K2 = F * M0 + 2)
    (hD : D ≤ lm * K1 + K2 + a + 2.2 * A + M0 / 3 + 6) (hD0 : 0 ≤ D)
    (hY : Y = M0 / 3 + 1.2 * A + 2 + (2 * a + 1 + 2) / (3 * G)) (hcr : cr = 17 * Y)
    (hcl : cl < cr * L + 1) (hcl0 : 0 ≤ cl) (hW : W = 2 * D + (K1 + 2) * cl)
    (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * s) (hs0 : 0 ≤ s) (hss : s ^ 2 = x) :
    W ≤ 0.2 * x ^ 4 ∧ 1000 * ((C + 1) * D) ≤ 60 * x ^ 4 := by
  have hx0 : 0 < x := by linarith
  have hxx : 151 * x ≤ x ^ 2 := by nlinarith
  have hxxx : 151 * x ^ 2 ≤ x ^ 3 := by nlinarith
  have hx4 : 151 * x ^ 3 ≤ x ^ 4 := by nlinarith
  have hmG : (2 * a + 1) / (2 * G) ≤ (2 * a + 1) / 20 :=
    div_le_div_of_nonneg_left (by positivity) (by norm_num) (by linarith)
  have hM0 : M0 ≤ 0.2 * x := by linarith
  have hEM := mul_le_mul hE9 hM0 hM00 (by linarith)
  have hFM := mul_le_mul hF3 hM0 hM00 (by linarith)
  have hK1' : K1 ≤ 0.035 * x ^ 2 := by rw [hK1]; linarith
  have hK2' : K2 ≤ 0.07 * x ^ 2 := by rw [hK2]; linarith
  have hK10 : 0 ≤ K1 := by rw [hK1]; positivity
  have hlK := mul_le_mul (hlm.trans hL) hK1' hK10 (by linarith)
  have hD' : D ≤ 0.06 * x ^ 3 := by linarith
  refine ⟨?_, ?_⟩
  · have hτ : (2 * a + 1 + 2) / (3 * G) ≤ (2 * a + 1 + 2) / 30 :=
      div_le_div_of_nonneg_left (by positivity) (by norm_num) (by linarith)
    have hYx : Y ≤ 0.2 * x := by linarith
    have hcρ : cr ≤ 3.4 * x := by linarith
    have hcL := mul_le_mul hcρ hL hL0 (by linarith)
    have hCl : cl ≤ 5 * x ^ 2 := by linarith
    have hKC := mul_le_mul (show K1 + 2 ≤ 0.036 * x ^ 2 by linarith) hCl hcl0 (by positivity)
    rw [hW]; linarith
  · have hC1 : C + 1 ≤ x := by nlinarith
    have hCD := mul_le_mul hC1 hD' hD0 hx0.le
    linarith

theorem sixty_le {x : ℝ} (hx : 151 < x) : 60 * x ^ 4 ≤ (x / 2) ^ 10 / (Nat.factorial 10 : ℕ) := by
  have h6 : (151 : ℝ) ^ 6 ≤ x ^ 6 := pow_le_pow_left₀ (by norm_num) hx.le 6
  have hx40 : (0 : ℝ) ≤ x ^ 4 := by positivity
  have h := mul_le_mul_of_nonneg_left h6 hx40
  norm_num [Nat.factorial]
  nlinarith

/-- §10.2: when `w ≥ b` (so `A = log_b w`), `W_low ≤ w` and `λ = (C + 1)D/√w ≤ 10⁻³` (κ₀ = 1).
Cruder intermediate constants than the written ones (allowed, BLUEPRINT §6.1): `g ≤ x/3`, `m₀ ≤ 0.2x`,
`K₁ ≤ 0.035x²`, `D ≤ 0.06x³`, `W_low ≤ 0.2x⁴` for `x = ln w > 151` (`range_num`). -/
theorem range_alpha {d b a' w : ℕ} {A C : ℝ} (hd : 2 ≤ d) (hb : B0 d ≤ b)
    (ha : (a' : ℝ) ≤ Real.logb 2 w) (hbw : b ≤ w) (hA : A = max 1 (Real.logb b w))
    (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w)) :
    (params d b a' 1 A).Wlow ≤ w ∧ (C + 1) * (params d b a' 1 A).D / Real.sqrt w ≤ 1 / 1000 := by
  obtain ⟨hK, hlb, hb151, -, hg10, hef⟩ := standing hd hb
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb151
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have hwR : (b : ℝ) ≤ w := by exact_mod_cast hbw
  have hw0 : (0 : ℝ) < w := by linarith
  have hbx : Real.log b ≤ Real.log w := Real.log_le_log (by linarith) hwR
  set x := Real.log w with hxdef
  have hx : 151 < x := lt_of_lt_of_le hlb hbx
  have hx0 : 0 < x := by linarith
  -- `A ≤ x/151`
  have hA1 : 1 ≤ A := hA ▸ le_max_left _ _
  have hAx : A ≤ x / 151 := by
    rw [hA]
    refine max_le (by rw [le_div_iff₀ (by norm_num)]; linarith) ?_
    rw [Real.logb, div_le_div_iff₀ (by linarith) (by norm_num)]
    nlinarith
  -- `a', L, λ_b ≤ 1.4427x`
  have hl2 := Real.log_two_gt_d9
  have hinv : ∀ y : ℝ, 0 ≤ y → y / Real.log 2 ≤ 1.4427 * y := by
    intro y hy; rw [div_le_iff₀ (by linarith)]; nlinarith
  have haR : (a' : ℝ) ≤ 1.4427 * x := ha.trans (by rw [Real.logb]; exact hinv x hx0.le)
  have hLx : Real.logb 2 b ≤ 1.4427 * x := by
    rw [Real.logb]; exact (hinv _ (by linarith)).trans (by linarith)
  have hL1 := one_le_L hb2
  -- `g ≤ x/3`
  have hG : 3 * (gE d : ℝ) ≤ x := by
    have hpos : 0 < Real.log b + 4 := by linarith
    have h1 := Real.log_le_log (pow_pos hpos _) hK
    rw [Real.log_pow] at h1
    have h2 : 1 ≤ Real.log (Real.log b + 4) := by
      rw [Real.le_log_iff_exp_le hpos]
      have := Real.exp_one_lt_d9; linarith
    push_cast at h1
    have hg0 : (0 : ℝ) ≤ gE d := by positivity
    nlinarith [mul_le_mul_of_nonneg_left h2 hg0]
  have hgE : (gE d : ℝ) = 2 * (expE d : ℝ) + expF d := by unfold gE; push_cast; ring
  have hEF : (expE d : ℝ) ≤ expF d := by exact_mod_cast hef
  have hm := m₀_le_real (b := b) (a' := a') (κ₀ := 1) hd (by linarith : (0 : ℝ) ≤ A)
  simp only [Nat.cast_one] at hm
  have hK1e : ((params d b a' 1 A).K₁ : ℝ) = expE d * (params d b a' 1 A).m₀ + a' + 1 := by
    rw [params_K₁]; push_cast; ring
  have hK2e : ((params d b a' 1 A).K₂ : ℝ) = expF d * (params d b a' 1 A).m₀ + 2 := by
    rw [params_K₂]; push_cast; ring
  have hDr := D_le_real (d := d) (a' := a') (κ₀ := 1) hb2 (by linarith : (0 : ℝ) ≤ A)
  have hYe : (params d b a' 1 A).Y = ((params d b a' 1 A).m₀ : ℝ) / 3 + 1.2 * A + 2
      + (2 * a' + 1 + 2 : ℝ) / (3 * gE d) := by
    rw [params_Y, params_τ₁]; push_cast; ring
  have hY := (Y_ge (b := b) (a' := a') (κ₀ := 1) hd hA1).2
  have hcL0 : (0 : ℝ) ≤ (params d b a' 1 A).cρ * Real.logb 2 b := by
    rw [params_cρ]; exact mul_nonneg (by linarith) (by linarith)
  have hWe : ((params d b a' 1 A).Wlow : ℝ) = 2 * ((params d b a' 1 A).D : ℝ)
      + (((params d b a' 1 A).K₁ : ℝ) + 2) * ((⌈(params d b a' 1 A).cρ * Real.logb 2 b⌉₊ : ℕ) : ℝ) := by
    rw [params_Wlow]; push_cast; ring
  obtain ⟨hW, hlm⟩ := range_num hx hA1 hAx (Nat.cast_nonneg a') haR (by linarith) hLx
    (lam_le_logb hb2) (Nat.cast_nonneg _) (by linarith) (by linarith) (gE_ge_ten hd) hm
    (Nat.cast_nonneg _) hK1e hK2e hDr (Nat.cast_nonneg _) hYe (params_cρ) (Nat.ceil_lt_add_one hcL0)
    (Nat.cast_nonneg _) hWe hC0 hC (Real.sqrt_nonneg x) (Real.sq_sqrt hx0.le)
  refine ⟨?_, ?_⟩
  -- `W_low ≤ 0.2x⁴ ≤ x⁵/5! ≤ e^x = w`
  · have he := Real.pow_div_factorial_le_exp (x := x) hx0.le 5
    rw [Real.exp_log hw0] at he
    have h5 : 0.2 * x ^ 4 ≤ x ^ 5 / (Nat.factorial 5 : ℕ) := by
      norm_num [Nat.factorial]; nlinarith
    exact_mod_cast hW.trans (h5.trans he)
  -- `1000(C + 1)D ≤ 60x⁴ ≤ (x/2)¹⁰/10! ≤ e^{x/2} = √w`
  · have hsw : Real.sqrt w = Real.exp (x / 2) := by
      have : (w : ℝ) = Real.exp (x / 2) * Real.exp (x / 2) := by
        rw [← Real.exp_add, add_halves, hxdef, Real.exp_log hw0]
      rw [this, Real.sqrt_mul_self (Real.exp_pos _).le]
    have hx2 : (0 : ℝ) ≤ x / 2 := by linarith
    have he := Real.pow_div_factorial_le_exp (x := x / 2) hx2 10
    have h10 := sixty_le hx
    rw [hsw, div_le_iff₀ (Real.exp_pos _)]
    linarith

/-- §10.1, both cases: `1.48·b^{−1.2A−1/2}w^{1.1535} ≤ 1.48·b^{−1/2}w^{−0.0465}` for
`A = max(1, log_b w)` -/
theorem last_term_le {b w : ℕ} {A : ℝ} (hb : 2 ≤ b) (hw : 1 ≤ w) (hA : A = max 1 (Real.logb b w)) :
    1.48 * (b : ℝ) ^ (-1.2 * A - 1 / 2) * (w : ℝ) ^ (1.1535 : ℝ)
      ≤ 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) := by
  have hb0 : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have hb1 : (1 : ℝ) < b := by exact_mod_cast (by omega : 1 < b)
  have hw0 : (0 : ℝ) < w := by exact_mod_cast (by omega : 0 < w)
  have ew : (w : ℝ) ^ (1.1535 : ℝ) = (w : ℝ) ^ (-0.0465 : ℝ) * (w : ℝ) ^ (1.2 : ℝ) := by
    rw [← Real.rpow_add hw0]; norm_num
  have eb : (b : ℝ) ^ (-1.2 * A - 1 / 2) = (b : ℝ) ^ (-(1 / 2 : ℝ)) * (b : ℝ) ^ (-1.2 * A) := by
    rw [← Real.rpow_add hb0]; ring_nf
  rw [ew, eb]
  have hP : 0 ≤ 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) := by positivity
  have key : (b : ℝ) ^ (-1.2 * A) * (w : ℝ) ^ (1.2 : ℝ) ≤ 1 := by
    by_cases h : Real.logb b w ≤ 1
    · have hA1 : A = 1 := by rw [hA]; exact max_eq_left h
      have hwb : (w : ℝ) ≤ b := by
        have := (Real.logb_le_iff_le_rpow hb1 hw0).mp h
        rwa [Real.rpow_one] at this
      rw [hA1, show (-1.2 * (1 : ℝ)) = -(1.2 : ℝ) by norm_num, Real.rpow_neg hb0.le,
        inv_mul_le_iff₀ (by positivity), mul_one]
      exact Real.rpow_le_rpow hw0.le hwb (by norm_num)
    · have hA1 : A = Real.logb b w := by rw [hA]; exact max_eq_right (by linarith)
      rw [hA1, show -1.2 * Real.logb b w = Real.logb b w * (-1.2) by ring,
        Real.rpow_mul hb0.le, Real.rpow_logb hb0 hb1.ne' hw0, ← Real.rpow_add hw0]
      norm_num
  calc 1.48 * ((b : ℝ) ^ (-(1 / 2 : ℝ)) * (b : ℝ) ^ (-1.2 * A))
        * ((w : ℝ) ^ (-0.0465 : ℝ) * (w : ℝ) ^ (1.2 : ℝ))
      = (1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ))
          * ((b : ℝ) ^ (-1.2 * A) * (w : ℝ) ^ (1.2 : ℝ)) := by ring
    _ ≤ (1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ)) * 1 :=
        mul_le_mul_of_nonneg_left key hP
    _ = _ := mul_one _

end DigitSum
