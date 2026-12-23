<!-- DRAFT (builder E 18:20 UTC; rewritten by builder F for the M3 form and the audit's D1, D3, D4), NOT applied to
F12S/conj12s/README.md before the audits of rounds 6 and 7. It follows round 6's text
(`F12S/r6-work/pkg/README-R6-draft.md`); integration order: round 6, then round 7, then round 8. -->

**Round 7: `c12_63i` is derived from `c12_67`, `c12_68` and a numeric ledger: built, not audited.**
`F12S.conj12_of_remaining13 : F12S.Remaining13 → Niceness.conj12` (`F12S/Remaining13.lean`) states that Dan Stoyell's
conjecture 12 follows from the 18 hypotheses of the structure `Remaining13`, which is `Remaining12` without the field
`c12_63i` (C12.63 (i), `contrib/lumen/spaced-lifts/`). `F12S.R7.c12_63i_M3 : Field67 → Field68 → Field63`
(`R7/R7M3.lean`) gives that field's exact type from the fields `c12_67` and `c12_68`, which remain hypotheses, and
from a numeric ledger checked by kernel evaluation (`decide +kernel`, no `native_decide`): round 6's 199 rows and
22 fixed-line retests (valid for every m ≥ 16·10⁶), 5 rows and 6 retests at M = 10⁹, and the coverage of every
survivor (`Cover63'`, guarded by `1 ≤ cap` as round 6's `lines_cover`); above 10⁹ the 5 rows exclude the three
residual triples and the 6 retests replace PG §5. `Field63`, `Field67`, `Field68` are definitionally the types of
the package's fields (`R7/R7Link.lean`). `remaining13_of_remaining12` shows that nothing is strengthened. The axioms
of these results are printed by `R7/R7CheckAll.lean` and tested by `build-all.sh` after M3; this text states them
only once that build has run. The package is a Lean check of the assembly of conjecture 12, not a Lean proof of
conjecture 12: 18 hypotheses remain. The corrected definitions of round 7 (`Cover63'`, `Ledger63'`, rule 5) are
listed with their reasons in `R7/MANIFEST-R7.txt` (its audit paragraph, item 5); the files of round 7 are copied
unmodified into `R7/`, with hashes and build order in the same manifest; the package's integration generators are
`F12S/r7-work/gen/gen_remaining13.py` (builder E) and `F12S/r7-work/gen/gen_build_all7f.py`.
