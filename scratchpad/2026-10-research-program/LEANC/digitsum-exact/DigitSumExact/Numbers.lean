import DigitSumExact.TheoremC

/-!
# §11: thresholds, tables, the `d = 3` corollaries (BLUEPRINT §3.16 `Numbers`, §6.2 N34–N39)

Every statement of this module is stated by X0 from PROOF §0.4 "Numbers" and §11 (the blueprint gives
them in words only); each is listed in `LEANC/digitsum-exact/NOTES.md` under "Stated by X0, to be
audited", with the sentence it formalises. Open choice O4 (thresholds for d = 5, 6) is the director's:
`threshold_d5`, `threshold_d6` are stated, and may be dropped at X5 only by the director's decision.
The approximations "≈ 2^{218.40}" etc. (N35) are not theorems of the written proof and are not stated.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- §0.2 / §11 columns `g_d` and `2a + c + 4` for `d = 2, …, 6` -/
theorem exponent_table :
    gE 2 = 10 ∧ gE 3 = 46 ∧ gE 4 = 218 ∧ gE 5 = 1030 ∧ gE 6 = 4786 ∧
    2 * expA 2 + expC 2 + 4 = 32 ∧ 2 * expA 3 + expC 3 + 4 = 140 ∧
    2 * expA 4 + expC 4 + 4 = 665 ∧ 2 * expA 5 + expC 5 + 4 = 3127 ∧
    2 * expA 6 + expC 6 + 4 = 14470 := by decide

/-- §11 thresholds, d = 2: `x₀(10) ∈ (151.37, 151.38]`, `B₀(2) = e^{x₀(10)} ≤ e^{151.38}` -/
theorem threshold_d2 : (151.37 : ℝ) < x0 (gE 2) ∧ x0 (gE 2) ≤ 151.38 ∧
    B0 2 = Real.exp (x0 (gE 2)) ∧ B0 2 ≤ Real.exp 151.38 := sorry

/-- §11 thresholds, d = 3: `x₀(46) ∈ (946.22, 946.23]`, `B₀(3) = e^{x₀(46)} ≤ e^{946.23}` -/
theorem threshold_d3 : (946.22 : ℝ) < x0 (gE 3) ∧ x0 (gE 3) ≤ 946.23 ∧
    B0 3 = Real.exp (x0 (gE 3)) ∧ B0 3 ≤ Real.exp 946.23 := sorry

/-- §11 thresholds, d = 4: `x₀(218) ∈ (5650.72, 5650.73]`, `B₀(4) = e^{x₀(218)} ≤ e^{5650.73}` -/
theorem threshold_d4 : (5650.72 : ℝ) < x0 (gE 4) ∧ x0 (gE 4) ≤ 5650.73 ∧
    B0 4 = Real.exp (x0 (gE 4)) ∧ B0 4 ≤ Real.exp 5650.73 := sorry

/-- §11 thresholds, d = 5 (table of §11 only; O4) -/
theorem threshold_d5 : (32060.28 : ℝ) < x0 (gE 5) ∧ x0 (gE 5) ≤ 32060.29 ∧
    B0 5 = Real.exp (x0 (gE 5)) ∧ B0 5 ≤ Real.exp 32060.29 := sorry

/-- §11 thresholds, d = 6 (table of §11 only; O4) -/
theorem threshold_d6 : (173188.47 : ℝ) < x0 (gE 6) ∧ x0 (gE 6) ≤ 173188.48 ∧
    B0 6 = Real.exp (x0 (gE 6)) ∧ B0 6 ≤ Real.exp 173188.48 := sorry

