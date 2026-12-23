import R9C5Tent

/-! Round 9, leg L7 check (builder M): the type of C5 `tent_shift` against the frozen statement of `R9Layer.lean`
(restated here with the sketch's binders and opens), and its axioms; expected at most `propext`,
`Classical.choice`, `Quot.sound`. -/

namespace F12S.R9
open Real Finset F12S F12S.R8

example : ∀ {m k L : ℕ}, 1000000000 ≤ m → ∀ (t : ℝ),
    Hs aTL (t - (k * L : ℝ) / m) * Hs aTL ((k * L : ℝ) - t + (k * L : ℝ) / m) ≤
      LayerI.H1 t * LayerI.H1 ((k * L : ℝ) - t) + (1 + 53 / 100 * (k : ℝ) * L) / 1000000000 :=
  @tent_shift

end F12S.R9

#print axioms F12S.R9.tent_shift
#print axioms F12S.R9.l7_lip
#print axioms F12S.R9.l7_adiff
