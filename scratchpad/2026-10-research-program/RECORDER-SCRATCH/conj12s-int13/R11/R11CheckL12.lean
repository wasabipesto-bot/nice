import R11E5Wall

/-! Leg L12 check: `wallW` against its frozen statement (copied from `sketch/round11/`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example {d P x q : ℕ} {τ ζ : ℤ} (hP : P.Prime) (hP2 : P ≠ 2) (hd : 1 ≤ d) (hx1 : 1 ≤ x) (hxm : x < d * P)
    (hq : 1 ≤ q) (hτ : τ ≠ 0) (hrel : (q : ℤ) * (x : ℤ) ^ 3 = ((d * P : ℕ) : ℤ) * ζ + τ) (hqd : 4 ≤ q * d)
    (hsize : 6 * |τ| * q * (d : ℤ) ^ 2 ≤ ((d * P : ℕ) : ℤ)) :
    ¬ JGe (d * P + 1) x (P + 4 * q * d + 6) ∧ ¬ KGe (d * P + 1) x (P + 4 * q * d + 6) :=
  wallW hP hP2 hd hx1 hxm hq hτ hrel hqd hsize

end F12S.R11

#print axioms F12S.R11.wallW
