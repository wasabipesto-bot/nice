import R12C6Five

/-! Check file of leg L14 (C6 `five`): the frozen statement, restated and closed by the leg's theorem. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) {q : ℕ} {H t : ℤ} (hq1 : 1 ≤ q) (hq : q ≤ 143) (ht0 : t ≠ 0)
    (ht : |t| ≤ 700) (hco : Int.gcd H q = 1) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    (44 / 100 : ℚ) ≤ S5q d q t.natAbs :=
  five hT hq1 hq ht0 ht hco hrel

#print axioms five

end F12S.R12
