import F12B.Defs

/-!
# F12B.Fourier: finite Fourier analysis on `ℤ/b` with signed residues (BLUEPRINT-F12B §5.1)
-/

namespace F12B

open Finset WeylTop

theorem sres_card (M : ℕ) : (sres M).card = M := by
  sorry

theorem sres_abs {M : ℕ} {j : ℤ} (hj : j ∈ sres M) : 2 * |j| ≤ M := by
  sorry

theorem zero_mem_sres {M : ℕ} (hM : 0 < M) : (0 : ℤ) ∈ sres M := by
  sorry

/-- two signed residues congruent modulo `M` are equal -/
theorem sres_inj {M : ℕ} {i j : ℤ} (hi : i ∈ sres M) (hj : j ∈ sres M) (h : (M : ℤ) ∣ i - j) :
    i = j := by
  sorry

/-- a sum of an `M`-periodic function over the signed residues is the sum over `0, …, M-1` -/
theorem sum_sres_eq_range {M : ℕ} (hM : 0 < M) (F : ℤ → ℂ) (hF : ∀ x, F (x + M) = F x) :
    ∑ j ∈ sres M, F j = ∑ k ∈ range M, F (k : ℤ) := by
  sorry

/-- orthogonality over the signed residues -/
theorem orth_sres {M : ℕ} (hM : 0 < M) (n : ℤ) :
    ∑ j ∈ sres M, ee ((n : ℝ) * j / M) = if (M : ℤ) ∣ n then (M : ℂ) else 0 := by
  sorry

theorem esum_add_period {b : ℕ} (hb : 0 < b) (N : ℕ) (lab : ℕ → ℕ) (h : ℤ) :
    esum b N lab (h + b) = esum b N lab h := by
  sorry

theorem norm_esum_le (b N : ℕ) (lab : ℕ → ℕ) (h : ℤ) : ‖esum b N lab h‖ ≤ N := by
  sorry

theorem norm_fsum_le (b : ℕ) (S : Finset ℕ) (h : ℤ) : ‖fsum b S h‖ ≤ S.card := by
  sorry

/-- Parseval for two families of labels: the number of coincidences -/
theorem cross_count {b : ℕ} (hb : 0 < b) (N₁ N₂ : ℕ) (lab₁ lab₂ : ℕ → ℕ)
    (h₁ : ∀ i < N₁, lab₁ i < b) (h₂ : ∀ i < N₂, lab₂ i < b) :
    ∑ h ∈ sres b, esum b N₁ lab₁ h * (starRingEnd ℂ) (esum b N₂ lab₂ h)
      = (b : ℂ) * (((range N₁ ×ˢ range N₂).filter (fun p => lab₁ p.1 = lab₂ p.2)).card : ℂ) := by
  sorry

/-- **Forcing** (PROOF §3, "Forcing a small remainder"): two families without a common label -/
theorem forcing {b : ℕ} (hb : 0 < b) (N₁ N₂ : ℕ) (lab₁ lab₂ : ℕ → ℕ)
    (h₁ : ∀ i < N₁, lab₁ i < b) (h₂ : ∀ i < N₂, lab₂ i < b)
    (hdisj : ∀ i < N₁, ∀ i' < N₂, lab₁ i ≠ lab₂ i') :
    (N₁ : ℝ) * N₂ ≤ ∑ h ∈ (sres b).erase 0, ‖esum b N₁ lab₁ h‖ * ‖esum b N₂ lab₂ h‖ := by
  sorry

/-- Parseval for a set of labels -/
theorem parseval_fsum {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (hS : S ⊆ range b) :
    ∑ h ∈ sres b, ‖fsum b S h‖ ^ 2 = (b : ℝ) * S.card := by
  sorry

/-- Fourier inversion for the indicator of a set of labels -/
theorem inversion_fsum {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (hS : S ⊆ range b) (d : Fin b) :
    ∑ h ∈ sres b, ((1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b S h)) * chi b h d
      = if (d : ℕ) ∈ S then 1 else 0 := by
  sorry

theorem chi_mul (b : ℕ) (h h' : ℤ) : chi b h * chi b h' = chi b (h + h') := by
  sorry

theorem coef_apply (b : ℕ) (h : ℤ) (g : Fin b → ℂ) :
    coef b h g = (1 / (b : ℂ)) * ∑ d : Fin b, g d * (starRingEnd ℂ) (chi b h d) := by
  sorry

theorem coef_chi {b : ℕ} (hb : 0 < b) (h h' : ℤ) :
    coef b h (chi b h') = if (b : ℤ) ∣ h' - h then 1 else 0 := by
  sorry

/-- Cauchy–Schwarz for one coefficient -/
theorem coef_norm_sq_le {b : ℕ} (hb : 0 < b) (h : ℤ) (g : Fin b → ℂ) :
    ‖coef b h g‖ ^ 2 ≤ (1 / (b : ℝ)) * ∑ d : Fin b, ‖g d‖ ^ 2 := by
  sorry

/-- Cauchy–Schwarz for the coefficient of a product -/
theorem coef_mul_norm_sq_le {b : ℕ} (hb : 0 < b) (h : ℤ) (g g' : Fin b → ℂ) :
    ‖coef b h (g * g')‖ ^ 2
      ≤ ((1 / (b : ℝ)) * ∑ d : Fin b, ‖g d‖ ^ 2) * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖g' d‖ ^ 2) := by
  sorry

/-- Parseval for a trigonometric polynomial with frequencies in distinct classes -/
theorem l2_of_coeffs {b : ℕ} (hb : 0 < b) (S : Finset ℤ) (hS : S ⊆ sres b) (a : ℤ → ℂ) :
    (1 / (b : ℝ)) * ∑ d : Fin b, ‖(∑ h ∈ S, a h • chi b h) d‖ ^ 2 = ∑ h ∈ S, ‖a h‖ ^ 2 := by
  sorry

end F12B
