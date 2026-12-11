import DigitSumCore.Fourier
import DigitSumCore.Phi

/-!
# Sums of uniform digits `U_N` (BLUEPRINT §2.5, §3.9; PROOF §0.1, A3)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `U_N(x)`: the probability that `N` independent uniform digits sum to `x` -/
noncomputable def U (b N : ℕ) (x : ℤ) : ℝ :=
  ((univ.filter fun f : Fin N → Fin b => (∑ i, ((f i : ℕ) : ℤ)) = x).card : ℝ) / (b : ℝ) ^ N

theorem U_nonneg (b N : ℕ) (x : ℤ) : 0 ≤ U b N x := by
  unfold U; positivity

theorem U_zero (b : ℕ) (x : ℤ) : U b 0 x = if x = 0 then 1 else 0 := sorry

theorem U_succ (b N : ℕ) (hb : 0 < b) (x : ℤ) :
    U b (N + 1) x = (b : ℝ)⁻¹ * ∑ a ∈ range b, U b N (x - a) := by
  have key : ((univ.filter fun f : Fin (N + 1) → Fin b => (∑ i, ((f i : ℕ) : ℤ)) = x).card : ℝ)
      = ∑ a : Fin b, ((univ.filter fun f : Fin N → Fin b =>
          (∑ i, ((f i : ℕ) : ℤ)) = x - (a : ℕ)).card : ℝ) := by
    simp_rw [Finset.card_filter, Nat.cast_sum]
    rw [← Equiv.sum_comp (Fin.consEquiv fun _ => Fin b), Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun g _ => ?_
    simp [Fin.consEquiv, Fin.sum_univ_succ, eq_sub_iff_add_eq, add_comm]
  have hb' : (b : ℝ) ≠ 0 := by positivity
  unfold U
  rw [key, Finset.sum_range (fun a => _ / (b : ℝ) ^ N), ← Finset.sum_div, pow_succ]
  field_simp

theorem U_support {b N : ℕ} {x : ℤ} (h : U b N x ≠ 0) : 0 ≤ x ∧ x ≤ N * ((b : ℤ) - 1) := sorry

/-- the change of variables (real weights) -/
theorem sum_U_mul {b N : ℕ} (hb : 0 < b) (S : Finset ℤ) (hS : Icc 0 (N * ((b : ℤ) - 1)) ⊆ S)
    (F : ℤ → ℝ) :
    ∑ x ∈ S, U b N x * F x = ((b : ℝ) ^ N)⁻¹ * ∑ f : Fin N → Fin b, F (∑ i, ((f i : ℕ) : ℤ)) :=
  sorry

/-- the change of variables (complex weights) -/
theorem sum_U_mul' {b N : ℕ} (hb : 0 < b) (S : Finset ℤ) (hS : Icc 0 (N * ((b : ℤ) - 1)) ⊆ S)
    (F : ℤ → ℂ) :
    ∑ x ∈ S, (U b N x : ℂ) * F x
      = ((b : ℂ) ^ N)⁻¹ * ∑ f : Fin N → Fin b, F (∑ i, ((f i : ℕ) : ℤ)) := sorry

theorem sum_U {b : ℕ} (hb : 0 < b) (N : ℕ) : ∑ x ∈ Icc 0 (N * ((b : ℤ) - 1)), U b N x = 1 := sorry

/-- the characteristic function of `U_N` -/
theorem U_char {b : ℕ} (hb : 0 < b) (N : ℕ) (y : ℝ) :
    (phi b (-y)) ^ N = ∑ x ∈ Icc 0 (N * ((b : ℤ) - 1)), (U b N x : ℂ) * ee (y * x) := sorry

theorem U_conv {b : ℕ} (hb : 0 < b) (N₁ N₂ : ℕ) (x : ℤ) :
    U b (N₁ + N₂) x = ∑ v ∈ Icc 0 (N₁ * ((b : ℤ) - 1)), U b N₁ v * U b N₂ (x - v) := sorry

end DigitSum
