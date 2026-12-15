import F12C.Freq

/-! Interface probes for the tightening step of `freq_lf` (BLUEPRINT-F12C §4): the two F12B lemmas are
used at shifted parameters.  Both examples are proved. -/

namespace Probe12c3

open Finset WeylTop F12B

/-- `F12B.fq_align` with its `G := 32·G·A³` and its `A := 1` -/
example {m : ℕ} {X p e₀ q τ : ℤ} {G A K : ℕ}
    (he : (m : ℤ) ∣ 2 * p * X - e₀) (heG : |e₀| ≤ 32 * G * A ^ 3) (hpG : |p| ≤ 16 * G * A ^ 3)
    (hq : 1 ≤ q) (hqK : q ≤ K) (hτK : |τ| ≤ K) (hdiv : (m : ℤ) ∣ q * X - τ)
    (hKbig : 160 * K * G * A ^ 3 < m) : q * e₀ = 2 * p * τ := by
  have hnn : (0 : ℤ) ≤ (G : ℤ) * (A : ℤ) ^ 3 := by positivity
  refine fq_align (G := 32 * G * A ^ 3) (A := 1) le_rfl he ?_ ?_ hq hqK hτK hdiv ?_
  · push_cast
    linarith
  · push_cast
    linarith
  · calc 5 * K * (32 * G * A ^ 3) * 1 ^ 5 = 160 * K * G * A ^ 3 := by ring
      _ < m := hKbig

/-- `F12B.bin_weyl` at `A' = 4A`, from the minimality of the order `d₁ ≥ 16A²` -/
example {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (A : ℕ) (hA : 1 ≤ A) (ν : ℤ)
    (d₁ : ℕ) (hmin : ∀ d : ℕ, 1 ≤ d → d < d₁ → ¬ (m : ℤ) ∣ (d : ℤ) * ν * X)
    (hbig : 16 * A ^ 2 ≤ d₁) :
    ‖∑ i ∈ range N, ee ((ν : ℝ) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)‖
      ≤ (m : ℝ) / ((4 * A : ℕ) : ℝ) + (((4 * A : ℕ) : ℝ)) ^ 2 := by
  refine bin_weyl hm X U α β k₁ N hN (4 * A) (by omega) ν ?_
  intro d hd0 hdA hdv
  have h1 : ((d.natAbs : ℕ) : ℤ) = |d| := Int.natCast_natAbs d
  apply hmin d.natAbs
  · have : (0 : ℤ) < ((d.natAbs : ℕ) : ℤ) := by rw [h1]; exact hd0
    exact_mod_cast this
  · have : ((d.natAbs : ℕ) : ℤ) < ((d₁ : ℕ) : ℤ) := by
      rw [h1]
      calc |d| < ((4 * A : ℕ) : ℤ) ^ 2 := hdA
        _ = ((16 * A ^ 2 : ℕ) : ℤ) := by push_cast; ring
        _ ≤ (d₁ : ℤ) := by exact_mod_cast hbig
    exact_mod_cast this
  · rw [h1]
    rcases abs_choice d with h | h
    · rw [h]; exact hdv
    · rw [h]
      have e : -d * ν * X = -(d * ν * X) := by ring
      rw [e]; exact (dvd_neg).mpr hdv

end Probe12c3
