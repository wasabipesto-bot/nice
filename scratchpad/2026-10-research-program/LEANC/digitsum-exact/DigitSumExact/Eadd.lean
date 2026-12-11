import DigitSumExact.Params

/-!
# The additive error `E_small + E_big ≤ 2·b^{−1.2A−3/2}` (BLUEPRINT §3.16 `Eadd`, §6.1;
PROOF Proposition 7.5, its last paragraphs)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

variable {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ}

/-- N13: `G^n ≤ b^{n/(3g)}` from (K) -/
theorem G_pow_le_rpow {d b : ℕ} (hd : 2 ≤ d) (hb : B0 d ≤ b) (n : ℕ) :
    (Real.log b + 4) ^ n ≤ (b : ℝ) ^ ((n : ℝ) / (3 * gE d)) := by
  obtain ⟨hK, hlog, hb151, -, hg, -⟩ := standing hd hb
  have hbR : (0 : ℝ) < b := by
    have : 0 < b := lt_of_lt_of_le (by norm_num) hb151
    exact_mod_cast this
  have hG0 : 0 ≤ Real.log b + 4 := by linarith
  have hGle : Real.log b + 4 ≤ (b : ℝ) ^ (1 / (3 * (gE d : ℝ))) := by
    have hn : 3 * gE d ≠ 0 := by
      have : (0 : ℝ) < 3 * gE d := by linarith
      exact_mod_cast this.ne'
    rw [← pow_le_pow_iff_left₀ hG0 (by positivity) hn, ← Real.rpow_natCast ((b : ℝ) ^ _),
      ← Real.rpow_mul hbR.le]
    have e : 1 / (3 * (gE d : ℝ)) * ((3 * gE d : ℕ) : ℝ) = 1 := by
      push_cast; field_simp
    rw [e, Real.rpow_one]
    exact hK
  calc (Real.log b + 4) ^ n ≤ ((b : ℝ) ^ (1 / (3 * (gE d : ℝ)))) ^ n := pow_le_pow_left₀ hG0 hGle n
    _ = (b : ℝ) ^ ((n : ℝ) / (3 * gE d)) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul hbR.le]; congr 1; ring

