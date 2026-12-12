import Mathlib

/-!
# KNice5.Mult: the multinomial near its centre (BLUEPRINT-V §5.7, PROOF §5, V-D7)
-/

set_option linter.unusedVariables false

open Finset

namespace KNice5

/-- the multinomial law of `N` uniform digits, `N!/(Π y_c!)·b^(−N)` -/
noncomputable def Mult (b N : ℕ) (y : Fin b → ℕ) : ℝ :=
  (Nat.multinomial Finset.univ y : ℝ) / (b : ℝ) ^ N

/-- `P₀ = N!·k^(kb−N)/((k!)^b·b^N)` -/
noncomputable def P0 (b k N : ℕ) : ℝ :=
  (N.factorial : ℝ) * (k : ℝ) ^ (k * b - N) / ((k.factorial : ℝ) ^ b * (b : ℝ) ^ N)

/-- `τ_k(y) = k!/(y!·k^(k−y))` (an integer power of `k`, either sign) -/
noncomputable def tauK (k y : ℕ) : ℝ := (k.factorial : ℝ) / ((y.factorial : ℝ) * (k : ℝ) ^ ((k : ℤ) - y))

/-- PROOF Lemma 5.1 (b), the identity -/
theorem mult_eq {b k N : ℕ} (hk : 1 ≤ k) (hN : N ≤ k * b) {y : Fin b → ℕ}
    (hy : y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N) :
    Mult b N y = P0 b k N * ∏ c, tauK k (y c) := by
  sorry

theorem tauK_pos {k : ℕ} (hk : 1 ≤ k) (y : ℕ) : 0 < tauK k y := by
  sorry

theorem tauK_le_one {k : ℕ} (hk : 1 ≤ k) (y : ℕ) : tauK k y ≤ 1 := by
  sorry

/-- PROOF Lemma 5.1 (a) -/
theorem tauK_ge {k y : ℕ} (hk : 1 ≤ k) (hy : ((y : ℝ) - k) ^ 2 ≤ k) :
    1 - ((y : ℝ) - k) ^ 2 / k ≤ tauK k y := by
  sorry

theorem P0_pos {b k N : ℕ} (hk : 1 ≤ k) (hb : 1 ≤ b) : 0 < P0 b k N := by
  sorry

theorem mult_le_P0 {b k N : ℕ} (hk : 1 ≤ k) (hN : N ≤ k * b) {y : Fin b → ℕ}
    (hy : y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N) : Mult b N y ≤ P0 b k N := by
  sorry

/-- PROOF Lemma 5.1 (b), the lower bound -/
theorem mult_ge {b k N : ℕ} (hk : 1 ≤ k) (hN : N ≤ k * b) {y : Fin b → ℕ}
    (hy : y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N)
    (hs : ∑ c, ((y c : ℝ) - k) ^ 2 ≤ k) :
    P0 b k N * (1 - (∑ c, ((y c : ℝ) - k) ^ 2) / k) ≤ Mult b N y := by
  sorry

theorem sum_mult {b N : ℕ} (hb : 1 ≤ b) :
    ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N, Mult b N y = 1 := by
  sorry

theorem card_piAntidiag_le {b N : ℕ} (hb : 1 ≤ b) :
    ((Finset.univ : Finset (Fin b)).piAntidiag N).card ≤ (N + 1) ^ (b - 1) := by
  sorry

/-- PROOF Lemma 5.1 (c), with the count `(N+1)^(b−1)` of V-D7 -/
theorem P0_ge {b k N : ℕ} (hk : 1 ≤ k) (hb : 2 ≤ b) (hN : N + 1 ≤ k * b) :
    1 / ((k * b : ℕ) : ℝ) ^ (b - 1) ≤ P0 b k N := by
  sorry

end KNice5
