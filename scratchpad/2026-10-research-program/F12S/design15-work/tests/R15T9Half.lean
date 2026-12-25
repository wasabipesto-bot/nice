import R15F8Half

/-!
# Round 15, the top of the half (`R15F9Half`; here the test copy `R15T9Half`): `c12_41b_R15 : Half41b` from the legs of round 15

FROZEN FILE (`F12S/DESIGN-ROUND15.md` Part 2). It REPLACES round 14's stub of the same name: the import list is
now `R15F8Half` and the placeholder is gone; the statement, the name and the namespace are unchanged, so
`R15F9Field` (`c12_41_R15 : Field41`) is recompiled unchanged over it. The builder of the final chain copies this
file verbatim. Part of a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof
of conjecture 12.
-/

namespace F12S.R14

open F12S

/-- the final theorem of ROUND 15 (TD §§5–8): no nice two-run number in base `3·2^i + 1` for `i ≥ 58` -/
theorem c12_41b_R15 : Half41b := F12S.R15.c12_41b_legs

end F12S.R14
