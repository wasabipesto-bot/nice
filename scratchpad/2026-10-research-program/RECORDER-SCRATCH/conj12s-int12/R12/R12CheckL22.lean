import R12V1Shape

/-! Check file of leg L22 (V1 `cube_shape`): the frozen statement of `F12S/sketch/round12/R12Ends.lean`,
verbatim, closed by the leg's theorem; the axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab d) :
    ∃ (h : ℕ) (e : ℤ), Shape39 q h e ∧
      3 * (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((9 * 2 ^ i : ℕ) : ℤ) + 3 * (q : ℤ) * e :=
  cube_shape hi58 hrow hd hx1 hxm hrel hco hmem

#print axioms F12S.R12.cube_shape

end F12S.R12
