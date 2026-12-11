import WeylTop.Basic

/-!
# Lemma 1.3 (van der Corput's inequality) and Lemma 1.4 (differencing); the linear case
-/

open Finset

namespace WeylTop

/-- `‖Σ x_m‖² = Σ ‖x_m‖² + 2 Re Σ_{m < m'} x_{m'} conj(x_m)` -/
theorem norm_sq_sum_eq (x : ℕ → ℂ) (M : ℕ) :
    ‖∑ m ∈ range M, x m‖ ^ 2 = ∑ m ∈ range M, ‖x m‖ ^ 2 +
      2 * (∑ m' ∈ range M, ∑ m ∈ range m', x m' * (starRingEnd ℂ) (x m)).re := by
  sorry

/-- Reindexing the pairs `m < m'` by `h = m' − m`. -/
theorem sum_pairs_reindex (g : ℕ → ℕ → ℂ) (M : ℕ) :
    ∑ m' ∈ range M, ∑ m ∈ range m', g m m' = ∑ h ∈ Ico 1 M, ∑ m ∈ range (M - h), g m (m + h) := by
  sorry

/-- Lemma 1.3 (van der Corput): `|S|² ≤ M + 2 Σ_{h=1}^{M−1} |S_h|`. -/
theorem van_der_corput (P : ℕ → ℝ) (M : ℕ) :
    ‖∑ m ∈ range M, ee (P m)‖ ^ 2 ≤
      M + 2 * ∑ h ∈ Ico 1 M, ‖∑ m ∈ range (M - h), ee (P (m + h) - P m)‖ := by
  sorry

/-- Lemma 1.4 (differencing), for a polynomial of degree `≤ d + 1`: `P(x + t) − P(x)` is a polynomial
of degree `≤ d` with coefficient `(d + 1)γ_{d+1}t` at `x^d`. -/
theorem differencing (d : ℕ) (γ : ℕ → ℝ) (t : ℝ) :
    ∃ γ' : ℕ → ℝ, γ' d = (d + 1) * γ (d + 1) * t ∧ ∀ x : ℝ,
      (∑ i ∈ range (d + 2), γ i * (x + t) ^ i) - ∑ i ∈ range (d + 2), γ i * x ^ i =
        ∑ i ∈ range (d + 1), γ' i * x ^ i := by
  sorry

/-- The linear sum (§1.1, `d = 1`): `|Σ_{m<M} e(γ₀ + γ₁m)| · ‖γ₁‖ ≤ 1/2`. -/
theorem linear_sum_bound (γ₀ γ₁ : ℝ) (M : ℕ) :
    ‖∑ m ∈ range M, ee (γ₀ + γ₁ * m)‖ * distInt γ₁ ≤ 1 / 2 := by
  sorry

end WeylTop
