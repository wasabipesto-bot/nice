import R12V2Arc

/-! Check file of leg L23 (V2 `arc_all`): the frozen statement of `F12S/sketch/round12/R12Ends.lean`, verbatim,
closed by the leg's theorem; the axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i q h : ℕ} {e side : ℤ} (hi58 : 58 ≤ i) (hsh : Shape39 q h e) (hside : side = 1 ∨ side = -1) :
    ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK (9 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv :=
  arc_all hi58 hsh hside

#print axioms F12S.R12.arc_all

end F12S.R12
