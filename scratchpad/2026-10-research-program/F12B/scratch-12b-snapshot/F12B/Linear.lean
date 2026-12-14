import F12B.Bins

/-!
# F12B.Linear: the ℓ¹ estimate for a linear block (PROOF §2 "Linear estimate"; CHECK-A GAP 1)
-/

namespace F12B

open Finset WeylTop

theorem linLab_lt {m : ℕ} (hm : 1 ≤ m) (B s y₀ i : ℕ) : linLab m B s y₀ i < m + 1 := by
  sorry

/-- the labels of a linear block have the period `m / gcd(s, m)` -/
theorem linLab_period {m : ℕ} (hm : 1 ≤ m) (B s y₀ i : ℕ) :
    linLab m B s y₀ (i + m / Nat.gcd s m) = linLab m B s y₀ i := by
  sorry

/-- distinct labels outside at most two exceptional indices bound the length by the period + 2 -/
theorem linLab_card {m : ℕ} (hm : 1 ≤ m) (B s y₀ N : ℕ) (Z : Finset ℕ) (hZ : Z.card ≤ 2)
    (hinj : ∀ i < N, ∀ i' < N, i ∉ Z → i' ∉ Z → i ≠ i' →
      linLab m B s y₀ i ≠ linLab m B s y₀ i') :
    N ≤ m / Nat.gcd s m + 2 := by
  sorry

/-- `Σ_{l=1}^{M-1} 1/(2‖l/M‖) ≤ M Λ(M)` -/
theorem sum_inv_distInt {M : ℕ} (hM : 1 ≤ M) :
    ∑ l ∈ Icc 1 (M - 1), 1 / (2 * distInt ((l : ℝ) / M)) ≤ M * LL M := by
  sorry

/-- the geometric sums of a progression of step `s`, summed over all frequencies of `ℤ/m` -/
theorem sum_geom_full {m : ℕ} (hm : 1 ≤ m) (s N : ℕ) (γ : ℕ → ℝ) :
    ∑ l ∈ range m, ‖∑ i ∈ range N, ee (γ l + (l : ℝ) * s * i / m)‖
      ≤ N * Nat.gcd s m + m * LL m := by
  sorry

/-- **the linear estimate**: the unnormalised ℓ¹ norm of the Fourier transform of a linear block
whose length is at most three periods is at most `64 Λ² b` -/
theorem linear_estimate {m : ℕ} (hm : 2 ≤ m) (B s y₀ N : ℕ) (hN : N * Nat.gcd s m ≤ 3 * m) :
    ∑ h ∈ sres (m + 1), ‖esum (m + 1) N (linLab m B s y₀) h‖
      ≤ 64 * (LL m : ℝ) ^ 2 * (m + 1) := by
  sorry

end F12B
