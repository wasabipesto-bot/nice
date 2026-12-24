import R11C4Hit

/-! Round 11, leg L23 (C4), builder 4: the frozen statement of `count_hit` (copied from
`F12S/sketch/round11/R11Eight.lean`), closed by the leg's theorem, and the axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example {P y ys Es Ec : ℕ} {h v₀ εs As lo hi : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hy : Odd y) (hy4 : y < 4 * P) (hys : Odd ys) (hys4 : ys < 4 * P)
    (hrel : 2 * (y : ℤ) ^ 3 = 4 * P * h + v₀) (hh : Odd h) (hv : v₀ = 2 ∨ v₀ = -2 ∨ v₀ = 6 ∨ v₀ = -6)
    (hs6 : (P : ℤ) ∣ (ys : ℤ) ^ 6 - (v₀ / 2) ^ 2)
    (hns : (v₀ = 2 ∨ v₀ = -2) → ¬ (P : ℤ) ∣ (ys : ℤ) ^ 2 - 1)
    (hEc : E8 P ≤ Ec) (hcw : (lo = 2 ∧ hi = (Ec : ℤ) - 5) ∨ (lo = -(Ec : ℤ) ∧ hi = -1))
    (hsw : (εs = 1 ∧ As = 1) ∨ (εs = -1 ∧ As = 3))
    (hlen : 8 * P ≤ 5 * Es + min (5 * Ec) (4 * P)) :
    ¬ CrossWin (8 * P) (2 * ys) Es εs As (phase (8 * P) (2 * y)) lo hi :=
  count_hit hP hP2 hy hy4 hys hys4 hrel hh hv hs6 hns hEc hcw hsw hlen

end F12S.R11

#print axioms F12S.R11.count_hit
#print axioms F12S.R11.l23_row22
