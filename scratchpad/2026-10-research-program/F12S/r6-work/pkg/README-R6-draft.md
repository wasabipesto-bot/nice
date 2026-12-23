<!-- DRAFT for leg 16 (builder B), NOT applied to F12S/conj12s/README.md before the audit (leg 17). To be produced by
the package's README generator (int-tools/gen_readme12.py, to write at leg 16) from these sentences. -->

`F12S.conj12_of_remaining12 : F12S.Remaining12 → F12S.R6.Field69 → Niceness.conj12` states that Dan Stoyell's
conjecture 12 follows from the 19 hypotheses of the structure `Remaining12` together with the field `c12_69`; it is
a Lean check of the assembly of conjecture 12 and of some of its inputs, not a Lean proof of conjecture 12.

**Round 6: `c12_69` is replaced by its numeric ledger.** `Remaining12` is `Remaining11` without the field `c12_69`
(C12.69, `contrib/lumen/progression-grid/`). `F12S.R6.c12_69_of_ledger' : Ledger69' rows lines leaves → Field69`
(`R6/R6Final.lean`) derives the field's exact type from a purely numeric ledger: the 199 rows of PG §3, the 22
fixed-line retests of PG §4, the certificate leaves of PG §5, the completeness of the table, and the field
`lines_cover` linking the retests to the rows' survivors. The ledger is a hypothesis of the main theorem until it is
proved by kernel evaluation (milestone M3) and audited; until then the package rests on the 19 hypotheses of
`Remaining12` plus the ledger, and `c12_69` is replaced by its numeric ledger, never "proved". The corrected
statements of round 6 (`det_dvd'`, `axis_le'`, `joint'`, `box_le'`, `row_sound'`, `fixed_line'`, and the fifth
ledger field) are listed with their reasons in `R6/NOTES.md`. `remaining12_of_remaining11` shows that nothing is
strengthened. The round-6 files are copied unmodified from `F12S/r6-work/src/` into `R6/` and compiled as flat
modules (as `Lumen/`); hashes in `R6/SHA256SUMS`.

<!-- Update by builder D (leg D-INT, 2026-12-23 19:40 UTC): the wording after M3. -->

**After M3 (the ledger built by the kernel, before the audit):** `F12S.conj12_of_remaining12_M3 : F12S.Remaining12 →
Niceness.conj12` (`F12S/Remaining12M3.lean`) derives Dan Stoyell's conjecture 12 from the 19 hypotheses of
`Remaining12` alone: **`c12_69` is replaced by its numeric ledger: built, not audited.** The ledger's 199 rows, 22
retests, certificate leaves, completeness and survivor table are checked by kernel evaluation (`decide +kernel`, no
`native_decide`, standard axioms only), and `F12S.R6.c12_69_M3 : Field69` (`R6/R6M3.lean`) closes the field.
`Field69` is definitionally the type of `Remaining11.c12_69` (`R6/R6Link.lean`: `link69`, `link69'`, compiled).
The package remains a Lean check of the assembly of conjecture 12, not a Lean proof of conjecture 12: 19 hypotheses
remain. After the audit (leg 17) the sentence becomes "`c12_69` is proved in Lean from its numeric ledger (audited)";
never "proved" before.
