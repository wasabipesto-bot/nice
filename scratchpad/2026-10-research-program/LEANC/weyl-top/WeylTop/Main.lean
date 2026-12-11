import WeylTop.Expo
import WeylTop.Vinogradov
import WeylTop.VanDerCorput

/-!
# Theorem A (PROOF.md §0.2, §1.1)
-/

open Finset

namespace WeylTop

/-- the Weyl sum `Σ_{0 ≤ m < M} e(Σ_{i ≤ d} γ_i m^i)` -/
noncomputable def weyl (d : ℕ) (γ : ℕ → ℝ) (M : ℕ) : ℂ :=
  ∑ m ∈ range M, ee (∑ i ∈ range (d + 1), γ i * (m : ℝ) ^ i)

/-- the conclusion of Theorem A for degree `d` with exponents `(a, e, c, f)` -/
def InvTop (d a e c f : ℕ) : Prop :=
  ∀ (γ : ℕ → ℝ) (M : ℕ), 1 ≤ M → ∀ δ : ℝ, 0 < δ → δ ≤ 1 → δ * M ≤ ‖weyl d γ M‖ →
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ a * δ⁻¹ ^ e ∧
      distInt (Q * γ d) ≤ 2 ^ c * δ⁻¹ ^ f * ((M : ℝ)⁻¹) ^ d

/-- §1.1, `d = 1`. -/
theorem invTop_one : InvTop 1 0 0 0 1 := by
  sorry

/-- §1.1, small `M`: Lemma 1.1 alone gives the conclusion when `M^D ≤ 2^(a'+c') δ^-(e'+f')`. -/
theorem small_case (D a' e' c' f' : ℕ) (γD : ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ)
    (hδ1 : δ ≤ 1) (hsmall : (M : ℝ) ^ D ≤ 2 ^ (a' + c') * δ⁻¹ ^ (e' + f')) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ a' * δ⁻¹ ^ e' ∧
      distInt (Q * γD) ≤ 2 ^ c' * δ⁻¹ ^ f' * ((M : ℝ)⁻¹) ^ D := by
  sorry

/-- §1.1, main case (`M ≥ X₁`, `M^(d−1) ≥ X₂^(d−1)`), for the degree `d = k + 2`, from Theorem A in
degree `k + 1` with exponents `(a, e, c, f)`, `f ≥ k + 1`. -/
theorem main_case (k a e c f : ℕ) (hf : k + 1 ≤ f) (ih : InvTop (k + 1) a e c f)
    (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * M ≤ ‖weyl (k + 2) γ M‖)
    (hX1 : 2 ^ (2 * a + 6 * e + 11) * δ⁻¹ ^ (4 * e + 4) ≤ (M : ℝ))
    (hX2 : 2 ^ (a + 3 * e + c + 3 * f + 6) * δ⁻¹ ^ (2 * e + 2 * f + 2) ≤ (M : ℝ) ^ (k + 1)) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ (k + 2) * (2 ^ (2 * a + 6 * e + 5) * δ⁻¹ ^ (4 * e + 2)) ∧
      distInt (Q * γ (k + 2)) ≤
        2 ^ (2 * a + 6 * e + 3 * f + c + 11) * δ⁻¹ ^ (2 * f + 4 * e + 4) * ((M : ℝ)⁻¹) ^ (k + 2) := by
  sorry

/-- The induction step of §1.1. -/
theorem invTop_step (k : ℕ)
    (ih : InvTop (k + 1) (expA (k + 1)) (expE (k + 1)) (expC (k + 1)) (expF (k + 1))) :
    InvTop (k + 2) (expA (k + 2)) (expE (k + 2)) (expC (k + 2)) (expF (k + 2)) := by
  sorry

theorem invTop (d : ℕ) (hd : 1 ≤ d) : InvTop d (expA d) (expE d) (expC d) (expF d) := by
  obtain ⟨k, rfl⟩ : ∃ k, d = k + 1 := ⟨d - 1, by omega⟩
  induction k with
  | zero => exact invTop_one
  | succ k ih => exact invTop_step k (ih (by omega))

/-- **Theorem A.** Let `d ≥ 1`, `P(m) = Σ_{i ≤ d} γ_i m^i` real (`γ_d = 0` allowed), `M ≥ 1`,
`0 < δ ≤ 1`. If `|Σ_{0≤m<M} e(P(m))| ≥ δM`, then some integer `1 ≤ Q ≤ 2^(a_d) δ^(−e_d)` has
`‖Qγ_d‖ ≤ 2^(c_d) δ^(−f_d) M^(−d)`. -/
theorem top_coefficient_inverse (d : ℕ) (hd : 1 ≤ d) (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M)
    (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (h : δ * M ≤ ‖∑ m ∈ Finset.range M,
           Complex.exp (2 * Real.pi * Complex.I *
             ((∑ i ∈ Finset.range (d + 1), γ i * (m : ℝ) ^ i : ℝ) : ℂ))‖) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ (expA d) * δ⁻¹ ^ (expE d) ∧
      distInt (Q * γ d) ≤ 2 ^ (expC d) * δ⁻¹ ^ (expF d) * ((M : ℝ)⁻¹) ^ d :=
  invTop d hd γ M hM δ hδ hδ1 h

end WeylTop
