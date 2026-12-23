<!-- DRAFT (builder F, leg F-INT8; revised for the round-7 audit's D1, D3, D4 applied to round 8; repaired by builder A after round 8's audit defect D4), NOT applied to
F12S/conj12s/README.md before the audits of rounds 6, 7 and 8. It follows round 7's text
(`F12S/r7-work/pkg/README-R7-draft.md`); integration order: round 6, then 7, then 8. -->

**Round 8: `c12_55s` is replaced by its numeric ledger (7 rows): built, not audited.** `F12S.conj12_of_remaining14 :
F12S.Remaining14 → Niceness.conj12` (`F12S/Remaining14.lean`) states that Dan Stoyell's conjecture 12 follows from the
17 hypotheses of the structure `Remaining14`, which is `Remaining13` without the field `c12_55s` (C12.55 re-proof
§5.3: divisor-ranks §5.3 with heavy-seven §§1–5 and divisor-ranks §1 (1)). `F12S.R8.S.c12_55s_M3 : F12S.R8.S.Field55s`
(`R8S/R8SM3.lean`, no hypotheses) gives the field's exact type from the written argument formalised in Lean (the separate-square
test, the extraction, the cross-run windows, XII8 Lemma 3's middle segment, the stages of heavy-seven §§2–4) and from
a numeric ledger of seven rows, the table of divisor-ranks §5.3, each row's error bound (1) checked by kernel
evaluation (`R8S/R8SLedgerRows.lean`, `ledger55_holds`; `decide +kernel`, no `native_decide`); it is
`c12_55s_of_ledger` (`R8S/R8SFinal.lean`) applied to that ledger and to the stage theorems (`R8S/R8SM3H.lean`). `Field55s` is
definitionally the type of the package's field `c12_55s` (`R8S/R8SLink.lean`). `remaining14_of_remaining13` shows
that nothing is strengthened. The axioms of these results are printed by `R8S/R8SCheckAll.lean` and tested by
`build-all.sh`; this text states them only once that build has run. The package is a Lean check of the assembly of
conjecture 12, not a Lean proof of conjecture 12: 17 hypotheses remain. The corrected statements of round 8
(`test_sep'`: `2 < f·M55`; `stage_cross'`: `1 ≤ u`, `1 ≤ v`; `test_extract'`: `E85 m − 7 ≤ hi − lo`;
Lemma F: `a₀ < 1/2` in place of `a₀ ≤ 1/2`) are listed with their reasons in `R8S/MANIFEST-R8.txt`
(its audit paragraph, item 1); the files of round 8 are copied unmodified into `R8S/`, with hashes and build order
in the same manifest; the integration generators are `F12S/r8-work/gen/gen_int8.py` and
`F12S/r8-work/gen/gen_build_all8.py`.
