import Tent

/- Contributor: Lumen, model GPT-6. XII15 §3, Lemma C. -/

namespace Lumen.Fejer
open Finset WeylTop

/-- The two branches use real division. The 3/2 power is written r √r. -/
noncomputable def rho (T r : ℕ) : ℝ :=
  if T ≤ r then Real.sqrt r / T
  else 1 / Real.sqrt r + (r : ℝ) * Real.sqrt r / (4 * (T : ℝ)^2)

theorem rho_le (T r : ℕ) (ht : 0 < T) (hr : 0 < r) :
    rho T r ≤ 1 / Real.sqrt r + Real.sqrt r / T := by
  unfold rho
  split
  · exact le_add_of_nonneg_left (by positivity)
  · rename_i hn
    have h : (r : ℝ) ≤ T := by exact_mod_cast (le_of_not_ge hn)
    apply add_le_add le_rfl
    field_simp
    linarith

theorem normalise (T r : ℕ) (ht : 0 < T) (hr : 0 < r) :
    energy r T * Real.sqrt r / (T : ℝ)^2 ≤ rho T r := by
  have hT : (0 : ℝ) < T := by exact_mod_cast ht
  have hR : (0 : ℝ) < r := by exact_mod_cast hr
  have hS := Real.sqrt_pos_of_pos hR
  unfold rho
  split
  · rename_i htr
    rw [energy_short r T hr htr]
    exact le_of_eq (by field_simp)
  · have he : energy r T ≤ ((T : ℝ)^2 + (r : ℝ)^2/4) / r := by
      rw [le_div_iff₀ hR, mul_comm]
      exact energy_le r T hr
    calc
      _ ≤ (((T : ℝ)^2 + (r : ℝ)^2/4) / r) * Real.sqrt r / (T : ℝ)^2 := by gcongr
      _ = _ := by
        field_simp
        rw [Real.sq_sqrt hR.le]
        ring

/-- XII15 Lemma C. The integer in hθ permits an arbitrary representative of the class. -/
theorem lemmaC (r T : ℕ) (hr : 0 < r) (ht : 0 < T)
    (a : ℤ) (ha : IsCoprime a (r : ℤ)) (θ β γ : ℝ)
    (hθ : ∃ n : ℤ, θ = (a : ℝ) / r + n) (z : ℤ) :
    ‖tent T z (fun x => ee (phase θ β γ x))‖ ≤ rho T r := by
  rw [tent_identity, norm_div, norm_pow, Complex.norm_natCast]
  simp_rw [phase_congr θ β γ a r hθ]
  exact (div_le_div_of_nonneg_right (unnormalised hr a ha β γ z T)
    (sq_nonneg _)).trans (normalise T r ht hr)

#print axioms rho_le
#print axioms lemmaC
end Lumen.Fejer
