import R13Layer

/-!
# Round 13 design sketch: how a leg is developed against the sketch layer (`R13DevT`)

SKETCH FILE (`F12S/DESIGN-ROUND13.md` Part 6.2), not a leg. While a supplier of a leg is not compiled, the leg
imports `R13Layer` (every frozen statement with `sorry`). `R13Layer` already declares the leg's own frozen name
in `F12S.R13`, so during that time the leg works in the sibling namespace `F12S.R13D` with `open F12S.R13`:
its own statement is `F12S.R13D.<name>`, the suppliers' statements are found through the `open`, and a later
theorem of the same module that names the leg's statement gets the leg's own (the current namespace wins over an
opened one). At the end the import of `R13Layer` is replaced by the suppliers' modules and the namespace line by
`namespace F12S.R13`. A Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12.
-/

namespace F12S.R13D

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- the leg's own statement under its frozen name (here "proved" from the sketch, only to test the names) -/
theorem x1_I_le_one (z : ℝ) : x1_I z ≤ 1 := F12S.R13.x1_I_le_one z

/-- a supplier's statement is found through `open F12S.R13` -/
example {a y r : ℕ} (hy : Odd y) (hr : Odd r) (h : y ^ 3 % 2 ^ a = r ^ 3 % 2 ^ a) :
    y % 2 ^ a = r % 2 ^ a := cube_root_unique hy hr h

/-- the leg's own name resolves to the leg's own theorem -/
theorem uses_own (z : ℝ) : x1_I z ≤ 1 := x1_I_le_one z

end F12S.R13D

#print axioms F12S.R13D.uses_own
