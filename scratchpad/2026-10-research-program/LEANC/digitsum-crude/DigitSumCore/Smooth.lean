import DigitSumCore.Dist

/-!
# Smooth denominators and the stabilisation index (BLUEPRINT §2.7, §3.8; PROOF Lemma 6.1, D5)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `b`-smooth rational: the reduced denominator divides a power of `b` -/
def BSmooth (b : ℕ) (q : ℚ) : Prop := ∃ i : ℕ, q.den ∣ b ^ i

/-- `Λ` is a stabilisation index for `b`-smooth denominators `≤ b^K` -/
def StabIndex (b K Λ : ℕ) : Prop := ∀ δ : ℕ, δ ≤ b ^ K → (∃ i, δ ∣ b ^ i) → δ ∣ b ^ Λ

/-- `x_J = J/(b − 1)` -/
noncomputable def xJ (b J : ℕ) : ℚ := (J : ℚ) / ((b : ℚ) - 1)

theorem xJ_fixed {b : ℕ} (hb : 2 ≤ b) (i J : ℕ) : ∃ z : ℤ, (b : ℚ) ^ i * xJ b J - xJ b J = z :=
  sorry

/-- Lemma 6.1 (a) -/
theorem den_sub_xJ_dvd {b : ℕ} (hb : 2 ≤ b) (r : ℚ) (J : ℕ) :
    (r - xJ b J).den ∣ r.den * (b - 1) := sorry

/-- Lemma 6.1 (b), first half -/
theorem smooth_den_dvd {b : ℕ} {r : ℚ} {J : ℕ} (hb : 2 ≤ b) (h : BSmooth b (r - xJ b J)) :
    (r - xJ b J).den ∣ r.den := sorry

/-- Lemma 6.1 (b) with an abstract stabilisation index -/
theorem smooth_stab {b K Λ i J : ℕ} {r : ℚ} (hb : 2 ≤ b) (hS : StabIndex b K Λ)
    (hr : r.den ≤ b ^ K) (h : BSmooth b (r - xJ b J)) (hi : Λ ≤ i) :
    ∃ z : ℤ, (b : ℚ) ^ i * (r - xJ b J) = z := sorry

/-- Lemma 6.1 (d) -/
theorem smooth_unique {b J J' : ℕ} {r : ℚ} (hb : 2 ≤ b) (hJ : J < b - 1) (hJ' : J' < b - 1)
    (h : BSmooth b (r - xJ b J)) (h' : BSmooth b (r - xJ b J')) : J = J' := sorry

/-- Lemma 6.1 (c), first half -/
theorem not_smooth_dist {b J : ℕ} {r : ℚ} (hb : 2 ≤ b) (h : ¬ BSmooth b (r - xJ b J)) (i : ℕ) :
    1 / ((r.den : ℝ) * ((b : ℝ) - 1)) ≤ distInt ((b : ℝ) ^ i * ((r - xJ b J : ℚ) : ℝ)) := sorry

theorem dist_mul_step {b : ℕ} {τ z : ℝ} (hb : 2 ≤ b) (hτ : τ ≤ 1 / ((b : ℝ) + 1))
    (h1 : distInt z < τ) (h2 : distInt (b * z) < τ) : distInt (b * z) = b * distInt z := sorry

/-- Lemma 6.1 (c), the recurrence with `τ = 1/(b + 1)` -/
theorem not_smooth_recur {b K J : ℕ} {r : ℚ} (hb : 2 ≤ b) (hr : r.den ≤ b ^ K)
    (h : ¬ BSmooth b (r - xJ b J)) (i₀ : ℕ) :
    ∃ i, i₀ ≤ i ∧ i ≤ i₀ + K + 1 ∧
      1 / ((b : ℝ) + 1) ≤ distInt ((b : ℝ) ^ i * ((r - xJ b J : ℚ) : ℝ)) := sorry

/-- D5: a stabilisation index without `λ_b` -/
theorem stabIndex_log {b : ℕ} (hb : 2 ≤ b) (K : ℕ) : StabIndex b K (K * (Nat.log 2 b + 1)) :=
  sorry

end DigitSum
