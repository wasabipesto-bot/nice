import R12K4Sep

/-!
# Round 12, leg L19 (K4): check file

The frozen statement of `sep_noncube` (`F12S/sketch/round12/R12Ends.lean`, lines 59 to 61), restated and closed by
the leg's theorem.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i d y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hd : d = 1 ∨ d = 8 ∨ d = 9) (hy : Odd y)
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hmem : (q, t.natAbs) ∈ NonCube d) :
    ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 200 → 200 < |v₁ * (y : ℤ) ^ 2 - n * 2 ^ kcnt d i| :=
  sep_noncube hi58 hd hy hrel hmem

end F12S.R12

#print axioms F12S.R12.sep_noncube
