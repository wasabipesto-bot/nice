import R12K5End

/-!
# Round 12, leg L21 (K5): check file

The frozen statement of `count_end` (`F12S/sketch/round12/R12Ends.lean`, lines 90 to 94), restated and closed by
the leg's theorem (which uses K1 in its corrected form `count2'`).
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube d) : False :=
  count_end hi58 hrow hx1 hxm hend hrel hco hmem

end F12S.R12

#print axioms F12S.R12.count_end
#print axioms F12S.R12.count2'
