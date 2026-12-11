import DigitSumExact.TheoremB
import DigitSumExact.Range
import DigitSumCore.PolySize

/-!
# Theorem C (PROOF §0.4; proof §10; BLUEPRINT §3.16 `TheoremC`, F5–F8)

`theoremC` is `Scratch/Defs.lean` verbatim. `theoremC'` is F5 (any `H ≥ 1` bounding the low
coefficients), `theoremC_large` the Remark of §0.4, `theoremC_tendsto` the limit sentence of §0.4
(F8, §10.3), `theoremC_gaussian` the paragraph of §0.4 on the Gaussian form of `U_w(s)` in the window.
The last three are stated by X0 (to be audited: `LEANC/digitsum-exact/NOTES.md`).
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- §10.1 for both cases at once: Theorem C with (α) in the form `b ≤ w ∧ a' ≤ log₂ w` (the only use of
`a' ≤ log₂ b`, as the Remark of §0.4 says); `theoremC'` and `theoremC_large` are its instances -/
theorem theoremC_core (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (H : ℕ) (hH1 : 1 ≤ H) (hH : ∀ i < d, |P.coeff i| ≤ H)
    (m : ℕ) (hm : (d * H) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℝ) (hA : A = max 1 (Real.logb b w))
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hcase : (b ≤ w ∧ (a' : ℝ) ≤ Real.logb 2 w) ∨ ((params d b a' 1 1).Wlow ≤ w ∧ w < b ∧
      (C + 1) * (params d b a' 1 1).D / Real.sqrt w ≤ 1 / 1000)) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * (params d b a' 1 A).D / Real.sqrt w + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))
            + 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := by
  intro count
  obtain ⟨-, -, hb151, -, -, -⟩ := standing hd hb
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb151
  have PD := polyData_C hd hb2 hdeg hlead hpos ha' hH1 hH hm hm₁ hw
  have hm1 : 1 ≤ m := le_trans (Nat.one_le_pow _ _ (Nat.mul_pos (by omega) hH1)) hm
  have hcount : (count : ℝ) = m * prob m (fun t => (sP b w P m₁ t : ℤ) = s) := count_eq hb2 PD s
  have hnb := nu_bracket hb2 hm1 P (m₁ : ℤ) s
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm1
  refine ⟨?_, ?_, ?_⟩
  -- the bracket for `(b − 1)ν` (Lemma 9.1)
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
    have := (RP_zero hb2 PD.range h0).2
    rw [this, mul_zero] at hcount
    exact_mod_cast hcount
  -- the main case: Theorem B (iii) with κ₀ = 1, then the last term (§10.1)
  · intro h0
    have hb1 : (1 : ℝ) < b := by linarith
    have hκ : 1 ≤ 1 ∧ 1 ≤ gE d := ⟨le_refl _, by have := gE_ge_ten hd; exact_mod_cast (by linarith : (1 : ℝ) ≤ gE d)⟩
    have hA1 : 1 ≤ A := hA ▸ le_max_left _ _
    have key : HypB d b a' 1 w m A P m₁ →
        (C + 1) * (params d b a' 1 A).D / Real.sqrt w ≤ 1 / 1000 →
        ∃ ϑ : ℝ,
          |ϑ| ≤ 25 * (C + 1) * (params d b a' 1 A).D / Real.sqrt w + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))
              + 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) ∧
          (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ) := by
      intro h hlam
      have hw1 : 1 ≤ w := by
        have h1 := D_ge (d := d) (a' := a') (κ₀ := 1) (A := A) hb2
        have h2 : 2 * (params d b a' 1 A).D ≤ (params d b a' 1 A).Wlow := by
          rw [params_Wlow]; exact Nat.le_add_right _ _
        have := h.hw.1
        omega
      obtain ⟨-, hmain, -⟩ := theoremB_iii h s C hC0 hC hs hlam
      obtain ⟨-, ϑ, hϑ, hprob⟩ := hmain h0
      refine ⟨ϑ, ?_, ?_⟩
      · have hlast := last_term_le hb2 hw1 hA
        have e : 25 * ((C + 1) * ((params d b a' 1 A).D : ℝ) / Real.sqrt w)
            = 25 * (C + 1) * (params d b a' 1 A).D / Real.sqrt w := by ring
        rw [e] at hϑ
        linarith
      · rw [hcount, hprob]; ring
    rcases hcase with ⟨hbw, ha2⟩ | ⟨hWl, hwb, hlam⟩
    -- case (α): `A = log_b w`, so `w = b^A`; the range conditions are §10.2
    · have hwR : (b : ℝ) ≤ w := by exact_mod_cast hbw
      have hw0 : (0 : ℝ) < w := by linarith
      have hlog : 1 ≤ Real.logb b w := by
        rw [Real.le_logb_iff_rpow_le hb1 hw0, Real.rpow_one]; exact hwR
      have hAe : A = Real.logb b w := by rw [hA]; exact max_eq_right hlog
      have hwA : (w : ℝ) ≤ (b : ℝ) ^ A := by
        rw [hAe, Real.rpow_logb (by linarith) hb1.ne' hw0]
      obtain ⟨hWl, hlam⟩ := range_alpha hd hb ha2 hbw hA hC0 hC
      exact key ⟨hd, hb, PD, hκ, hA1, hWl, hwA⟩ hlam
    -- case (β): `w < b`, so `A = 1`; both conditions are hypotheses
    · have hW2 : 2 * (params d b a' 1 1).D ≤ (params d b a' 1 1).Wlow := by
        rw [params_Wlow]; exact Nat.le_add_right _ _
      have hD4 := D_ge (d := d) (a' := a') (κ₀ := 1) (A := 1) hb2
      have hw0 : (0 : ℝ) < w := by
        have : 0 < w := by omega
        exact_mod_cast this
      have hwb' : (w : ℝ) ≤ b := by exact_mod_cast hwb.le
      have hlog : Real.logb b w ≤ 1 := by
        rw [Real.logb_le_iff_le_rpow hb1 hw0, Real.rpow_one]; exact hwb'
      have hAe : A = 1 := by rw [hA]; exact max_eq_left hlog
      subst hAe
      exact key ⟨hd, hb, PD, hκ, le_refl _, hWl, by rw [Real.rpow_one]; exact hwb'⟩ hlam

/-- **Theorem C** for any `H ≥ 1` with `|γ_i| ≤ H` (`i < d`) (F5) -/
theorem theoremC' (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a') (ha2 : (a' : ℝ) ≤ Real.logb 2 b)
    (H : ℕ) (hH1 : 1 ≤ H) (hH : ∀ i < d, |P.coeff i| ≤ H)
    (m : ℕ) (hm : (d * H) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℝ) (hA : A = max 1 (Real.logb b w))
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hcase : b ≤ w ∨ ((params d b a' 1 1).Wlow ≤ w ∧ w < b ∧
      (C + 1) * (params d b a' 1 1).D / Real.sqrt w ≤ 1 / 1000)) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * (params d b a' 1 A).D / Real.sqrt w + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))
            + 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := by
  refine theoremC_core d hd b hb P hdeg hlead hpos a' ha' H hH1 hH m hm m₁ hm₁ w hw A hA C hC0 hC
    s hs ?_
  rcases hcase with hbw | hβ
  · refine Or.inl ⟨hbw, ha2.trans ?_⟩
    have hbR : (2 : ℝ) ≤ b := by exact_mod_cast le_trans (by norm_num) (standing hd hb).2.2.1
    have hwR : (b : ℝ) ≤ w := by exact_mod_cast hbw
    exact (Real.logb_le_logb (by norm_num) (by linarith) (by linarith)).mpr hwR
  · exact Or.inr hβ

/-- **Theorem C.** -/
theorem theoremC (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a') (ha2 : (a' : ℝ) ≤ Real.logb 2 b)
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℝ) (hA : A = max 1 (Real.logb b w))
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hcase : b ≤ w ∨ ((params d b a' 1 1).Wlow ≤ w ∧ w < b ∧
      (C + 1) * (params d b a' 1 1).D / Real.sqrt w ≤ 1 / 1000)) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * (params d b a' 1 A).D / Real.sqrt w + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))
            + 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := by
  obtain ⟨hH1, hH⟩ := height_spec P
  rw [hdeg] at hH
  exact theoremC' d hd b hb P hdeg hlead hpos a' ha' ha2 (height P) hH1 hH m hm m₁ hm₁ w hw A hA
    C hC0 hC s hs hcase

/-- **Theorem C, the Remark on large leading coefficients** (§0.4): without `a' ≤ log₂ b`, with (α)
replaced by `w ≥ max(b, 2^{a'})` -/
theorem theoremC_large (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℝ) (hA : A = max 1 (Real.logb b w))
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hcase : max b (2 ^ a') ≤ w ∨ ((params d b a' 1 1).Wlow ≤ w ∧ w < b ∧
      (C + 1) * (params d b a' 1 1).D / Real.sqrt w ≤ 1 / 1000)) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * (params d b a' 1 A).D / Real.sqrt w + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))
            + 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := by
  obtain ⟨hH1, hH⟩ := height_spec P
  rw [hdeg] at hH
  refine theoremC_core d hd b hb P hdeg hlead hpos a' ha' (height P) hH1 hH m hm m₁ hm₁ w hw A hA
    C hC0 hC s hs ?_
  rcases hcase with hbw | hβ
  · refine Or.inl ⟨le_trans (le_max_left _ _) hbw, ?_⟩
    have h2 : 2 ^ a' ≤ w := le_trans (le_max_right _ _) hbw
    have hw0 : (0 : ℝ) < w := by
      have : 0 < w := lt_of_lt_of_le (by positivity) h2
      exact_mod_cast this
    rw [Real.le_logb_iff_rpow_le (by norm_num) hw0, Real.rpow_natCast]
    exact_mod_cast h2
  · exact Or.inr hβ

/-- the bound on `D` linear in `A` used for the limit (any `b ≥ 2`), on abstract reals -/
theorem D_lin_num {lm E F a G A M0 K1 K2 D : ℝ} (hlm : 1 ≤ lm) (hE : 0 ≤ E) (hF : 0 ≤ F)
    (ha : 0 ≤ a) (hG : 10 ≤ G) (hA : 0 ≤ A)
    (hm : M0 ≤ 1.8 * A + (2 * a + 1) / (2 * G) + 5) (hM00 : 0 ≤ M0)
    (hK1 : K1 = E * M0 + a + 1) (hK2 : K2 = F * M0 + 2)
    (hD : D ≤ lm * K1 + K2 + a + 2.2 * A + M0 / 3 + 6) :
    D ≤ (lm * E + F + 1) * (1.8 * A + 2 * a + 6) + lm * (a + 1) + a + 2.2 * A + 8 := by
  have hmG : (2 * a + 1) / (2 * G) ≤ (2 * a + 1) / 20 :=
    div_le_div_of_nonneg_left (by positivity) (by norm_num) (by linarith)
  have hM : M0 ≤ 1.8 * A + 2 * a + 6 := by linarith
  have hlE := mul_nonneg (by linarith : (0 : ℝ) ≤ lm) hE
  have hQ : 0 ≤ lm * E + F + 1 := by linarith
  have h1 := mul_le_mul_of_nonneg_left hM hQ
  have e : lm * K1 + K2 + M0 / 3 = (lm * E + F + 1 / 3) * M0 + lm * (a + 1) + 2 := by
    rw [hK1, hK2]; ring
  have h2 : (lm * E + F + 1 / 3) * M0 ≤ (lm * E + F + 1) * M0 := by nlinarith
  linarith

/-- `C + 1 ≤ 1 + x` when `C ≤ 0.33√x`, `x ≥ 1` -/
theorem C_add_one_le {C x : ℝ} (hx1 : 1 ≤ x) (hC : C ≤ 0.33 * Real.sqrt x) : C + 1 ≤ 1 + x := by
  have hss := Real.sq_sqrt (by linarith : (0 : ℝ) ≤ x)
  have hs0 := Real.sqrt_nonneg x
  nlinarith

/-- `D ≤ K₀(1 + x)` when `A ≤ 1 + 2x` -/
theorem D_le_K0 {Q a lm x A D : ℝ} (hQ : 0 ≤ Q) (ha : 0 ≤ a) (hlm : 1 ≤ lm) (hx : 0 ≤ x)
    (hA : A ≤ 1 + 2 * x)
    (hD : D ≤ Q * (1.8 * A + 2 * a + 6) + lm * (a + 1) + a + 2.2 * A + 8) :
    D ≤ (Q * (2 * a + 12) + lm * (a + 1) + a + 15) * (1 + x) := by
  have h1 := mul_le_mul_of_nonneg_left hA hQ
  have h2 := mul_nonneg hQ hx
  have h3 := mul_nonneg (mul_nonneg hQ ha) hx
  have h4 := mul_nonneg (mul_nonneg (by linarith : (0 : ℝ) ≤ lm) (by linarith : (0 : ℝ) ≤ a + 1)) hx
  have h5 := mul_nonneg ha hx
  nlinarith

/-- **Theorem C, the limit** (§0.4 last sentence, §10.3, F8): for fixed `d, b, P, a'`, once `m` is
large, case (α) holds and the bound on `|ϑ|` (uniformly in `0 ≤ C ≤ 0.33√(ln w)`) and the bound
`(b − 1)/m` on `|η|` are `≤ ε` -/
theorem theoremC_tendsto (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : 2 ≤ b) (P : ℤ[X])
    (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff) (a' : ℕ) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
        b ≤ w ∧ ((b : ℝ) - 1) / m ≤ ε ∧
        ∀ C : ℝ, 0 ≤ C → C ≤ 0.33 * Real.sqrt (Real.log w) →
          25 * (C + 1) * (params d b a' 1 (max 1 (Real.logb b w))).D / Real.sqrt w
            + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))
            + 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) ≤ ε := by
  intro ε hε
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hb1 : (1 : ℝ) < b := by linarith
  have hlm1 := one_le_lam hb
  have hE0 : (0 : ℝ) ≤ expE d := Nat.cast_nonneg _
  have hF0 : (0 : ℝ) ≤ expF d := Nat.cast_nonneg _
  have ha0 : (0 : ℝ) ≤ a' := Nat.cast_nonneg _
  set Q : ℝ := lam b * expE d + expF d + 1 with hQdef
  have hQ : 0 ≤ Q := by have := mul_nonneg (by linarith : (0 : ℝ) ≤ lam b) hE0; linarith
  set K₀ : ℝ := Q * (2 * a' + 12) + lam b * (a' + 1) + a' + 15 with hK₀def
  have hK₀ : 0 ≤ K₀ := by
    have := mul_nonneg hQ (by linarith : (0 : ℝ) ≤ 2 * a' + 12)
    have := mul_nonneg (by linarith : (0 : ℝ) ≤ lam b) (by linarith : (0 : ℝ) ≤ a' + 1)
    linarith
  set K : ℝ := 3025 * K₀ + 0.43 + 1.48 with hKdef
  have hK : 0 < K := by linarith
  -- the threshold `y₀` with `y^{−0.0465} ≤ ε/K` beyond it
  have ht := tendsto_rpow_neg_atTop (show (0 : ℝ) < 0.0465 by norm_num)
  obtain ⟨y₀, hy₀⟩ := Filter.eventually_atTop.mp (ht.eventually (Iic_mem_nhds (div_pos hε hK)))
  set W₀ : ℕ := max (b + 3) ⌈y₀⌉₊ with hW₀
  set H : ℕ := 1 + ∑ i ∈ range d, (P.coeff i).natAbs with hHdef
  have hH1 : 1 ≤ H := by omega
  have hH : ∀ i < d, |P.coeff i| ≤ H := by
    intro i hi
    have := Finset.single_le_sum (f := fun i => (P.coeff i).natAbs) (fun _ _ => Nat.zero_le _)
      (Finset.mem_range.mpr hi)
    have h' : (P.coeff i).natAbs ≤ H := by omega
    rw [Int.abs_eq_natAbs]; exact_mod_cast h'
  refine ⟨max (max ((d * H) ^ 2) (b ^ W₀ + 2)) (⌈(b : ℝ) / ε⌉₊ + 1), fun m hm w hw => ?_⟩
  have hm1 : (d * H) ^ 2 ≤ m := le_trans (le_max_left _ _) (le_trans (le_max_left _ _) hm)
  have hm2 : b ^ W₀ + 2 ≤ m := le_trans (le_max_right _ _) (le_trans (le_max_left _ _) hm)
  have hm3 : ⌈(b : ℝ) / ε⌉₊ + 1 ≤ m := le_trans (le_max_right _ _) hm
  -- `w ≥ W₀` (as in `crude_C_tendsto`)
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
  have hbw : b + 3 ≤ w := le_trans (le_max_left _ _) hwW
  refine ⟨by omega, ?_, ?_⟩
  -- `(b − 1)/m ≤ ε`
  · have hmR : (⌈(b : ℝ) / ε⌉₊ : ℝ) + 1 ≤ m := by exact_mod_cast hm3
    have hc := Nat.le_ceil ((b : ℝ) / ε)
    have hmpos : (0 : ℝ) < m := by linarith [Nat.cast_nonneg (α := ℝ) ⌈(b : ℝ) / ε⌉₊]
    rw [div_le_iff₀ hmpos]
    rw [div_le_iff₀ hε] at hc
    nlinarith
  -- the bound on `|ϑ|`, uniformly in `C`
  · intro C hC0 hC
    have hy3 : (3 : ℝ) ≤ (w : ℝ) := by
      have : 3 ≤ w := by omega
      exact_mod_cast this
    have hyy₀ : y₀ ≤ (w : ℝ) := by
      have h1 := Nat.le_ceil y₀
      have h2 : ((⌈y₀⌉₊ : ℕ) : ℝ) ≤ (w : ℝ) := by
        have : ⌈y₀⌉₊ ≤ w := le_trans (le_max_right _ _) hwW
        exact_mod_cast this
      linarith
    set y : ℝ := (w : ℝ) with hydef
    have hy0 : (0 : ℝ) < y := by linarith
    have hy1 : (1 : ℝ) ≤ y := by linarith
    have hyε : y ^ (-(0.0465 : ℝ)) ≤ ε / K := hy₀ y hyy₀
    set x := Real.log y with hxdef
    have hx1 : 1 ≤ x := by
      rw [hxdef, Real.le_log_iff_exp_le hy0]
      have := Real.exp_one_lt_d9; linarith
    have hx0 : 0 ≤ x := by linarith
    -- `A ≤ 1 + 2x`
    set A := max 1 (Real.logb b w) with hAdef
    have hA0 : 0 ≤ A := le_trans zero_le_one (le_max_left _ _)
    have hA2 : A ≤ 1 + 2 * x := by
      have hl2 := Real.log_two_gt_d9
      have hlb : Real.log 2 ≤ Real.log b := Real.log_le_log (by norm_num) hbR
      refine max_le (by linarith) ?_
      rw [Real.logb, div_le_iff₀ (by linarith)]
      nlinarith
    -- `D ≤ K₀(1 + x)`
    have hm := m₀_le_real (b := b) (a' := a') (κ₀ := 1) hd hA0
    simp only [Nat.cast_one] at hm
    have hK1e : ((params d b a' 1 A).K₁ : ℝ) = expE d * (params d b a' 1 A).m₀ + a' + 1 := by
      rw [params_K₁]; push_cast; ring
    have hK2e : ((params d b a' 1 A).K₂ : ℝ) = expF d * (params d b a' 1 A).m₀ + 2 := by
      rw [params_K₂]; push_cast; ring
    have hDr := D_le_real (d := d) (a' := a') (κ₀ := 1) hb hA0
    have hDl := D_lin_num hlm1 hE0 hF0 ha0 (gE_ge_ten hd) hA0 hm (Nat.cast_nonneg _) hK1e hK2e hDr
    have hD := D_le_K0 hQ ha0 hlm1 hx0 hA2 hDl
    have hD0 : (0 : ℝ) ≤ (params d b a' 1 A).D := Nat.cast_nonneg _
    -- `C + 1 ≤ 1 + x ≤ 11·y^{0.1}`
    have hC1 : C + 1 ≤ 1 + x := C_add_one_le hx1 hC
    have hlog : x ≤ y ^ (0.1 : ℝ) / 0.1 := Real.log_le_rpow_div hy0.le (by norm_num)
    have ht1 : (1 : ℝ) ≤ y ^ (0.1 : ℝ) := Real.one_le_rpow hy1 (by norm_num)
    have h1x : 1 + x ≤ 11 * y ^ (0.1 : ℝ) := by
      have : y ^ (0.1 : ℝ) / 0.1 = 10 * y ^ (0.1 : ℝ) := by ring
      linarith
    have hCD : (C + 1) * (params d b a' 1 A).D ≤ 121 * K₀ * y ^ (0.2 : ℝ) := by
      have e : y ^ (0.2 : ℝ) = y ^ (0.1 : ℝ) * y ^ (0.1 : ℝ) := by
        rw [← Real.rpow_add hy0]; norm_num
      have h1 := mul_le_mul (hC1.trans h1x) (hD.trans (mul_le_mul_of_nonneg_left h1x hK₀)) hD0
        (by positivity)
      rw [e]; linarith
    have hT1 : 25 * (C + 1) * (params d b a' 1 A).D / Real.sqrt y
        ≤ 3025 * K₀ * y ^ (-(0.0465 : ℝ)) := by
      have hsq : Real.sqrt y = y ^ (1 / 2 : ℝ) := Real.sqrt_eq_rpow y
      have hpos : 0 < y ^ (1 / 2 : ℝ) := Real.rpow_pos_of_pos hy0 _
      have e : y ^ (0.2 : ℝ) / y ^ (1 / 2 : ℝ) = y ^ (-0.3 : ℝ) := by
        rw [← Real.rpow_sub hy0]; norm_num
      have h3 : y ^ (-0.3 : ℝ) ≤ y ^ (-(0.0465 : ℝ)) :=
        Real.rpow_le_rpow_of_exponent_le hy1 (by norm_num)
      rw [hsq, div_le_iff₀ hpos]
      have h4 : 3025 * K₀ * y ^ (0.2 : ℝ) ≤ 3025 * K₀ * y ^ (-(0.0465 : ℝ)) * y ^ (1 / 2 : ℝ) := by
        have : y ^ (0.2 : ℝ) = y ^ (-0.3 : ℝ) * y ^ (1 / 2 : ℝ) := by
          rw [← e, div_mul_cancel₀ _ hpos.ne']
        rw [this]
        have := mul_le_mul_of_nonneg_left h3 (by positivity : (0 : ℝ) ≤ 3025 * K₀)
        have := mul_le_mul_of_nonneg_right this hpos.le
        linarith
      linarith
    have hT2 : y ^ (-(1 / 3 : ℝ)) ≤ y ^ (-(0.0465 : ℝ)) :=
      Real.rpow_le_rpow_of_exponent_le hy1 (by norm_num)
    have hT3 : (b : ℝ) ^ (-(1 / 2 : ℝ)) ≤ 1 :=
      Real.rpow_le_one_of_one_le_of_nonpos hb1.le (by norm_num)
    have hyp : 0 ≤ y ^ (-(0.0465 : ℝ)) := (Real.rpow_pos_of_pos hy0 _).le
    have hT3' := mul_le_mul_of_nonneg_right hT3 hyp
    have hfin : K * y ^ (-(0.0465 : ℝ)) ≤ ε := by
      have := mul_le_mul_of_nonneg_left hyε hK.le
      rwa [mul_div_cancel₀ _ hK.ne'] at this
    rw [hKdef] at hfin
    linarith

/-- **The Gaussian form of `U_w(s)` in the window** (§0.4, after Theorem C; §9.4):
`U_w(s) = e^{−(s−c_w)²/(2σ_w²)}/(σ_w√(2π))·(1 + r')` with `|r'| ≤ 0.21·w^{−0.3465999}` -/
theorem theoremC_gaussian (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b) (w : ℕ) (hw : 64 ≤ w)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w) :
    ∃ r' : ℝ, |r'| ≤ 0.21 * (w : ℝ) ^ (-0.3465999 : ℝ) ∧
      U b w s = Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w))
        / (Real.sqrt (sig2 b w) * Real.sqrt (2 * Real.pi)) * (1 + r') := by
  have hb151 := b_ge_of_B0 hd hb
  have hb64 : 64 ≤ b := le_trans (by norm_num) hb151
  have hbR : (4096 : ℝ) ≤ b := by
    have : 4096 ≤ b := le_trans (by norm_num) hb151
    exact_mod_cast this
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
  -- `E ≥ w^{−0.6534001}` (§9.4)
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

end DigitSum