/-- §11 parameter table, d = 2 (A = 1, a' = 0, κ₀ = 1, prime-power b) -/
theorem params_table_d2 {b : ℕ} (hb : IsPrimePow b) :
    (params 2 b 0 1 1).m₀ = 6 ∧ (params 2 b 0 1 1).K₁ = 13 ∧ (params 2 b 0 1 1).K₂ = 38 ∧
    (params 2 b 0 1 1).D = 60 ∧ (params 2 b 0 1 1).cρ = 90.1 ∧
    10 ^ 6 * (params 2 b 0 1 1).D ^ 2 = 3600000000 := sorry

/-- §11 parameter table, d = 3 (A = 1, a' = 0, κ₀ = 1, prime-power b); `c_ρ = 88.4 + 17/46` -/
theorem params_table_d3 {b : ℕ} (hb : IsPrimePow b) :
    (params 3 b 0 1 1).m₀ = 6 ∧ (params 3 b 0 1 1).K₁ = 61 ∧ (params 3 b 0 1 1).K₂ = 158 ∧
    (params 3 b 0 1 1).D = 228 ∧ (params 3 b 0 1 1).cρ = 88.4 + 17 / 46 ∧
    10 ^ 6 * (params 3 b 0 1 1).D ^ 2 = 51984000000 := sorry

/-- §11 parameter table, d = 4 (A = 1, a' = 0, κ₀ = 1, prime-power b); `c_ρ = 88.4 + 17/218`
(the table prints 88.4779…) -/
theorem params_table_d4 {b : ℕ} (hb : IsPrimePow b) :
    (params 4 b 0 1 1).m₀ = 6 ∧ (params 4 b 0 1 1).K₁ = 253 ∧ (params 4 b 0 1 1).K₂ = 806 ∧
    (params 4 b 0 1 1).D = 1068 ∧ (params 4 b 0 1 1).cρ = 88.4 + 17 / 218 ∧
    10 ^ 6 * (params 4 b 0 1 1).D ^ 2 = 1140624000000 := sorry

/-- §11, d = 3, a' = 0, κ₀ = 1, any b: `D(1) = 167 + ⌈61λ_b⌉` -/
theorem D_d3 (b : ℕ) : (params 3 b 0 1 1).D = 167 + ⌈61 * lam b⌉₊ := sorry

/-- §11: `λ_b = log₂ 10` for `b = 10^j` -/
theorem lam_pow_ten {j : ℕ} (hj : 1 ≤ j) : lam (10 ^ j) = Real.logb 2 10 := sorry

/-- §0.4 / §11: `D(1) = 370` for every power of ten (d = 3, a' = 0, κ₀ = 1), and `10⁶D(1)² =
1.369·10¹¹` -/
theorem D_d3_pow_ten {j : ℕ} (hj : 1 ≤ j) :
    (params 3 (10 ^ j) 0 1 1).D = 370 ∧ 10 ^ 6 * (params 3 (10 ^ j) 0 1 1).D ^ 2 = 136900000000 :=
  sorry

/-- §11: `λ_b = L` in the worst family `b ≡ 2 (mod 4)` -/
theorem lam_two_mod_four {b : ℕ} (hb : b % 4 = 2) : lam b = Real.logb 2 b := sorry

/-- §0.4 / §11: `W_low(1) = 7,639,836` at `b = 2^{1366}` (d = 3, a' = 0, κ₀ = 1) -/
theorem Wlow_d3_two : (params 3 (2 ^ 1366) 0 1 1).Wlow = 7639836 := sorry

/-- §0.4 / §11: `W_low(1) = 7,636,277` at `b = 10^{411}` (d = 3, a' = 0, κ₀ = 1) -/
theorem Wlow_d3_ten : (params 3 (10 ^ 411) 0 1 1).Wlow = 7636277 := sorry

/-- §11: `2^{1366}` and `10^{411}` are the least powers of 2 and of 10 that are `≥ e^{946.23}` -/
theorem least_powers :
    (2 : ℝ) ^ 1365 < Real.exp 946.23 ∧ Real.exp 946.23 ≤ (2 : ℝ) ^ 1366 ∧
    (10 : ℝ) ^ 410 < Real.exp 946.23 ∧ Real.exp 946.23 ≤ (10 : ℝ) ^ 411 := sorry

/-- §0.4 Numbers: (β)'s condition `λ ≤ 10⁻³` is `w ≥ 10⁶D²(C + 1)²` -/
theorem beta_cond_iff {C D w : ℝ} (hC : 0 ≤ C) (hD : 0 ≤ D) (hw : 0 < w) :
    (C + 1) * D / Real.sqrt w ≤ 1 / 1000 ↔ 10 ^ 6 * D ^ 2 * (C + 1) ^ 2 ≤ w := sorry

/-- §11, d = 3, a' = 0, κ₀ = 1, prime power, every A ≥ 1: `D(A) ≤ 67.6A + 190.1` (N39) -/
theorem D_d3_le {b : ℕ} (hb : IsPrimePow b) {A : ℝ} (hA : 1 ≤ A) :
    ((params 3 b 0 1 A).D : ℝ) ≤ 67.6 * A + 190.1 := sorry

/-- §11, the two displayed forms of Theorem C's error for d = 3, a' = 0 (ℓ = 1), prime-power `b`:
`5700(C + 1)/√w + …` in case (β) (`w < b`) and `25(C + 1)(67.6·log_b w + 190.1)/√w + …` in case (α) -/
theorem theoremC_d3 (b : ℕ) (hb : B0 3 ≤ b) (hpp : IsPrimePow b)
    (P : ℤ[X]) (hdeg : P.natDegree = 3) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (ha' : P.leadingCoeff ≤ 1)
    (m : ℕ) (hm : (3 * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hcase : b ≤ w ∨ ((params 3 b 0 1 1).Wlow ≤ w ∧ w < b ∧
      (C + 1) * (params 3 b 0 1 1).D / Real.sqrt w ≤ 1 / 1000)) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ (if w < b then 5700 * (C + 1) / Real.sqrt w
                else 25 * (C + 1) * (67.6 * Real.logb b w + 190.1) / Real.sqrt w)
            + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))
            + 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := sorry

end DigitSum
