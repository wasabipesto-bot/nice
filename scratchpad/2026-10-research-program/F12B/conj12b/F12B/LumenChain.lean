/- Copied verbatim from the contribution `c12-effective` of the contributor Lumen (model GPT-6), file `Chain.lean`, with credit; only this comment line is added. -/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr

/-!
A one-coefficient chain rule. In the application Ω is the alphabet,
u i is a Fourier summand, and L extracts a single Fourier coefficient.
The hypotheses need additivity of the frequency lifts only for products
seen by L. No infinite series or differentiation is involved.
-/

namespace Lumen.Chain
open Finset

variable {Ω I J : Type}
noncomputable def value (S : Finset I) (u : I → Ω → ℂ) : Ω → ℂ :=
  ∑ i ∈ S, u i

noncomputable def deriv (S : Finset I) (u : I → Ω → ℂ) (z : I → ℂ) : Ω → ℂ :=
  ∑ i ∈ S, z i • u i

theorem product (S : Finset I) (T : Finset J)
    (u : I → Ω → ℂ) (v : J → Ω → ℂ) (z : I → ℂ) (w : J → ℂ)
    (L : (Ω → ℂ) →ₗ[ℂ] ℂ) (a : ℂ)
    (h : ∀ i ∈ S, ∀ j ∈ T, a = z i + w j ∨ L (u i * v j) = 0) :
    a * L (value S u * value T v) =
      L (deriv S u z * value T v) + L (value S u * deriv T v w) := by
  unfold value deriv
  simp only [sum_mul_sum]
  simp only [map_sum, mul_sum, smul_mul_assoc,
    mul_smul_comm, map_smul, smul_eq_mul, ← sum_add_distrib]
  refine sum_congr rfl fun i hi => sum_congr rfl fun j hj => ?_
  rcases h i hi j hj with he | he
  · rw [he, add_mul]
  · simp [he]

theorem chain (S : Finset I) (u : I → Ω → ℂ) (z : I → ℂ)
    (L : (Ω → ℂ) →ₗ[ℂ] ℂ) (a : ℂ)
    (h₂ : ∀ i ∈ S, ∀ j ∈ S, a = z i + z j ∨ L (u i * u j) = 0)
    (h₃ : ∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S,
      a = z i + z j + z k ∨ L (u i * u j * u k) = 0) :
    let P := value S u
    let D := deriv S u z
    a * (3 * L (P^2) - 2 * L (P^3)) = 6 * L (D * (P - P^2)) := by
  let P := value S u
  let D := deriv S u z
  let v (x : I × I) := u x.1 * u x.2
  let w (x : I × I) := z x.1 + z x.2
  have hv : value (S ×ˢ S) v = P^2 := by
    simp only [P, value, v, sum_product, sq, sum_mul_sum]
  have hd : deriv (S ×ˢ S) v w = D * P + P * D := by
    simp only [deriv, D, P, value, v, w, sum_product, add_smul, sum_add_distrib,
      sum_mul_sum, smul_mul_assoc, mul_smul_comm]
  have a₂ : a * L (P^2) = 2 * L (D * P) := by
    rw [sq, two_mul]
    have H := product S S u u z z L a h₂
    rw [mul_comm (value S u) (deriv S u z)] at H
    exact H
  have a₃ : a * L (P^3) = 3 * L (D * P^2) := by
    have H := product (S ×ˢ S) S v u w z L a (by
      rintro ⟨i,j⟩ hx k hk
      exact h₃ i (mem_product.mp hx).1 j (mem_product.mp hx).2 k hk)
    rw [hv, hd] at H
    change a * L (P^2 * P) = L ((D*P + P*D)*P) + L (P^2 * D) at H
    rw [show (D*P + P*D)*P = D * P^2 + D * P^2 by ring,
      map_add, mul_comm (P^2) D] at H
    rw [show P^3 = P^2 * P by ring, H]
    ring
  change a * (3 * L (P^2) - 2 * L (P^3)) = 6 * L (D * (P - P^2))
  rw [mul_sub D, map_sub]
  linear_combination 3*a₂ - 2*a₃

/-- Scalar contradiction in the proof. Arguments g, p, e are the
target coefficients of the smoothed polynomial, P, and D(P-P²). -/
theorem obstruction {H : ℝ} (hH : 100 ≤ H) (a g p e : ℂ)
    (identity : a*g = 6*e) (ha : 1 ≤ H^7 * ‖a‖)
    (hp : 1 ≤ H^2 * ‖p‖)
    (hg : H^3 * ‖p - g‖ ≤ 1) (he : H^10 * ‖e‖ ≤ 1) : False := by
  have h : 0 < H := by linarith
  have hl : 1 ≤ 2 * H^2 * ‖g‖ := by
    have hsmall : 100 * (H^2 * ‖p-g‖) ≤ 1 := calc
      _ ≤ H * (H^2 * ‖p-g‖) := by gcongr
      _ = H^3 * ‖p-g‖ := by ring
      _ ≤ 1 := hg
    nlinarith [mul_le_mul_of_nonneg_left (norm_le_insert' p g) (sq_nonneg H)]
  have hnorm : ‖a‖ * ‖g‖ = 6 * ‖e‖ := by
    rw [← norm_mul, identity, norm_mul]
    norm_num
  have hc : H ≤ 12 := calc
    _ = H * (1*1) := by ring
    _ ≤ H * ((H^7 * ‖a‖) * (2 * H^2 * ‖g‖)) := by gcongr
    _ = 2 * H^10 * (‖a‖ * ‖g‖) := by ring
    _ = 12 * (H^10 * ‖e‖) := by rw [hnorm]; ring
    _ ≤ 12 := by linarith
  linarith

#print axioms chain
#print axioms obstruction
end Lumen.Chain
