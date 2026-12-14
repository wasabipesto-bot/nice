import F12B.Freq
import F12B.LumenChain
import F12B.LumenLift

/-!
# F12B.Binary: the binary obstruction (PROOF §4; CHECK-B "Binary obstruction"; CHECK-C §1(h), §2 "§4")

A set `Sf` of labels (a 0/1-valued function on the alphabet) of mean in `[1/20, 19/20]`, of small
ℓ¹ Fourier norm, which is a sum of at most 16 quadratic blocks with small relations and a small
error, does not exist.
-/

namespace F12B

open Finset WeylTop

/-- the hypotheses of the binary obstruction (PROOF §4, conditions 1–3), at height `H` -/
structure BinData (m H : ℕ) (Sf R : Finset ℕ) {ι : Type} (Q : Finset ι)
    (X U α β : ι → ℤ) (k₁ N : ι → ℕ) : Prop where
  hm : 2 ≤ m
  hH : 1536 * LL m ≤ H
  hHm : H ^ 401 ≤ m
  hSf : Sf ⊆ range (m + 1)
  hR : R ⊆ range (m + 1)
  hmean : m + 1 ≤ 20 * Sf.card ∧ 20 * Sf.card ≤ 19 * (m + 1)
  hW : ∑ h ∈ sres (m + 1), ‖fsum (m + 1) Sf h‖ ≤ (H : ℝ) * (m + 1)
  hRc : 2 * R.card * H ^ 35 ≤ m + 1
  hQ : Q.card ≤ 16
  hN : ∀ i ∈ Q, N i ≤ m
  hG : ∀ i ∈ Q, Int.gcd (X i) m ≤ H
  hrel : ∀ i ∈ Q, ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ H ^ 7 ∧ τ ≠ 0 ∧ |τ| ≤ H ^ 7 ∧ (m : ℤ) ∣ q * X i - τ
  hdec : ∀ h : ℤ, fsum (m + 1) Sf h
      = ∑ i ∈ Q, qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h + fsum (m + 1) R h

/-- Parseval gives a large non-constant mode (PROOF §4, "There is h₀ ≠ 0 …") -/
theorem big_mode {b : ℕ} (hb : 0 < b) (H : ℕ) (hH : 1 ≤ H) (Sf : Finset ℕ) (hSf : Sf ⊆ range b)
    (hmean : b ≤ 20 * Sf.card ∧ 20 * Sf.card ≤ 19 * b)
    (hW : ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (H : ℝ) * b) :
    ∃ h₀ ∈ sres b, h₀ ≠ 0 ∧ (b : ℝ) ≤ 32 * H * ‖fsum b Sf h₀‖ := by
  sorry

/-- a significant mode is carried by one block (CHECK-B G5, CHECK-C G9) -/
theorem block_of_mode {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) (h : ℤ)
    (hbig : ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖) :
    ∃ i ∈ Q, ‖fsum (m + 1) Sf h‖ ≤ 32 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
  sorry

/-- the lift of a significant mode, at the fine cutoff `H^(-35)` (PROOF (4)) -/
theorem lift_fine {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ H ^ 73 ∧ p ≠ 0 ∧ |p| ≤ 2 * H ^ 181 ∧ Lumen.Lift.Rep m h p r ∧
      (p : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (H : ℝ) ^ 7 * (r : ℝ) ^ 2 * (m + 1) := by
  sorry

/-- the lift of a large mode, at the coarse cutoff `1/(32H)` (PROOF (5)) -/
theorem lift_coarse {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * H * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ H ^ 7 ∧ p ≠ 0 ∧ |p| ≤ 2 * H ^ 16 ∧ Lumen.Lift.Rep m h p r := by
  sorry

/-- the lifts as one function: a rational `z h` for every significant mode, zero at `0`, additive
on every relation of length at most three that ends at a significant mode, of small height at `h₀`
(PROOF §4, (4), (5) and "For a relation i + j + k = h …") -/
theorem lifts_exist {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres (m + 1) ∧
      ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖)
    (h₀ : ℤ) (hh₀ : h₀ ∈ sres (m + 1)) (h₀0 : h₀ ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * H * ‖fsum (m + 1) Sf h₀‖) :
    ∃ z : ℤ → ℚ, z 0 = 0 ∧
      (∀ h ∈ S, ((z h : ℚ) : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (H : ℝ) ^ 7 * (m + 1)) ∧
      (∀ i ∈ S, ∀ j ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j - h₀ → z h₀ = z i + z j) ∧
      (∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j + k - h₀ → z h₀ = z i + z j + z k) ∧
      1 ≤ (H : ℝ) ^ 7 * |((z h₀ : ℚ) : ℝ)| := by
  sorry

/-- the chain rule at one coefficient, for a trigonometric polynomial on `ℤ/b`
(PROOF (6); from `Lumen.Chain.chain`) -/
theorem chain_fourier {b : ℕ} (hb : 0 < b) (S : Finset ℤ) (a z : ℤ → ℂ) (h₀ : ℤ)
    (hadd2 : ∀ i ∈ S, ∀ j ∈ S, (b : ℤ) ∣ i + j - h₀ → z h₀ = z i + z j)
    (hadd3 : ∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, (b : ℤ) ∣ i + j + k - h₀ → z h₀ = z i + z j + z k) :
    z h₀ * (3 * coef b h₀ ((∑ h ∈ S, a h • chi b h) ^ 2)
        - 2 * coef b h₀ ((∑ h ∈ S, a h • chi b h) ^ 3))
      = 6 * coef b h₀ ((∑ h ∈ S, (z h * a h) • chi b h)
          * ((∑ h ∈ S, a h • chi b h) - (∑ h ∈ S, a h • chi b h) ^ 2)) := by
  sorry

/-- the smoothed function is almost idempotent (PROOF §4, "Since f² = f …") -/
theorem smooth_idem {b : ℕ} (hb : 0 < b) (H : ℕ) (hH : 4 ≤ H) (Sf : Finset ℕ) (hSf : Sf ⊆ range b)
    (hW : ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (H : ℝ) * b)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres b ∧ (b : ℝ) ≤ (H : ℝ) ^ 35 * ‖fsum b Sf h‖)
    (P : Fin b → ℂ)
    (hP : P = ∑ h ∈ S, ((1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b Sf h)) • chi b h) :
    (∀ d, ‖P d‖ ≤ H) ∧
      (H : ℝ) ^ 31 * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2) ≤ 1 := by
  sorry

/-- **The binary obstruction** (PROOF §4, Lemma) -/
theorem binary_obstruction {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) : False := by
  sorry

end F12B
