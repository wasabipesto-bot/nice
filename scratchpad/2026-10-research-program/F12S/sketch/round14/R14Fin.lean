import R14S5Fin

/-!
# Round 14, leg S6 (`R14Fin`): TD §4.3: the 35 exponents (stub of the generated module)

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- S6 `fin14` (TD §4.3): the 35 exponents; from S5, S4 and the kernel-run theorems of the modules `R14Run*`.
THIS STUB stands for the generated module `R14Fin.lean` of `mkruns14.py`, which imports the 35 glue modules
`R14Glue_<i>` (each imports `R14S5Fin` and the run modules of its exponent) instead of `R14S5Fin` -/
theorem fin14 {i d x y : ℕ} (hi23 : 23 ≤ i) (hi57 : i ≤ 57) (hrow : Row41 d x y) (hxm : x < 3 * 2 ^ i)
    (hn : Nec14 i d (Zrow41 d y)) : R14K.endsOK i (3 * 2 ^ i) x = true := by
  sorry

end F12S.R14
