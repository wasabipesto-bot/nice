import F12B.Bins
import F12B.Linear
import F12B.Shift
import F12B.Tail
import F12B.Drift

/-!
# F12B.Freq: the Frequency lemma and the forcing of a relation (PROOF §3; CHECK-C §1(c)–(g))
-/

namespace F12B

open Finset WeylTop

theorem bdig_lt {b p : ℕ} (hb : 2 ≤ b) (hp : 1 ≤ p) (Y : ℤ) : bdig b p Y < b := by
  sorry

/-- the exponential sum of a quadratic block as a sum over the bins -/
theorem qsum_expand {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (h : ℤ) :
    qsum (m + 1) X U α β k₁ N h
      = ∑ j ∈ sres (m ^ 3), binc (m ^ 3) 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
          * ∑ i ∈ range N,
              ee (((h : ℝ) + j * ((m : ℝ) + 1)) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3) := by
  sorry

/-- a bin whose second difference has order at least `A²` is small -/
theorem bin_weyl {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (A : ℕ) (hA : 1 ≤ A)
    (ν : ℤ) (hord : ∀ d : ℤ, 0 < |d| → |d| < A ^ 2 → ¬ (m : ℤ) ∣ d * ν * X) :
    ‖∑ i ∈ range N, ee ((ν : ℝ) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)‖
      ≤ (m : ℝ) / A + (A : ℝ) ^ 2 := by
  sorry

/-- **Frequency lemma** (PROOF §3, (2) and (3), with the constants of the blueprint) -/
theorem freq_lemma {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (G A : ℕ)
    (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hbig : 4 * G ^ 2 * A ^ 7 ≤ m)
    (h : ℤ) (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    (hE : 48 * (LL m : ℝ) * (m + 1) ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖) :
    ∃ j r p e₀ : ℤ, |j| ≤ A ^ 3 ∧ 1 ≤ r ∧ r ≤ G * A ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 2 * G * A ^ 5 ∧
      r * (h + j * (m + 1)) = p * m ∧ e₀ ≠ 0 ∧ |e₀| ≤ G * A ^ 3 ∧ (m : ℤ) ∣ 2 * p * X - e₀ ∧
      ∀ q τ : ℤ, ∀ K : ℕ, 1 ≤ q → q ≤ K → τ ≠ 0 → |τ| ≤ K → (m : ℤ) ∣ q * X - τ →
        5 * K * G * A ^ 5 < m →
        2 * (p : ℝ) ^ 2 * ‖qsum (m + 1) X U α β k₁ N h‖ ≤ (r : ℝ) ^ 2 * K * (m + 1) := by
  sorry

/-- **Forcing a relation** (PROOF §3, last paragraph): a family of labels of small ℓ¹ norm that
avoids the labels of a quadratic block gives `q X ≡ τ (mod m)` with small `q`, `τ ≠ 0` -/
theorem force_relation {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m)
    (NB : ℕ) (labB : ℕ → ℕ) (hB : ∀ i < NB, labB i < m + 1)
    (hdisj : ∀ i < NB, ∀ i' < N, labB i ≠ qLab (m + 1) X U α β (k₁ + i'))
    (W : ℝ) (hW : ∑ h ∈ sres (m + 1), ‖esum (m + 1) NB labB h‖ ≤ W)
    (G A : ℕ) (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hbig : 4 * G ^ 2 * A ^ 7 ≤ m)
    (hpos : 0 < NB * N)
    (hforce : 48 * (LL m : ℝ) * (m + 1) * W ≤ A * ((NB : ℝ) * N)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 4 * G * A ^ 5 ∧ τ ≠ 0 ∧ |τ| ≤ G * A ^ 3 ∧ (m : ℤ) ∣ q * X - τ := by
  sorry

end F12B
