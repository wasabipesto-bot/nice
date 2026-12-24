import R12K1Count

/-!
# Round 12, leg L16 (K1): check file

The frozen `count2` (`F12S/sketch/round12/R12Ends.lean`, lines 28 to 35) is false at `P = 1`; the `example`
restates its negation and closes it with `k1_count2_false`. The corrected `count2'` adds `0 ≤ Bq`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example : ¬ (∀ {P H₀ S R : ℕ} (hP : 1 ≤ P) (hH : 1 ≤ H₀) (hS : 1 ≤ S) (hSP : S ≤ P) (hR : 1 ≤ R) (hRP : R ≤ P)
        {s : ℤ} (hs : IsCoprime s (P : ℤ)) (Zf : ℤ → ℤ) (u₀ z₀ h₀ : ℤ) {Bq : ℝ}
        (h8 : ∀ a₀ : ℤ, ¬ (P : ℤ) ∣ a₀ →
          ‖∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, (tri H₀ 0 j : ℂ) * eX ((a₀ : ℝ) * (Zf j : ℝ) / P)‖ ≤ Bq),
        let Mm : ℝ := ∑ h ∈ Finset.Ioo (h₀ - S) (h₀ + S), tri S h₀ h * triP P R z₀ (u₀ + h * s)
        let cnt : ℝ := ∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, ∑ h ∈ Finset.Ioo (h₀ - S) (h₀ + S),
          if (Zf j - (u₀ + h * s)) % (P : ℤ) = 0 then tri H₀ 0 j * tri S h₀ h * triP P R z₀ (u₀ + h * s) else 0
        |cnt - (H₀ : ℝ) ^ 2 * Mm / P| ≤ Bq * S * R) := k1_count2_false

end F12S.R12

#print axioms F12S.R12.count2'
#print axioms F12S.R12.k1_count2_false
