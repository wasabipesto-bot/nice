import R11C1Mass

/-! Round 11, leg L8 (C1m), builder 4: the frozen statement of `tri_mass` (copied from
`F12S/sketch/round11/R11Layer.lean`), closed by the leg's theorem, and the axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example {P H : ℕ} (hP1 : 1 ≤ P) (hH1 : 1 ≤ H) (hHP : H ≤ P) (hHe : Even H) (pert : Bool)
    (hpert : pert = true → 4 ∣ H ∧ 9 * H ≤ 2 * P) (e : ℕ) :
    ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
        ‖∑ n ∈ Finset.Icc (-(H : ℤ)) H, (triA H pert n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))‖ ≤
      (if pert then (849 / 1000 : ℝ) else 1) * (2 * (P : ℝ)) * H / 2 :=
  tri_mass hP1 hH1 hHP hHe pert hpert e

end F12S.R11

#print axioms F12S.R11.l8_majorant
#print axioms F12S.R11.tri_mass
