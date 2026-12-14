import F12B.Scale
import F12B.Fourier

/-!
# F12B.Bins: the exact expansion of a rounded phase (PROOF §3.1 "Binning"; CHECK-C §1(b), §2)
-/

namespace F12B

open Finset WeylTop

theorem binc_norm_le_one {M : ℕ} (hM : 0 < M) (y₀ : ℕ) (θ : ℝ) : ‖binc M y₀ θ‖ ≤ 1 := by
  sorry

/-- the geometric bound: `|c| ≤ 1 / (2 M ‖θ/M‖)` -/
theorem binc_norm_le {M : ℕ} (hM : 0 < M) (y₀ : ℕ) (θ : ℝ) :
    ‖binc M y₀ θ‖ * (2 * M * distInt (θ / M)) ≤ 1 := by
  sorry

theorem distInt_small {M : ℕ} (hM : 0 < M) {θ : ℝ} (hθ : 2 * |θ| ≤ M) :
    distInt (θ / M) = |θ| / M := by
  sorry

/-- the distance of `(j + κ)/M` to the integers for a signed residue `j ≠ 0` and `|κ| ≤ 1/2` -/
theorem distInt_bin {M : ℕ} (hM : 2 ≤ M) {j : ℤ} (hj : j ∈ sres M) (hj0 : j ≠ 0) {κ : ℝ}
    (hκ : |κ| ≤ 1 / 2) : (|(j : ℝ)| - 1 / 2) / M ≤ distInt (((j : ℝ) + κ) / M) := by
  sorry

/-- the envelope: `|c_j| ≤ 1/(2|j| - 1)` -/
theorem binc_env {M : ℕ} (hM : 2 ≤ M) (y₀ : ℕ) {j : ℤ} (hj : j ∈ sres M) (hj0 : j ≠ 0) {κ : ℝ}
    (hκ : |κ| ≤ 1 / 2) : ‖binc M y₀ ((j : ℝ) + κ)‖ * (2 * |(j : ℝ)| - 1) ≤ 1 := by
  sorry

/-- the absolute sum of the bin coefficients -/
theorem sum_binc_le {M : ℕ} (hM : 2 ≤ M) (y₀ : ℕ) {κ : ℝ} (hκ : |κ| ≤ 1 / 2) :
    ∑ j ∈ sres M, ‖binc M y₀ ((j : ℝ) + κ)‖ ≤ 2 * LL M := by
  sorry

/-- the finite Fourier expansion of `y ↦ e(-θ y / M) [y₀ ≤ y]` on `0 ≤ y < M` -/
theorem bin_expand {M : ℕ} (hM : 0 < M) (y₀ : ℕ) (θ : ℝ) (y : ℕ) (hy : y < M) :
    ∑ j ∈ sres M, binc M y₀ ((j : ℝ) + θ) * ee ((j : ℝ) * y / M)
      = if y₀ ≤ y then ee (-(θ * y / M)) else 0 := by
  sorry

/-- **the exact expansion of a digit** (PROOF §3.1, first display): for every integer `Y` and
frequency `h`, `e(h ⌊b (Y mod m^p)/m^p⌋ / b) = Σ_j c_j e((h + j b) Y / m^p)`, `b = m + 1` -/
theorem bdig_expand {m : ℕ} (hm : 2 ≤ m) (p : ℕ) (hp : 1 ≤ p) (h Y : ℤ) :
    ee ((h : ℝ) * (bdig (m + 1) p Y : ℝ) / ((m + 1 : ℕ) : ℝ))
      = ∑ j ∈ sres (m ^ p), binc (m ^ p) 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
          * ee (((h : ℝ) + j * ((m : ℝ) + 1)) * Y / ((m ^ p : ℕ) : ℝ)) := by
  sorry

/-- the expansion of the label of a linear block (PROOF §2 "Linear estimate", first display, with
the cut written as a second bin coefficient) -/
theorem linLab_expand {m : ℕ} (hm : 2 ≤ m) (B s y₀ : ℕ) (h : ℤ) (i : ℕ) :
    ee ((h : ℝ) * (linLab m B s y₀ i : ℝ) / ((m + 1 : ℕ) : ℝ))
      = ∑ j ∈ sres m, (binc m 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
            + (ee ((h : ℝ) / ((m : ℝ) + 1)) - 1) * binc m y₀ ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1)))
          * ee (((h : ℝ) + j) * ((B + s * i : ℕ) : ℝ) / m) := by
  sorry

end F12B
