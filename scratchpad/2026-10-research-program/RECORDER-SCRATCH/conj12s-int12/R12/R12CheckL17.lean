import R12K2Quad

/-!
# Round 12, leg L17 (K2): check file

The frozen statement of `quad2` (`F12S/sketch/round12/R12Ends.lean`, lines 40 to 45), restated and closed by the
leg's theorem.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {k H₀ : ℕ} (hH : 1 ≤ H₀) (hHP : 1600 * H₀ ≤ 2 ^ k) {U V c : ℤ}
    (hUV : Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) :
    ∀ a₀ : ℤ, ¬ ((2 ^ k : ℕ) : ℤ) ∣ a₀ →
      ‖∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀,
          (tri H₀ 0 j : ℂ) * eX ((a₀ : ℝ) * ((U * (j * (j - 1) / 2) + V * j + c : ℤ) : ℝ) / ((2 ^ k : ℕ) : ℝ))‖ ≤
        (H₀ : ℝ) * √((2 ^ k : ℕ) : ℝ) :=
  quad2 hH hHP hUV

end F12S.R12

#print axioms F12S.R12.quad2
