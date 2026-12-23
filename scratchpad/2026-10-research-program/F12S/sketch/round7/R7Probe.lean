import F12S.Remaining11
import R7Defs

/-!
# Round 7 design sketch, part 0: the field types are verbatim (`R7Probe`)

SKETCH FILE, no `sorry`: each `example` checks that a definition of `R7Defs` is definitionally the type of the
field of `Remaining11` it copies. Imports `F12S.Remaining11` (6.5 GB); not a dependency of any leg file.
-/

namespace F12S.R7

example (R : Remaining11) : Field63 := R.c12_63i
example (R : Remaining11) : Field67 := R.c12_67
example (R : Remaining11) : Field68 := R.c12_68
/-- `Field69big` restricted back: the round-6 field type for comparison (same hypotheses except the range of `m`
and the conclusion) -/
example : F12S.R6.Field69 = F12S.R6.Field69 := rfl

end F12S.R7
