import DigitSumCrude.Flat
import DigitSumCrude.Params
import DigitSumCore.PolySize
import WeylTop

/-!
# The crude Theorem C (BLUEPRINT §5.1, §5.4, §5.5; Appendix B)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- **Theorem C, crude constants** (BLUEPRINT §5.1). -/
theorem crude_C (d : ℕ) (hd : 2 ≤ d) (b : ℕ)
    (hb1 : 2 ^ (2 * gE d * (2 * Nat.clog 2 (gE d) + 3)) ≤ b)
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (H : ℕ) (hH1 : 1 ≤ H) (hH : ∀ i < d, |P.coeff i| ≤ H)
    (m : ℕ) (hm : (d * H) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (D : ℕ) (hD : D = Dcr d b a' (max 1 (Nat.clog b w))) (hwD : 10 ^ 12 * D ^ 2 ≤ w)
    (s : ℤ) (hs : 25 * (2 * s - w * ((b : ℤ) - 1)) ^ 2 ≤ (b : ℤ) ^ 2 * w) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ, |ϑ| ≤ 4 * 10 ^ 5 * D / Real.sqrt w ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := sorry

/-- §5.5: for fixed `d, b, P, a'` the range hypothesis holds and the errors tend to `0` -/
theorem crude_C_tendsto (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : 2 ≤ b) (P : ℤ[X])
    (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff) (a' : ℕ) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
        10 ^ 12 * (Dcr d b a' (max 1 (Nat.clog b w))) ^ 2 ≤ w ∧
        4 * 10 ^ 5 * (Dcr d b a' (max 1 (Nat.clog b w)) : ℝ) / Real.sqrt w ≤ ε ∧
        ((b : ℝ) - 1) / m ≤ ε := sorry

end DigitSum
