import R11C1Count

/-! Round 11, leg L9 (C1), builder 4: the frozen statement of `count2P` (copied from
`F12S/sketch/round11/R11Layer.lean`), closed by the leg's theorem, and the axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example {P : ℕ} (hP : P.Prime) (hP2 : P ≠ 2) {A B Cc s c : ℤ} (hA : ¬ (P : ℤ) ∣ A) (hAB : Odd (A + B))
    (hs : ¬ (P : ℤ) ∣ s) (hs2 : Odd s) {H S R : ℕ} (hH1 : 1 ≤ H) (hHP : H ≤ P) (hHe : Even H)
    (hS1 : 1 ≤ S) (hSP : S ≤ P) (hR1 : 1 ≤ R) (hRP : R ≤ P) (pert : Bool)
    (hpert : pert = true → 4 ∣ H ∧ 9 * H ≤ 2 * P) (p₀ z₀ : ℤ) :
    let N : ℕ := 2 * P
    let Q : ℤ → ℤ := fun n => A * n ^ 2 + B * n + Cc
    |(∑ n ∈ Finset.Icc (-(H : ℤ)) H, ∑ p ∈ Finset.Icc (p₀ - S) (p₀ + S),
        if (Q n - c - p * s) % (N : ℤ) = 0 then triA H pert n * triW S p₀ p * triPer N R z₀ (Q n) else 0) -
      (if pert then (7 / 8 : ℝ) else 1) * ((H : ℝ) ^ 2 / N) *
        ∑ p ∈ Finset.Icc (p₀ - S) (p₀ + S), triW S p₀ p * triPer N R z₀ (c + p * s)| ≤
      (if pert then (849 / 1000 : ℝ) else 1) * √(P : ℝ) * H * S * R :=
  count2P hP hP2 hA hAB hs hs2 hH1 hHP hHe hS1 hSP hR1 hRP pert hpert p₀ z₀

end F12S.R11

#print axioms F12S.R11.count2P
