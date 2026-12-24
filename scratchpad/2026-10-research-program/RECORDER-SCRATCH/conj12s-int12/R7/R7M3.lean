import R6M3
import R7M3H

/-!
# Round 7, M3 (`R7M3`, builder G): the field `c12_63i` from `c12_67`, `c12_68` and the kernel-checked ledgers

Compile only when `build/R6M3.olean` exists. Names assumed from builder D's `gen/lean4/R6M3.lean` and
`src/R6Rows69All.lean` (as generated 2026-12-23): `F12S.R6.C69.rows69`, `F12S.R6.rows69_ok :
∀ e ∈ rowsOf69 pp69 rows69, e.1.OK e.2`, `F12S.R6.completeOK_rows69 : C69.completeOK C69.rows69 = true` (declared
in namespace `F12S.R6` after `open C69`, so NOT in `C69`), `F12S.R6.rows69_survData : C69.rows69.map LC.survData =
LC.survData69`. If D renames any of them, only this one line changes.
-/

namespace F12S.R7

open F12S F12S.R6

/-- M3 of round 7: `c12_63i` from `c12_67` and `c12_68`; every numeric piece is checked by the Lean kernel -/
theorem c12_63i_M3 : Field67 → Field68 → Field63 :=
  c12_63i_M3_of69 C69.rows69 rows69_ok R6.completeOK_rows69 rows69_survData

#print axioms c12_63i_M3

end F12S.R7