/-- the small frequencies: `E_small ≤ b^{−1.2A−3/2}` -/
theorem Es_le (h : HypB d b a' κ₀ w M A P m₁) :
    Esm d b a' κ₀ A ≤ (b : ℝ) ^ (-1.2 * A - 3 / 2) := by
  obtain ⟨hK, hlog, hb151, hb2, hg, -⟩ := standing h.hd h.hb
  have i7 := item7 (a' := a') (b := b) h.hd h.hb h.hκ h.hA
  have hbpos : 0 < b := lt_of_lt_of_le (by norm_num) hb151
  have hbR : (0 : ℝ) < b := by exact_mod_cast hbpos
  have hb1R : (1 : ℝ) ≤ b := by exact_mod_cast hbpos
  have hGc := G_pow_le_rpow h.hd h.hb (3 + 2 * a' + κ₀)
  have h682 : (6.82 : ℝ) ≤ (b : ℝ) ^ (1 / 15 : ℝ) := by
    rw [← pow_le_pow_iff_left₀ (by norm_num) (by positivity) (by norm_num : (15 : ℕ) ≠ 0),
      ← Real.rpow_natCast ((b : ℝ) ^ (1 / 15 : ℝ)), ← Real.rpow_mul hbR.le]
    rw [show (1 / 15 : ℝ) * ((15 : ℕ) : ℝ) = 1 by norm_num, Real.rpow_one]
    have h1 : (2 : ℝ) ^ 151 ≤ (b : ℝ) := by exact_mod_cast hb151
    have h2 : (6.82 : ℝ) ^ 15 ≤ (2 : ℝ) ^ 151 := by norm_num
    exact h2.trans h1
  unfold Esm
  set m := (params d b a' κ₀ A).m₀
  have hG0 : 0 ≤ (Real.log b + 4) ^ (3 + 2 * a' + κ₀) := by
    have : 0 ≤ Real.log b + 4 := by linarith
    positivity
  calc 6.82 * (b : ℝ) * (Real.log b + 4) ^ (3 + 2 * a' + κ₀) * (b : ℝ) ^ (-(2 * (m : ℝ)) / 3)
      ≤ (b : ℝ) ^ (1 / 15 : ℝ) * (b : ℝ) * (b : ℝ) ^ (((3 + 2 * a' + κ₀ : ℕ) : ℝ) / (3 * gE d))
          * (b : ℝ) ^ (-(2 * (m : ℝ)) / 3) := by gcongr
    _ = (b : ℝ) ^ (1 / 15 + 1 + ((3 + 2 * a' + κ₀ : ℕ) : ℝ) / (3 * gE d) + (-(2 * (m : ℝ)) / 3)) := by
        rw [Real.rpow_add hbR, Real.rpow_add hbR, Real.rpow_add hbR, Real.rpow_one]
    _ ≤ (b : ℝ) ^ (-1.2 * A - 3 / 2) := by
        apply Real.rpow_le_rpow_of_exponent_le hb1R
        have e : ((3 + 2 * a' + κ₀ : ℕ) : ℝ) / (3 * gE d)
            = (2 * a' + κ₀ : ℝ) / (3 * gE d) + 1 / gE d := by
          push_cast; field_simp; ring
        have h1g : 1 / (gE d : ℝ) ≤ 1 / 10 := one_div_le_one_div_of_le (by norm_num) hg
        rw [e]
        linarith

/-- the large frequencies: `E_big ≤ b^{−1.2A−3/2}` -/
theorem Ebig_le (h : HypB d b a' κ₀ w M A P m₁) :
    Ebig b w (params d b a' κ₀ A).D (expA d) (expE d) (expC d) (expF d) a' κ₀
      (params d b a' κ₀ A).K₁ (params d b a' κ₀ A).K₂ (b ^ (params d b a' κ₀ A).m₀) (Real.log b + 4)
      ≤ (b : ℝ) ^ (-1.2 * A - 3 / 2) := by
  obtain ⟨hK, hlog, hb151, hb2, hg, -⟩ := standing h.hd h.hb
  obtain ⟨-, -, i2⟩ := item2 (a' := a') h.hd h.hb h.hκ h.hA
  have i6 := item6 (a' := a') h.hd h.hb h.hκ h.hA
  obtain ⟨-, i8b, i8c, -⟩ := item8 (a' := a') h.hd h.hb h.hκ h.hA h.hw.1
  have hbpos : 0 < b := lt_of_lt_of_le (by norm_num) hb151
  have hb2' : 2 ≤ b := le_trans (by norm_num) hb151
  have hbR : (0 : ℝ) < b := by exact_mod_cast hbpos
  have hb1R : (1 : ℝ) < b := by exact_mod_cast (lt_of_lt_of_le (by norm_num) hb151 : 1 < b)
  have hb36 : (36 : ℝ) ≤ b := by
    have : 36 ≤ b := le_trans (by norm_num) hb151
    exact_mod_cast this
  obtain ⟨-, hY2⟩ := Y_ge (b := b) (a' := a') (κ₀ := κ₀) h.hd h.hA
  have hL := one_le_L hb2'
  set B : ℝ := (b : ℝ) with hB
  set m := (params d b a' κ₀ A).m₀
  set D := (params d b a' κ₀ A).D
  set K₁ := (params d b a' κ₀ A).K₁
  set K₂ := (params d b a' κ₀ A).K₂
  set Y := (params d b a' κ₀ A).Y with hYdef
  set N := w - 2 * D with hN
  -- the edge weight
  have hG1 : 1 ≤ Real.log b + 4 := by linarith
  have hGps : (Real.log b + 4) ^ (pT b (expA d) (expE d) a' (b ^ m) + sT b (expC d) (expF d) κ₀ (b ^ m))
      ≤ B ^ ((m : ℝ) / 3 + (params d b a' κ₀ A).τ₁) := by
    calc _ ≤ (Real.log b + 4) ^ (gE d * m + 2 * a' + κ₀ + 2) := pow_le_pow_right₀ hG1 i2
      _ ≤ B ^ (((gE d * m + 2 * a' + κ₀ + 2 : ℕ) : ℝ) / (3 * gE d)) := G_pow_le_rpow h.hd h.hb _
      _ = B ^ ((m : ℝ) / 3 + (params d b a' κ₀ A).τ₁) := by
          congr 1
          rw [params_τ₁]
          push_cast
          field_simp
          ring
  -- (i)
  have t1 : 2 * Real.pi * (N : ℝ) * B ^ K₂ / B ^ D ≤ B ^ (-Y) := by
    have hNw : (N : ℝ) ≤ B ^ A := le_trans (by exact_mod_cast Nat.sub_le w (2 * D)) h.hw.2
    have h2π : 2 * Real.pi = B ^ (Real.logb B (2 * Real.pi)) :=
      (Real.rpow_logb hbR hb1R.ne' (by positivity)).symm
    have hKD : B ^ K₂ / B ^ D = B ^ ((K₂ : ℝ) - D) := by
      rw [Real.rpow_sub hbR, Real.rpow_natCast, Real.rpow_natCast]
    calc 2 * Real.pi * (N : ℝ) * B ^ K₂ / B ^ D = 2 * Real.pi * (N : ℝ) * (B ^ K₂ / B ^ D) := by ring
      _ ≤ B ^ (Real.logb B (2 * Real.pi)) * B ^ A * B ^ ((K₂ : ℝ) - D) := by
          rw [hKD, ← h2π]; gcongr
      _ = B ^ (Real.logb B (2 * Real.pi) + A + ((K₂ : ℝ) - D)) := by
          rw [Real.rpow_add hbR, Real.rpow_add hbR]
      _ ≤ B ^ (-Y) := Real.rpow_le_rpow_of_exponent_le hb1R.le (by linarith)
  -- (ii)
  have t2 : (24 / 25 : ℝ) ^ (N / (K₁ + 2)) ≤ B ^ (-Y) := by
    have hn : (params d b a' κ₀ A).cρ * Real.logb 2 b ≤ ((N / (K₁ + 2) : ℕ) : ℝ) :=
      le_trans (Nat.le_ceil _) (by exact_mod_cast i8b)
    rw [params_cρ] at hn
    have hYL : 0 ≤ Y * Real.logb 2 b := by positivity
    calc (24 / 25 : ℝ) ^ (N / (K₁ + 2)) = (24 / 25 : ℝ) ^ (((N / (K₁ + 2) : ℕ) : ℝ)) :=
          (Real.rpow_natCast _ _).symm
      _ ≤ (24 / 25 : ℝ) ^ ((17 : ℕ) * (Y * Real.logb 2 b)) :=
          Real.rpow_le_rpow_of_exponent_ge (by norm_num) (by norm_num) (by push_cast; linarith)
      _ = ((24 / 25 : ℝ) ^ 17) ^ (Y * Real.logb 2 b) := by
          rw [Real.rpow_mul (by norm_num), Real.rpow_natCast]
      _ ≤ (2⁻¹ : ℝ) ^ (Y * Real.logb 2 b) :=
          Real.rpow_le_rpow (by norm_num) (by norm_num) hYL
      _ = B ^ (-Y) := by
          rw [Real.inv_rpow (by norm_num), Real.rpow_neg hbR.le, mul_comm, Real.rpow_mul (by norm_num),
            Real.rpow_logb (by norm_num) (by norm_num) hbR]
  -- (iii)
  have t3 : B ^ (K₁ + 2) / B ^ N ≤ B ^ (-Y) := by
    rw [← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_sub hbR]
    apply Real.rpow_le_rpow_of_exponent_le hb1R.le
    push_cast
    linarith
  have hsum : 2 * Real.pi * (N : ℝ) * B ^ K₂ / B ^ D + (24 / 25 : ℝ) ^ (N / (K₁ + 2)) + B ^ (K₁ + 2) / B ^ N
      ≤ 3 * B ^ (-Y) := by linarith
  have hsum0 : 0 ≤ 2 * Real.pi * (N : ℝ) * B ^ K₂ / B ^ D + (24 / 25 : ℝ) ^ (N / (K₁ + 2))
      + B ^ (K₁ + 2) / B ^ N := by positivity
  have h6 : (6 : ℝ) ≤ B ^ (1 / 2 : ℝ) := by
    rw [← pow_le_pow_iff_left₀ (by norm_num) (by positivity) (by norm_num : (2 : ℕ) ≠ 0),
      ← Real.rpow_natCast (B ^ (1 / 2 : ℝ)), ← Real.rpow_mul hbR.le,
      show (1 / 2 : ℝ) * ((2 : ℕ) : ℝ) = 1 by norm_num, Real.rpow_one]
    linarith
  unfold Ebig
  calc 2 * (Real.log b + 4) ^ (pT b (expA d) (expE d) a' (b ^ m) + sT b (expC d) (expF d) κ₀ (b ^ m))
        * (2 * Real.pi * (N : ℝ) * B ^ K₂ / B ^ D + (24 / 25 : ℝ) ^ (N / (K₁ + 2)) + B ^ (K₁ + 2) / B ^ N)
      ≤ 2 * B ^ ((m : ℝ) / 3 + (params d b a' κ₀ A).τ₁) * (3 * B ^ (-Y)) :=
        mul_le_mul (mul_le_mul_of_nonneg_left hGps (by norm_num)) hsum hsum0 (by positivity)
    _ = 6 * B ^ ((m : ℝ) / 3 + (params d b a' κ₀ A).τ₁ + (-Y)) := by
        rw [Real.rpow_add hbR ((m : ℝ) / 3 + (params d b a' κ₀ A).τ₁) (-Y)]; ring
    _ = 6 * B ^ (-1.2 * A - 2) := by
        congr 2
        rw [hYdef, params_Y]
        ring
    _ ≤ B ^ (1 / 2 : ℝ) * B ^ (-1.2 * A - 2) := by gcongr
    _ = B ^ (-1.2 * A - 3 / 2) := by
        rw [← Real.rpow_add hbR]
        congr 1
        ring

/-- end of Proposition 7.5: `E_small + E_big ≤ 2·b^{−1.2A−3/2}` -/
theorem Eadd_le (h : HypB d b a' κ₀ w M A P m₁) :
    Esm d b a' κ₀ A
      + Ebig b w (params d b a' κ₀ A).D (expA d) (expE d) (expC d) (expF d) a' κ₀
        (params d b a' κ₀ A).K₁ (params d b a' κ₀ A).K₂ (b ^ (params d b a' κ₀ A).m₀) (Real.log b + 4)
      ≤ 2 * (b : ℝ) ^ (-1.2 * A - 3 / 2) := by
  have h1 := Es_le h; have h2 := Ebig_le h; linarith

end DigitSum
