<!-- DRAFT for leg 10 (builder E), NOT applied to F12S/conj12s/README.md before both audits (round 6's leg 17 and
round 7's leg 11). To be produced by the package's README generator from these sentences, after round 6's text
(`F12S/r6-work/pkg/README-R6-draft.md`). -->

`F12S.conj12_of_remaining13 : F12S.Remaining13 → F12S.R6.Field69 → F12S.R7.Ledger63' rows lines rows9 lines9 →
Niceness.conj12` states that Dan Stoyell's conjecture 12 follows from the 18 hypotheses of the structure
`Remaining13`, the field `c12_69` (round 6) and the numeric ledger of round 7. It is a Lean check of the assembly of
conjecture 12 and of some of its inputs, not a Lean proof of conjecture 12.

**Round 7: `c12_63i` is DERIVED in Lean from `c12_67`, `c12_68` (which stay hypotheses) and a numeric ledger.**
`Remaining13` is `Remaining12` without the field `c12_63i` (C12.63 (i), `contrib/lumen/spaced-lifts/`).
`F12S.R7.c12_63i_of_ledger' : Field67 → Field68 → Ledger63' rows lines rows9 lines9 → Field63`
(`R7/R7Final.lean`) gives the field's exact type from the fields `c12_67` and `c12_68`, which remain
hypotheses of `Remaining13`, and from a purely numeric ledger. The ledger holds round 6's 199 rows and 22 fixed-line
retests, which are valid for every m ≥ 16·10⁶. It adds 5 rows and 6 retests at M = 10⁹ and the coverage of every
survivor. That coverage is `Cover63'`, guarded by `1 ≤ cap` as round 6's `lines_cover`. Above 10⁹ the 5 rows
exclude the three residual triples and the 6 retests replace PG §5, which does not extend above 10⁹.
`remaining12_of_remaining13` sets `c12_63i := c12_63i_of_ledger' R.c12_67 R.c12_68 hL`.
`remaining13_of_remaining12` shows that nothing is strengthened.

The ledger stays a hypothesis of the main theorem until it is proved by kernel evaluation and audited. Until then
the package rests on the 18 hypotheses of `Remaining13`, the field `c12_69` or its ledger, and the round-7 ledger.
The statement is always "derived from `c12_67`, `c12_68` and a numeric ledger", never "proved". The corrected
definitions of round 7 (`Cover63'`, `Ledger63'`, rule 5) are listed with their reasons in `R7/NOTES.md`. The
round-7 files are copied unmodified from `F12S/r7-work/src/` into `R7/` and compiled as flat modules. Their hashes
are in `R7/SHA256SUMS`.
