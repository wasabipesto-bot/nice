import Conj6.Resonance

/-!
# `Conj6.Equi`: joint equidistribution of digits at good positions (BLUEPRINT-6 §4 D4.9, §5.9;
PROOF Proposition 6.2, conclusion)

Milestone S5.
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

/-- joint equidistribution of the digits at the positions of `J` (PROOF Proposition 6.2) -/
theorem joint_count {b s T lam : ℕ} (hb : 2 ^ 100 ≤ b) (J : Finset (ℕ × ℕ)) (hJ4 : J.card ≤ 4)
    (hpw : ∀ p ∈ J, p.1 = 2 ∨ p.1 = 3)
    (hlo : ∀ p ∈ J, s + lam ≤ p.2)
    (hhi2 : ∀ p ∈ J, p.1 = 2 → p.2 + kap + 2 ≤ 2 * s + 2 * T)
    (hhi3 : ∀ p ∈ J, p.1 = 3 → p.2 + kap + 2 ≤ 3 * s + 3 * T)
    (hpb : ∀ p ∈ J, p.2 + 1 ≤ b)
    (hT : s + lam + kap ≤ T) (hl : 1 ≤ lam)
    {n₀ : ℕ} (hn₀ : Nat.Coprime n₀ b)
    (hW : resW b lam (fun p : J => (p : ℕ × ℕ)) n₀ ≤ ((b : ℝ) ^ 14)⁻¹)
    {v : ℕ} (hv : v < b) :
    |(((range (b ^ T)).filter
          (fun x => ∀ p ∈ J, DigitSum.digit b p.2 ((n₀ + x * b ^ s) ^ p.1) = v)).card : ℝ)
        - ((b ^ T : ℕ) : ℝ) * ((b : ℝ)⁻¹) ^ J.card|
      ≤ ((b ^ T : ℕ) : ℝ) * (2 * ((b : ℝ) ^ 6)⁻¹) := sorry

end Conj6
