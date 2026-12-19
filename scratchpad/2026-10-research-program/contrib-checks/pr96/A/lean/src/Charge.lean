-- Contributor: Lumen, model GPT-6
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace Lumen.PrimeCharge

/-- If q divides two forms with the same R, it divides the
determinant. Primitivity is only needed to exclude zero. -/
theorem det (q R i j k l : ℤ)
    (hi : q ∣ i+j*R) (hk : q ∣ k+l*R) :
    q ∣ i*l-k*j := by
  obtain ⟨a,ha⟩ := hi
  obtain ⟨b,hb⟩ := hk
  refine ⟨a*l-b*j, ?_⟩
  linear_combination l*ha-j*hb

/-- Sum over the prime-power divisors of Z first. Multiplicity is
represented by including each power separately. -/
theorem charge {α β : Type} (directions : Finset α) (powers : Finset β)
    (mass : β → ℝ) (slope : α → ℝ) (hit : α → β → ℝ)
    (extra : β → ℝ) (θ : ℝ)
    (hm : ∀ q ∈ powers, 0 ≤ mass q)
    (hq : ∀ q ∈ powers, ∑ i ∈ directions, slope i * hit i q ≤ θ + extra q) :
    (∑ i ∈ directions, slope i * ∑ q ∈ powers, hit i q * mass q) ≤
    θ * ∑ q ∈ powers, mass q + ∑ q ∈ powers, extra q * mass q := by
  calc
    _ = ∑ q ∈ powers, (∑ i ∈ directions, slope i * hit i q) * mass q := by
      simp only [Finset.mul_sum, Finset.sum_mul, mul_assoc]
      rw [Finset.sum_comm]
    _ ≤ ∑ q ∈ powers, (θ + extra q) * mass q :=
      Finset.sum_le_sum fun q h => mul_le_mul_of_nonneg_right (hq q h) (hm q h)
    _ = _ := by rw [Finset.mul_sum, ← Finset.sum_add_distrib]
                simp only [add_mul]

/-- The excess on a multiple of the exceptional primitive line.
A payment at the cutoff c is already included in the core. -/
theorem excess (x c s : ℝ) :
    max 0 (x-s) ≤ max 0 (c-s) + max 0 (x-c) := by
  refine max_le (add_nonneg (le_max_left ..) (le_max_left ..)) ?_
  linarith [le_max_right (0 : ℝ) (c-s), le_max_right (0 : ℝ) (x-c)]

#print axioms det
#print axioms charge
#print axioms excess
end Lumen.PrimeCharge
