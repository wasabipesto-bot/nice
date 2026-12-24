import R12V3Hit

/-! Check file of leg L24 (V3 `arc_hit`): the frozen statement of `F12S/sketch/round12/R12Ends.lean`, verbatim,
closed by the leg's theorem; the axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i x q h : ℕ} {e side κ16 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool} (hi58 : 58 ≤ i)
    (hsh : Shape39 q h e)
    (hx : 3 * (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((9 * 2 ^ i : ℕ) : ℤ) + 3 * (q : ℤ) * e)
    (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i) (hok : ArcOK (9 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv)
    (hend : (side = 1 ∧ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) ∨
      (side = -1 ∧ JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))) : False :=
  arc_hit hi58 hsh hx hx1 hxm hok hend

#print axioms F12S.R12.arc_hit

end F12S.R12
