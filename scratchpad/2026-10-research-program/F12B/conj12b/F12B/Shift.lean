import F12B.Fourier

/-!
# F12B.Shift: the shift bound for a quadratic phase with an exact rational second difference
(PROOF §3.1 "For completeness, shift the interval …"; CHECK-A GAP 2, CHECK-B G2, CHECK-C §1(a))
-/

namespace F12B

open Finset WeylTop

/-- orthogonality of two shifts over a full period -/
theorem shift_orth {m : ℕ} (hm : 0 < m) (t : ℤ) (β γ : ℝ) (k₁ i i' : ℕ)
    (hd : ¬ (m : ℤ) ∣ t * ((i : ℤ) - i')) :
    ∑ k ∈ range m,
        ee ((t : ℝ) * (((k₁ + k + i).choose 2 : ℕ) : ℝ) / m + β * ((k₁ + k + i : ℕ) : ℝ) + γ)
          * (starRingEnd ℂ)
            (ee ((t : ℝ) * (((k₁ + k + i').choose 2 : ℕ) : ℝ) / m + β * ((k₁ + k + i' : ℕ) : ℝ) + γ))
      = 0 := by
  sorry

/-- **the shift bound**: if `e(t/m)` has order at least `H` and `N ≤ m`, then
`H |Σ_{k<N} e(t C(k₁+k, 2)/m + β (k₁+k) + γ)| ≤ √(N m H) + H²` -/
theorem shift_bound {m : ℕ} (hm : 0 < m) (t : ℤ) (H N : ℕ) (hH : 1 ≤ H) (hN : N ≤ m)
    (hord : ∀ d : ℤ, 0 < |d| → |d| < H → ¬ (m : ℤ) ∣ t * d) (β γ : ℝ) (k₁ : ℕ) :
    (H : ℝ) * ‖∑ i ∈ range N,
        ee ((t : ℝ) * (((k₁ + i).choose 2 : ℕ) : ℝ) / m + β * ((k₁ + i : ℕ) : ℝ) + γ)‖
      ≤ Real.sqrt (N * m * H) + (H : ℝ) ^ 2 := by
  sorry

end F12B
