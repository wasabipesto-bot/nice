import WeylTop.Vinogradov

/-!
# Lemma V′ (BLUEPRINT-T §1.3; stage S2, milestone W1)

A sharper Vinogradov-type lemma: no factor `q` in the conclusion, and `ηH ≥ 2` instead of
`H ≥ 64/η²`. `coprime_approx` (Dirichlet in lowest terms) is also used by `WeylLow.Quadratic`.
The sub-lemmas `good_class_card`, `good_card_le` of §3.3 are left to the leg (informal in the
blueprint).
-/

open Finset WeylTop

namespace WeylLow

/-- Dirichlet's theorem with the fraction in lowest terms (BLUEPRINT-T §3.3, `coprime_approx`;
the hypothesis `1 ≤ N` is that of `WeylTop.dirichlet`). -/
theorem coprime_approx (β : ℝ) (N : ℕ) (hN : 1 ≤ N) :
    ∃ (q : ℕ) (z : ℤ), 1 ≤ q ∧ q ≤ N ∧ Int.gcd z q = 1 ∧
      |(q : ℝ) * β - z| ≤ 1 / ((N : ℝ) + 1) := sorry

/-- Lemma V′ (BLUEPRINT-T §1.3): no `q` in the conclusion, `ηH ≥ 2` instead of `H ≥ 64/η²`. -/
theorem vinogradov2 (β : ℝ) (H : ℕ) (η ε : ℝ) (hη : 0 < η) (hη1 : η ≤ 1) (hε0 : 0 ≤ ε)
    (hε : ε ≤ η / 16) (hH : 2 ≤ η * H)
    (hgood : η * H ≤ (((Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε)).card : ℝ)) :
    ∃ q : ℕ, 1 ≤ q ∧ (q : ℝ) ≤ 8 / η ∧ distInt (q * β) ≤ 4 * ε / (η * H) := sorry

end WeylLow
