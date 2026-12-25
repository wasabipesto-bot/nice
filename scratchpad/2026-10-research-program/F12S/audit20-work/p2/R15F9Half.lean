import R14Defs

/-!
# Round 14, leg round 15 (`R15F9Half`): the half of round 15 (stub: its import list is set by round 15's design)

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- the final theorem of ROUND 15 (TD §§5–8): no nice two-run number in base `3·2^i + 1` for `i ≥ 58` -/
theorem c12_41b_R15 : Half41b := by
  sorry

end F12S.R14
