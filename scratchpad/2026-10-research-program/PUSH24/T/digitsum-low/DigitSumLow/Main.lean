import DigitSumLow.Params
import DigitSumLow.Flat
import DigitSumCore.PolySize
import WeylLow.Main

/-!
# Theorem T (BLUEPRINT-T §2.1, §2.2; stage S1: milestone T3; `gL`, `low_C`: stage S2, milestone W3)

`low_B` on an interval and `low_C_gen` for `0 ≤ n < m` / `1 ≤ n ≤ m`, both generic in the exponents
of Theorem A; `low_C_written` (stage 1, the written exponents) and `low_C` (stage 2, Theorem A′) are
one-line instances of `low_C_gen`.
-/

open Finset WeylTop Polynomial

namespace DigitSum

/-- the last error term of §2.2: `E_add/m_low ≤ 0.02·w^(−1/3)` for `E_add = 2b^(−(2A+1))`,
`m_low = 1.36·b⁻¹w^(−1.1535)`, `w ≤ b^A` and `λ ≤ 10⁻³` -/
theorem eadd_low {b w A D : ℕ} {C : ℝ} (hB0 : (0 : ℝ) < b) (hW0 : (0 : ℝ) < w) (hwA : w ≤ b ^ A)
    (hC0 : 0 ≤ C) (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) (hD1 : 1 ≤ D) :
    2 / (b : ℝ) ^ (2 * A + 1) / (1.36 * (b : ℝ)⁻¹ * (w : ℝ) ^ (-1.1535 : ℝ))
      ≤ 0.02 * (w : ℝ) ^ (-(1 / 3 : ℝ)) := by
  set B : ℝ := (b : ℝ) with hBdef
  set W : ℝ := (w : ℝ) with hWdef
  have hD1R : (1 : ℝ) ≤ D := by exact_mod_cast hD1
  obtain ⟨hWD, hsqD⟩ := w_ge_sq hC0 (by linarith : (0 : ℝ) ≤ D) hW0 hlam
  have hsq : 1000 ≤ Real.sqrt W := by nlinarith
  have hW1 : 1 ≤ W := by nlinarith
  have hWA : W ≤ B ^ A := by rw [hWdef, hBdef]; exact_mod_cast hwA
  have hW2 : W ^ 2 ≤ B ^ (2 * A) := by
    rw [pow_mul']; exact pow_le_pow_left₀ hW0.le hWA 2
  set Z := W ^ (-(1 / 3 : ℝ) + -1.1535) with hZdef
  have hZ0 : 0 ≤ Z := Real.rpow_nonneg hW0.le _
  have hZ : W ^ (-(1 / 3 : ℝ)) * W ^ (-1.1535 : ℝ) = Z := (Real.rpow_add hW0 _ _).symm
  have hhalf : W ^ (-(1 / 2 : ℝ)) ≤ 1 / 1000 := by
    rw [Real.rpow_neg hW0.le, ← Real.sqrt_eq_rpow]
    have := inv_anti₀ (by norm_num : (0 : ℝ) < 1000) hsq
    rw [one_div]; exact this
  have hm2 : (W ^ 2)⁻¹ ≤ Z * W ^ (-(1 / 2 : ℝ)) := by
    rw [hZdef, ← Real.rpow_add hW0, ← Real.rpow_natCast, ← Real.rpow_neg hW0.le]
    exact Real.rpow_le_rpow_of_exponent_le hW1 (by norm_num)
  have hBi : 0 < B⁻¹ := inv_pos.mpr hB0
  have hm : 0 < 1.36 * B⁻¹ * W ^ (-1.1535 : ℝ) :=
    mul_pos (mul_pos (by norm_num) hBi) (Real.rpow_pos_of_pos hW0 _)
  rw [div_le_iff₀ hm]
  have e1 : 2 / B ^ (2 * A + 1) = 2 * B⁻¹ * (B ^ (2 * A))⁻¹ := by
    rw [pow_succ, div_eq_mul_inv, mul_inv]; ring
  have h3 : (B ^ (2 * A))⁻¹ ≤ Z * (1 / 1000) :=
    (inv_anti₀ (by positivity) hW2).trans (hm2.trans (mul_le_mul_of_nonneg_left hhalf hZ0))
  have e2 : 0.02 * W ^ (-(1 / 3 : ℝ)) * (1.36 * B⁻¹ * W ^ (-1.1535 : ℝ)) = 0.0272 * (B⁻¹ * Z) := by
    rw [← hZ]; ring
  rw [e1, e2]
  have h4 := mul_le_mul_of_nonneg_left h3 (by positivity : (0 : ℝ) ≤ 2 * B⁻¹)
  have h5 := mul_nonneg hBi.le hZ0
  nlinarith

/-- **Theorem T on an interval** (generic in the exponents of Theorem A). -/
theorem low_B {d a e c f k b a' κ₀ w M A : ℕ} {P : ℤ[X]} {m₁ : ℤ}
    (hA : InvTop d a e c f) (hd : 1 ≤ d) (hk : 2 ≤ k) (hg : 5 ≤ 2 * e + f) (hfd : d ≤ f)
    (hK : (Real.log b + 4) ^ (k * (2 * e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * a + c + 4) ≤ b)
    (PD : PolyData b w d a' κ₀ P m₁ M) (hA1 : 1 ≤ A) (hwA : w ≤ b ^ A)
    (hW : (lowParams e f k b a' κ₀ A).W ≤ w)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * (lowParams e f k b a' κ₀ A).D / Real.sqrt w ≤ 1 / 1000) :
    (RP b P s = 0 → prob M (fun t => (sP b w P m₁ t : ℤ) = s) = 0 ∧ nu b P m₁ M s = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * ((C + 1) * (lowParams e f k b a' κ₀ A).D / Real.sqrt w)
            + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        prob M (fun t => (sP b w P m₁ t : ℤ) = s)
          = ((b : ℝ) - 1) * nu b P m₁ M s * U b w s * (1 + ϑ)) := by
  have hb1024 : 1024 < b := b_ge hk hg hK
  have hb1000 : 1000 ≤ b := by omega
  have hb64 : 64 ≤ b := by omega
  have hb2' : 2 ≤ b := by omega
  set p := lowParams e f k b a' κ₀ A with hp
  have hDdef : p.D = ⌈lam b * p.K₁⌉₊ + 2 * p.K₁ + p.K₂ + A + p.Y + 2 := rfl
  have hWdef : p.W = 2 * p.D + 17 * (p.K₁ + 2) * p.Y * (Nat.log 2 b + 1) := rfl
  have hYdef : p.Y = (k - 1) * p.m + a' + κ₀ + 2 * A + 4 := rfl
  have hK2def : p.K₂ = f * k * p.m + κ₀ + 1 := rfl
  have hmdef : p.m = a' + κ₀ + 2 * A + 3 + p.k₂ := rfl
  have hbig : 17 * 2 * 4 * 1 ≤ 17 * (p.K₁ + 2) * p.Y * (Nat.log 2 b + 1) :=
    Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (le_refl 17) (by omega)) (by omega)) (by omega)
  have hfkm : d * 2 * 1 ≤ f * k * p.m := Nat.mul_le_mul (Nat.mul_le_mul hfd hk) (by omega)
  set D := p.D with hD
  have hD4 : 4 ≤ D := by omega
  have h2D : 2 * D ≤ w := by omega
  have hN64 : 64 ≤ w - 2 * D := by omega
  have hwd : a' + 2 * d + κ₀ + 2 ≤ w := by omega
  have hD1 : 1 ≤ D := by omega
  refine ⟨fun h0 => ⟨(RP_zero hb2' PD.range h0).2, (RP_zero hb2' PD.range h0).1⟩, fun hR => ?_⟩
  obtain ⟨hpos, hεB⟩ := epsB_le_gen hb1000 hD4 h2D hN64 s C hC0 hC hs hlam
  have hml := main_lower_gen hb1000 PD hD1 hwd s C hC0 hC hs hlam hR
  have hep := edge_pair hb64 h2D (by omega) s hpos
  dsimp only at hep
  obtain ⟨hLo, hflat, hratio⟩ := hep
  have hB0 : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hw0 : 0 < w := by omega
  have hW0 : (0 : ℝ) < w := by exact_mod_cast hw0
  have hmpos : 0 < 1.36 * (b : ℝ)⁻¹ * (w : ℝ) ^ (-1.1535 : ℝ) :=
    mul_pos (mul_pos (by norm_num) (inv_pos.mpr hB0)) (Real.rpow_pos_of_pos hW0 _)
  obtain ⟨ϑ, hϑ, hprob⟩ := core_rel hA hd (low_coreHyp hk hg hK hb2 hA1 hW) PD s _ _ hLo hflat
    _ (2 / (b : ℝ) ^ (2 * A + 1)) hmpos hml (low_Eadd hk hg hK hb2 hA1 hW hwA)
  refine ⟨ϑ, ?_, hprob⟩
  rw [hratio] at hϑ
  have hE := eadd_low hB0 hW0 hwA hC0 hlam hD1
  linarith

/-- **Theorem T** for `0 ≤ n < m` (or `1 ≤ n ≤ m`), generic in the exponents. -/
theorem low_C_gen (d a e c f : ℕ) (hA : InvTop d a e c f) (hd : 2 ≤ d) (hg : 5 ≤ 2 * e + f)
    (hfd : d ≤ f) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * (2 * e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * a + c + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D : ℕ) (hD : D = (lowParams e f k b a' 1 A).D) (hW : (lowParams e f k b a' 1 A).W ≤ w)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := by
  intro count
  have hb2' : 2 ≤ b := by have := b_ge hk hg hK; omega
  obtain ⟨hH1, hH⟩ := height_spec P
  have hH' : ∀ i < d, |P.coeff i| ≤ (height P : ℤ) := fun i hi => hH i (by rw [hdeg]; exact hi)
  have PD := polyData_C hd hb2' hdeg hlead hpos ha' hH1 hH' hm hm₁ hw
  have hm1 : 1 ≤ m := le_trans (Nat.one_le_pow _ _ (Nat.mul_pos (by omega) hH1)) hm
  have hcount : (count : ℝ) = m * prob m (fun t => (sP b w P m₁ t : ℤ) = s) := count_eq hb2' PD s
  have hnb := nu_bracket hb2' hm1 P (m₁ : ℤ) s
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2'
  have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm1
  refine ⟨?_, ?_, ?_⟩
  -- the bracket for `(b − 1)ν`
  · by_cases h0 : RP b P s = 0
    · rw [h0, Nat.cast_zero, zero_mul, sub_zero] at hnb
      refine ⟨0, ?_, ?_⟩
      · rw [abs_zero]; exact div_nonneg (by linarith) (by linarith)
      · rw [h0, Nat.cast_zero, zero_mul]; exact abs_nonpos_iff.mp hnb
    · have hRP : (0 : ℝ) < RP b P s := by exact_mod_cast Nat.pos_of_ne_zero h0
      refine ⟨(((b : ℝ) - 1) * nu b P m₁ m s - RP b P s) / RP b P s, ?_, ?_⟩
      · rw [abs_div, abs_of_pos hRP, div_le_iff₀ hRP]; linarith
      · field_simp; ring
  -- the zero case
  · intro h0
    have := (RP_zero hb2' PD.range h0).2
    rw [this, mul_zero] at hcount
    exact_mod_cast hcount
  -- the main case: `low_B` with `κ₀ = 1`, `M = m`
  · intro h0
    subst hD
    have hA1 : 1 ≤ A := hAdef ▸ le_max_left _ _
    have hwA : w ≤ b ^ A := by
      rw [hAdef]
      exact (Nat.le_pow_clog (by omega) w).trans (Nat.pow_le_pow_right (by omega) (le_max_right _ _))
    obtain ⟨-, hmain⟩ := low_B hA (by omega) hk hg hfd hK hb2 PD hA1 hwA hW s C hC0 hC hs hlam
    obtain ⟨ϑ, hϑ, hprob⟩ := hmain h0
    refine ⟨ϑ, ?_, ?_⟩
    · have e : 25 * ((C + 1) * ((lowParams e f k b a' 1 A).D : ℝ) / Real.sqrt w)
          = 25 * (C + 1) * (lowParams e f k b a' 1 A).D / Real.sqrt w := by ring
      rw [e] at hϑ
      exact hϑ
    · rw [hcount, hprob]; ring

/-- **Theorem T (stage 1)**: the written exponents, thresholds `(ln b + 4)^(k·g_d) ≤ b^(k−1)`. -/
theorem low_C_written (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gE d) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D : ℕ) (hD : D = (lowParams (expE d) (expF d) k b a' 1 A).D)
    (hW : (lowParams (expE d) (expF d) k b a' 1 A).W ≤ w)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) :=
  low_C_gen d _ _ _ _ (invTop d (by omega)) hd (by have := (expo_props d hd).1; omega)
    (expo_props d hd).2.2.1 k hk b hK hb2 P hdeg hlead hpos a' ha' m hm m₁ hm₁ w hw A hAdef
    D hD hW C hC0 hC s hs hlam

/-- `g′_d = 2e′_d + f′_d`: 8, 34, 134 for `d = 2, 3, 4` -/
def gL (d : ℕ) : ℕ := 2 * WeylLow.lowE d + WeylLow.lowF d

/-- **Theorem T (stage 2)**: thresholds `(ln b + 4)^(k·g′_d) ≤ b^(k−1)`. -/
theorem low_C (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gL d) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D : ℕ) (hD : D = (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A).D)
    (hW : (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A).W ≤ w)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) :=
  low_C_gen d _ _ _ _ (WeylLow.invTopLow d (by omega)) hd (WeylLow.lowExpo_props d hd).1
    (WeylLow.lowExpo_props d hd).2.1 k hk b hK hb2 P hdeg hlead hpos a' ha' m hm m₁ hm₁ w hw A hAdef
    D hD hW C hC0 hC s hs hlam

end DigitSum
