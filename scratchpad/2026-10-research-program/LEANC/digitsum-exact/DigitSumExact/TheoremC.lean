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
            + 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) ≤ ε := sorry

/-- **The Gaussian form of `U_w(s)` in the window** (§0.4, after Theorem C; §9.4):
`U_w(s) = e^{−(s−c_w)²/(2σ_w²)}/(σ_w√(2π))·(1 + r')` with `|r'| ≤ 0.21·w^{−0.3465999}` -/
theorem theoremC_gaussian (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b) (w : ℕ) (hw : 64 ≤ w)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w) :
    ∃ r' : ℝ, |r'| ≤ 0.21 * (w : ℝ) ^ (-0.3465999 : ℝ) ∧
      U b w s = Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w))
        / (Real.sqrt (sig2 b w) * Real.sqrt (2 * Real.pi)) * (1 + r') := sorry

end DigitSum
