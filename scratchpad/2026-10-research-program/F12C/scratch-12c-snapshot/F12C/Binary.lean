import F12C.Freq

/-!
# F12C.Binary: the binary obstruction with separate parameters (BLUEPRINT-F12C §5)

The proofs are those of `F12B/Binary.lean` with `H^35 → Θ`, `H → W` (norm) or `G` (gcd), `H^7 → K`,
and the size conditions `hfine`, `hadd` of `BinP` in place of `H^401 ≤ m`.  Reused unchanged from
F12B: `big_mode` (with `H := W`), `chain_fourier`, `bb_*`, `ba_*`, and all of `Fourier`.
-/

namespace F12C

open Finset WeylTop F12B

/-- a mode above the cut-off is carried by one block -/
theorem block_of_mode_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) (h : ℤ)
    (hbig : ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖) :
    ∃ i ∈ Q, ‖fsum (m + 1) Sf h‖ ≤ 32 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
  sorry

/-- the fine lift: `freq_lf` with `A = 32Θ` -/
theorem lift_fine_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ 16 * G * (32 * Θ) ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 16 * G * (32 * Θ) ^ 3 ∧
      Lumen.Lift.Rep m h p r ∧
      (p : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (K : ℝ) * (r : ℝ) ^ 2 * (m + 1) := by
  sorry

/-- the coarse lift: `freq_lf` with `A = 1024W` -/
theorem lift_coarse_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * W * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ 16 * G * (1024 * W) ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 16 * G * (1024 * W) ^ 3 ∧
      Lumen.Lift.Rep m h p r := by
  sorry

/-- the lifts of all significant modes, with exact additivity and a lower bound at `h₀` -/
theorem lifts_exist_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres (m + 1) ∧
      ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖)
    (h₀ : ℤ) (hh₀ : h₀ ∈ sres (m + 1)) (h₀0 : h₀ ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * W * ‖fsum (m + 1) Sf h₀‖) :
    ∃ z : ℤ → ℚ, z 0 = 0 ∧
      (∀ h ∈ S, ((z h : ℚ) : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (K : ℝ) * (m + 1)) ∧
      (∀ i ∈ S, ∀ j ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j - h₀ → z h₀ = z i + z j) ∧
      (∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j + k - h₀ → z h₀ = z i + z j + z k) ∧
      1 ≤ (2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2 * |((z h₀ : ℚ) : ℝ)| := by
  sorry

/-- the smoothed indicator: bounded by `W`, and idempotent up to `(W+2)²·W/Θ` in mean square -/
theorem smooth_idem_p {b : ℕ} (hb : 0 < b) (W Θ : ℕ) (hW2 : 2 ≤ W) (hΘ : 1 ≤ Θ) (Sf : Finset ℕ)
    (hSf : Sf ⊆ range b)
    (hW : ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (W : ℝ) * b)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres b ∧ (b : ℝ) ≤ (Θ : ℝ) * ‖fsum b Sf h‖)
    (P : Fin b → ℂ)
    (hP : P = ∑ h ∈ S, ((1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b Sf h)) • chi b h) :
    (∀ d, ‖P d‖ ≤ W) ∧
      (Θ : ℝ) * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2) ≤ ((W : ℝ) + 2) ^ 2 * W := by
  sorry

/-- the scalar contradiction of the chain rule, with two real parameters (proved) -/
theorem scalar_obstruction {a g p e : ℂ} {Rc Bm : ℝ} (hRc : 0 < Rc) (hBm : 0 < Bm)
    (identity : a * g = 6 * e) (ha : 1 ≤ Rc * ‖a‖) (hp : 1 ≤ Bm * ‖p‖)
    (hg : 2 * Bm * ‖p - g‖ ≤ 1) (he : 12 * Rc * Bm * ‖e‖ < 1) : False := by
  have h1 : ‖a‖ * ‖g‖ = 6 * ‖e‖ := by
    rw [← norm_mul, identity, norm_mul]
    simp
  have h2 : ‖p‖ ≤ ‖p - g‖ + ‖g‖ := by
    calc ‖p‖ = ‖(p - g) + g‖ := by rw [sub_add_cancel]
      _ ≤ ‖p - g‖ + ‖g‖ := norm_add_le _ _
  have h2' : Bm * ‖p‖ ≤ Bm * ‖p - g‖ + Bm * ‖g‖ := by
    have := mul_le_mul_of_nonneg_left h2 hBm.le
    linarith [mul_add Bm ‖p - g‖ ‖g‖]
  have h3 : 1 ≤ 2 * (Bm * ‖g‖) := by linarith
  have h4 : 1 ≤ (Rc * ‖a‖) * (2 * (Bm * ‖g‖)) := by
    calc (1 : ℝ) = 1 * 1 := by ring
      _ ≤ (Rc * ‖a‖) * (2 * (Bm * ‖g‖)) := mul_le_mul ha h3 (by norm_num) (by positivity)
  have h5 : (Rc * ‖a‖) * (2 * (Bm * ‖g‖)) = 12 * Rc * Bm * ‖e‖ := by
    calc (Rc * ‖a‖) * (2 * (Bm * ‖g‖)) = 2 * Rc * Bm * (‖a‖ * ‖g‖) := by ring
      _ = 12 * Rc * Bm * ‖e‖ := by rw [h1]; ring
  linarith

/-- **the binary obstruction** with separate parameters -/
theorem binary_obstruction_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) : False := by
  sorry

end F12C
