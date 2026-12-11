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
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := sorry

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
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := sorry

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
