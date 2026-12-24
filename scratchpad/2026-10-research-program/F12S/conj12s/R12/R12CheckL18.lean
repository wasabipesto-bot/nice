import R12K3Mass

/-!
# Round 12, leg L18 (K3): check file

The frozen statement of `mass2` (`F12S/sketch/round12/R12Ends.lean`, lines 50 to 54), restated and closed by the
leg's theorem.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {k : ℕ} (hk : 20 ≤ k) {s : ℤ} (hs : Odd s)
    (hsep : ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 200 → 200 < |v₁ * s - n * 2 ^ k|) (u₀ z₀ h₀ : ℤ) :
    (5 / 100 : ℝ) * (Scn (2 ^ k) : ℝ) ^ 2 * (Rcn (2 ^ k) : ℝ) ≤
      ∑ h ∈ Finset.Ioo (h₀ - Scn (2 ^ k)) (h₀ + Scn (2 ^ k)),
        tri (Scn (2 ^ k)) h₀ h * triP (2 ^ k) (Rcn (2 ^ k)) z₀ (u₀ + h * s) :=
  mass2 hk hs hsep u₀ z₀ h₀

end F12S.R12

#print axioms F12S.R12.mass2
