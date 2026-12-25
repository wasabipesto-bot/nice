import R11C2Over

/-! Round 11, leg L10 (C2), builder 4: the frozen statement of `overlap9` (copied from
`F12S/sketch/round11/R11Layer.lean`), closed by the leg's theorem, and the axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example {P : ℕ} (hP : P.Prime) (hP2 : P ≠ 2) {s c : ℤ} (hs : ¬ (P : ℤ) ∣ s) (hs2 : Odd s)
    {S R J V : ℕ} (hS1 : 1 ≤ S) (hSP : S ≤ P) (hR1 : 1 ≤ R) (hRP : R ≤ P) (hJ1 : 1 ≤ J) (hJ : 1000 * J ≤ 2 * P)
    (hV1 : 1 ≤ V) (hV : 1000 * V ≤ 2 * P)
    (hsep : ∀ r n : ℤ, r ≠ 0 → |r| ≤ J → (V : ℤ) ≤ |r * s - n * P|) (p₀ z₀ : ℤ) :
    let N : ℕ := 2 * P
    (S : ℝ) ^ 2 * (R : ℝ) ^ 2 / N - (R : ℝ) * (N : ℝ) ^ 2 / (3.14 ^ 2 * (V : ℝ) ^ 2) -
        (S : ℝ) * (N : ℝ) ^ 2 / (3.14 ^ 2 * (J : ℝ) ^ 2) ≤
      ∑ p ∈ Finset.Icc (p₀ - S) (p₀ + S), triW S p₀ p * triPer N R z₀ (c + p * s) :=
  overlap9 hP hP2 hs hs2 hS1 hSP hR1 hRP hJ1 hJ hV1 hV hsep p₀ z₀

end F12S.R11

#print axioms F12S.R11.overlap9
