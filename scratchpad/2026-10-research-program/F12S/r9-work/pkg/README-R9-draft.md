<!-- DRAFT (builder B, leg L13, 2026-12-23), NOT applied to F12S/conj12s/README.md before the audits of rounds 6 to 9.
It follows round 8's text (`F12S/r8-work/pkg/README-R8-draft.md`); integration order: rounds 6, 7, 8, then 9.
The sentence on `R9M3` may be used only once `R9M3` and `build-all.sh` have run. -->

**Round 9: `c12_62` is replaced by its numeric ledger: built, not audited.** `F12S.conj12_of_remaining15 :
F12S.Remaining15 → Niceness.conj12` (`F12S/Remaining15.lean`) states that Dan Stoyell's conjecture 12 follows from
the 16 hypotheses of the structure `Remaining15`, which is `Remaining14` without the field `c12_62` (C12.62,
two-lifts: units, m ≥ 10⁹). `F12S.R9.c12_62_M3 : F12S.R9.Field62` (`R9/R9M3.lean`, no hypotheses) gives the
field's exact type from the written argument formalised in Lean (the two-lift test and its Fejér average, the
split of TL §2 with the direction rounds, the retained linear phase of TL §3, the small digit denominators of
TL §4 with Lemma T and C12.60) and from a numeric ledger: 354 phase cases of layer I's `Case62`, four direction
rounds and eight progression tests, each checked by kernel evaluation (`decide +kernel`, no `native_decide`); it
is `c12_62_of_ledger` applied to that ledger. `remaining15_of_remaining14` shows that nothing is strengthened.
The axioms are printed by `R9/R9CheckM3.lean` and tested by `build-all.sh`; this text states them only once that
build has run. The package is a Lean check of the assembly of conjecture 12, not a Lean proof of conjecture 12:
16 hypotheses remain. The files of round 9 are copied unmodified into `R9/`, with hashes and build order in
`R9/MANIFEST-R9.txt`; the generators are `F12S/r9-work/gen/gen_manifest9.py` and `gen_build_all9.py`.
