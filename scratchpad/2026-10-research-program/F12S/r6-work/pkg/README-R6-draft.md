<!-- DRAFT for leg 16 (builder B), NOT applied to F12S/conj12s/README.md before the audit (leg 17). To be produced by
the package's README generator (int-tools/gen_readme12.py, to write at leg 16) from these sentences. -->
<!-- Rewritten by builder D at 20:05 UTC (audit defect D4): one paragraph, current state only. -->

**Round 6: `c12_69` is replaced by its numeric ledger: built, not audited.** `Remaining12` is `Remaining11`
without the field `c12_69` (C12.69, `contrib/lumen/progression-grid/`); `remaining11_of_remaining12` puts the field
back from `h69 : F12S.R6.Field69`, whose type is definitionally the field's (`R6/R6Link.lean`: `link69`, `link69'`),
and `remaining12_of_remaining11` shows that nothing is strengthened. The analytic layer (`R6/R6Final.lean`:
`c12_69_of_ledger'`) derives `Field69` from a purely numeric ledger: the 199 rows of PG §3, the 22 fixed-line
retests of PG §4, the certificate leaves of PG §5, the completeness of the table, and the field linking the
retests to the rows' survivors. At the time of writing the retests, the leaves, the coefficient tables and part of
the rows are checked by kernel evaluation (`decide +kernel`, no `native_decide`); the rest of the 199 rows is
queued behind a running kernel batch, after which `R6/R6M3.lean` closes `F12S.R6.c12_69_M3 : Field69` and
`F12S/Remaining12M3.lean` gives `F12S.conj12_of_remaining12_M3 : Remaining12 → Niceness.conj12`. Their axioms are
to be printed by `R6CheckM3` and checked by `build-all.sh` after M3. The package remains a Lean check of the
assembly of conjecture 12 and of some of its inputs, not a Lean proof of conjecture 12: 19 hypotheses remain.
The corrected statements of round 6 are listed with their reasons in `R6/NOTES.md`; the round-6 files are copied
unmodified into `R6/` and compiled as flat modules; hashes in `R6/SHA256SUMS`.
