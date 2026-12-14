import F12.Trig
import F12.Expsum
import F12.Split

/-!
# The resonant certificate at a prime modulus (BLUEPRINT-F12 §3.6; XII7 Theorem 1 with `G = 1`,
Corollary P1; XII5 Lemmas 5, 6)

Data: index sets `I, J` (the two half-samples), integers `α i`, `β j` in `[0, b)`, injective on
`I` resp. `J`; square digits `Y i j ≡ A + α i - β j (mod b)`; the cube window
`k₀ + k' - k''`, `k', k'' < T`.  If no cube digit of the window equals a `Y i j`, the three resonant
frequencies must carry the mass.
-/

namespace F12

open Finset WeylTop

/-- the mass lemma (XII5 Lemma 5): `Σ_{h=1}^{2b-2} c_h |Σ_{i∈I} e(-h α_i / b)|² ≤ |I|/2` -/
theorem mass {b : ℕ} (hb : 2 ≤ b) (I : Finset ℕ) (α : ℕ → ℕ)
    (hα : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hα' : ∀ i ∈ I, α i < b) :
    ∑ h ∈ Icc 1 (2 * b - 2), ct b h * ‖∑ i ∈ I, ee (-((h : ℝ) * (α i : ℝ) / b))‖ ^ 2
      ≤ (I.card : ℝ) / 2 := by
  sorry

/-- the rectangle sum factorises in modulus -/
theorem Vs_norm {b : ℕ} (hb : 2 ≤ b) (I J : Finset ℕ) (α β : ℕ → ℕ) (A : ℤ) (Y : ℕ → ℕ → ℕ)
    (hY : ∀ i ∈ I, ∀ j ∈ J, (b : ℤ) ∣ (Y i j : ℤ) - (A + α i - β j)) (h : ℕ) :
    ‖∑ i ∈ I, ∑ j ∈ J, ee (-((h : ℝ) * (Y i j : ℝ) / b))‖
      = ‖∑ i ∈ I, ee (-((h : ℝ) * (α i : ℝ) / b))‖ * ‖∑ j ∈ J, ee (-((h : ℝ) * (β j : ℝ) / b))‖ := by
  sorry

/-- expansion of the averaged minorant into frequencies -/
theorem psi_expand {b x T : ℕ} (hb : 2 ≤ b) (I J : Finset ℕ) (Y : ℕ → ℕ → ℕ) (k₀ : ℤ) :
    ∑ i ∈ I, ∑ j ∈ J, ∑ k' ∈ range T, ∑ k'' ∈ range T,
        Psi b (phase (b - 1) x (k₀ + k' - k'') - ((Y i j : ℝ) + 1 / 2) / b)
      = ct b 0 * (I.card * J.card * (T : ℝ) ^ 2)
        + 2 * ∑ h ∈ Icc 1 (2 * b - 2), ct b h *
            (ee (-((h : ℝ) / (2 * b))) * (∑ i ∈ I, ∑ j ∈ J, ee (-((h : ℝ) * (Y i j : ℝ) / b)))
              * ∑ k' ∈ range T, ∑ k'' ∈ range T, ee ((h : ℝ) * phase (b - 1) x (k₀ + k' - k''))).re := by
  sorry

/-- **The certificate** (XII7 Corollary P1 before division). -/
theorem cert {b x T : ℕ} (hb : 4 ≤ b) (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x)
    (hT : T ≤ b - 1)
    (I J : Finset ℕ) (α β : ℕ → ℕ)
    (hα : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hα' : ∀ i ∈ I, α i < b)
    (hβ : ∀ j ∈ J, ∀ j' ∈ J, β j = β j' → j = j') (hβ' : ∀ j ∈ J, β j < b)
    (A : ℤ) (Y : ℕ → ℕ → ℕ)
    (hY : ∀ i ∈ I, ∀ j ∈ J, Y i j < b ∧ (b : ℤ) ∣ (Y i j : ℤ) - (A + α i - β j))
    (k₀ : ℤ)
    (hne : ∀ i ∈ I, ∀ j ∈ J, ∀ k' < T, ∀ k'' < T, cubeDig b x (k₀ + k' - k'') ≠ Y i j) :
    (I.card * J.card * (T : ℝ) ^ 2) / (2 * b)
      ≤ T * Real.sqrt ((b - 1 : ℕ) : ℝ) * ((I.card : ℝ) + J.card) / 2
        + 2 * (((b : ℝ) + 2) / (4 * (b : ℝ) ^ 2)) * ‖∑ i ∈ I, ee ((α i : ℝ) / b)‖
            * ‖∑ j ∈ J, ee ((β j : ℝ) / b)‖
            * ‖∑ k ∈ range T, ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2
        + 2 * ct b (2 * b - 2) * (I.card * J.card * (T : ℝ) ^ 2) := by
  sorry

end F12
