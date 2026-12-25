import R12F2NoEnd

/-! Check file of leg L26 (`R12F2NoEnd`): the frozen statements of `cube_end`, `tab_split`, `no_end_12`
(`F12S/sketch/round12/R12Ends.lean`, `R12Final.lean`), verbatim, closed by the leg's theorems; the axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab d) : False :=
  cube_end hi58 hrow hd hx1 hxm hend hrel hco hmem

example {d : ℕ} (hd : d ≠ 9) {p : ℕ × ℕ} (hp : p ∈ Tab d) : p ∈ CubeTab d ∨ p ∈ NonCube d :=
  tab_split hd hp

example {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hd : d = 1 ∨ d = 8) (hx1 : 1 ≤ x)
    (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) : False :=
  no_end_12 hi58 hrow hd hx1 hxm hend

#print axioms F12S.R12.cube_end
#print axioms F12S.R12.tab_split
#print axioms F12S.R12.no_end_12

end F12S.R12
