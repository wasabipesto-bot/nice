import DigitSumCore.Basic

/-!
# The size of `P(m)` and the reduction of Theorem C to `PolyData` (BLUEPRINT §3.14;
PROOF Lemma 10.1, §10.1, D7)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

theorem pow_sub_pow_le {m n : ℤ} (hn : 0 ≤ n) (hnm : n ≤ m) (i : ℕ) :
    m ^ i - n ^ i ≤ i * (m - n) * m ^ (i - 1) ∧ (m - n) * m ^ i ≤ m ^ (i + 1) - n ^ (i + 1) := sorry

/-- Lemma 10.1 (b) -/
theorem poly_size {P : ℤ[X]} {d H m : ℕ} (hdeg : P.natDegree = d) (hd : 2 ≤ d)
    (hlead : 0 < P.leadingCoeff) (hH1 : 1 ≤ H) (hH : ∀ i < d, |P.coeff i| ≤ H)
    (hm : (d * H) ^ 2 ≤ m) :
    P.leadingCoeff * (m : ℤ) ^ d ≤ 2 * P.eval (m : ℤ) ∧
      P.eval (m : ℤ) < 2 * P.leadingCoeff * (m : ℤ) ^ d := sorry

/-- Lemma 10.1 (a) (D7) -/
theorem poly_mono {P : ℤ[X]} {d H m : ℕ} (hdeg : P.natDegree = d) (hd : 2 ≤ d)
    (hlead : 0 < P.leadingCoeff) (hH1 : 1 ≤ H) (hH : ∀ i < d, |P.coeff i| ≤ H)
    (hm : (d * H) ^ 2 ≤ m) (n : ℕ) (hnm : n ≤ m) : P.eval (n : ℤ) ≤ P.eval (m : ℤ) := sorry

/-- §10.1: the hypotheses of Theorem C give `PolyData` with `κ₀ = 1` -/
theorem polyData_C {P : ℤ[X]} {d b a' H m m₁ w : ℕ} (hd : 2 ≤ d) (hb : 2 ≤ b)
    (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff) (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a') (hH1 : 1 ≤ H) (hH : ∀ i < d, |P.coeff i| ≤ H)
    (hm : (d * H) ^ 2 ≤ m) (hm₁ : m₁ ≤ 1)
    (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length) :
    PolyData b w d a' 1 P (m₁ : ℤ) m := sorry

/-- the count over `I = {m₁, …, m₁ + m − 1}` is `m · Pr` -/
theorem count_eq {P : ℤ[X]} {b w d a' κ₀ m₁ m : ℕ} (hb : 2 ≤ b)
    (PD : PolyData b w d a' κ₀ P (m₁ : ℤ) m) (s : ℤ) :
    ((((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
        ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
      = m * prob m (fun t => (sP b w P m₁ t : ℤ) = s) := sorry

end DigitSum
