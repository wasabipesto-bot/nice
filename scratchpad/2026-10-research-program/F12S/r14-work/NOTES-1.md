# Round 14, builder 1: notes (legs A0, A2, A1, A1c, A4, A5, A6a, A6, A7)

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses; NOT a Lean proof
of conjecture 12. Round 14 targets `c12_41a_R14` (bases 3·2^i + 1, 23 ≤ i ≤ 57) only.

Last updated: 2026-12-24 23:19 UTC. Hold file on eventeo `~/research/keep-up.f12s-r14-b1`: created at the start, removed at 2026-12-24 23:19 UTC.
Background processes: none (every compile was a foreground `compile.sh` call); no PID file needed. Nothing of mine runs on eventeo.

## set_option lines
None.

## Added imports
None.

## R14Check over these modules
Another builder compiled `R14Check` through `compile.sh` at 23:18:52 UTC (after my last module, 23:18:40): exit
recorded by its `.olean` (23:18:56), empty log. I read its log once; I did not compile it myself.

## Note on R14Check
The DONE rule asks that the frozen `R14Check.lean` still compiles over the module. Compiling it would overwrite
`build/R14Check.olean`, which rule 3 of the brief reserves (a builder overwrites only its own module there), so
I do not compile it; instead each module is diffed against its stub: the only removed lines are the `sorry`
lines (statement, namespace, open and import lines unchanged). R14Check is compiled in builder 3's final chain.
The word "sorry" remains in each module's frozen header comment ("replaces each `sorry` by the proof"); no
`sorry` term remains.

## Status
All nine legs DONE by 23:18:40 UTC (M1, M2, M3 legs of builder 1). No primed, weakened or changed statement:
each module differs from its stub only by the removed `sorry` line(s) and added proof lines and lemmas above
the statement (`diff` against `sketch/round14/`). Compile order on eventeo was the dependency order: A0, A2, A1,
A6a, A6, A7, A1c, A4, A5; each `.olean` in `build/` is newer than the `.olean` of each of my modules it imports.
Before the final chain the axioms of these modules may still show `sorryAx` only through suppliers outside my
legs: none of my modules imports another builder's stub (my imports are R14Defs, R12*/R13* modules of earlier
rounds, and my own modules), so none is expected.
Logs: six empty; three with warnings only: `R14A1Red` (unused variable `ha`, a hypothesis of the frozen
statement), `R14A7Even` (unused variable `hh1`, likewise), `R14A6Odd` (four deprecation warnings: `if_pos`,
`if_neg`). No error, no `sorry` warning.
New lemma names (all prefixed by leg): a2_q8…a2_q17, a2_u8…a2_u17, a2_uk_mono, a2_uk_nonneg, a2_num, a2_kfst,
a2_klst (R14A2Cost); a1_bracket, a1_mono, a1_num1, a1_num2, a1_upos, a1_r_le (R14A1U); a1c_dec14 (R14A1Red);
a4_dvd14 (R14A4Claim); a5_cop14 (R14A5Freq); a6_rdvd, a6_u9, a6_u8 (R14A6Odd); a7_rev (R14A7Even). They live in
`F12S.R14`; round 13 has lemmas of the same short names in `F12S.R13` (opened), so R14A4Claim calls
`F12S.R14.a2_uk_mono`/`a2_uk_nonneg` by full name.

## Legs (newest first)

### A5 `freq14` (R14A5Freq): DONE
`r14-work/src/R14A5Freq.lean`, 72 lines; model R13A5Freq (row 3 instead of 9, m = 3·2^i). compile.sh exit 0,
empty log, 4.8 s (23:18:35 UTC). sha256 7c354d902ca137ea88340aec0d783ee1fd47261b72992d800d5af63cee4efad8, the
same on ivory and eventeo.

### A4 `claim14` (R14A4Claim): DONE
`r14-work/src/R14A4Claim.lean`, 109 lines; the body of `R14Skel.lean` with s0–s8 closed (A0 `t41_ge`, `a4_dvd14`,
A2's `a2_uk_mono`/`a2_uk_nonneg`). compile.sh exit 0, empty log, 5.8 s (23:18:08 UTC). sha256
402738cea4328ced32a6e1dbda9783e837c64ca2f685910dc33594aedeeb3444, the same on ivory and eventeo.

### A1c `sub_r14` (R14A1Red): DONE
`r14-work/src/R14A1Red.lean`, 84 lines; model R13A1Red's second half (K = 3, 24, 3; m = 3·2^i). compile.sh
exit 0, 5.1 s (23:17:28 UTC), one linter warning (unused `ha`). sha256
687b236931108be0cc73182bc59dc87137e7832edc826250cb4d51faf6c6f545, the same on ivory and eventeo.

### A7 `inv_even14` (R14A7Even): DONE
`r14-work/src/R14A7Even.lean`, 241 lines; model R13A7Even. Numbers: d = 1, 8: r ≤ 384, γ = .0442,
contradiction from mθ ≥ 3150 (|t| ≥ 6300): .0442·(3.14·.04199·3150)² ≈ 7624 > 384·19.596 ≈ 7525; d = 3: r ≤ 128
(r | 2^i, r < 256), γ = .0626, from mθ ≥ 1155 (|t| ≥ 2310): ≈ 1451.7 > 128·11.3138 ≈ 1448.2 (the 2306/2310
margin). compile.sh exit 0, 29.4 s (23:16:32 UTC), one linter warning (unused `hh1`). sha256
52c51400556439a14cab238416503b03464aca748926c12ae1b6a4eeafc2b671, the same on ivory and eventeo.

### A6 `inv_odd14` (R14A6Odd): DONE
`r14-work/src/R14A6Odd.lean`, 210 lines; model R13A6Odd. Odd r divides 3 (r = 1 for d = 3); with r√r ≤ 21/4
(√3 ≤ 7/4): P ≥ 84 contradicts (d = 1, 8); with r = 1, γ = .0626: P ≥ 32 contradicts (d = 3). compile.sh
exit 0, 32.3 s (23:14:54 UTC), four deprecation warnings (`if_pos`, `if_neg`). sha256
a7cfe62be249dcb0484007706e6de9ac61c12c2b62a41434634f33862313c311, the same on ivory and eventeo.

### A6a `theta14` (R14A6Theta): DONE
`r14-work/src/R14A6Theta.lean`, 60 lines; model R13A6Theta (√R ≤ 20 for R ≤ 384). compile.sh exit 0, empty
log, 7.6 s (23:13:00 UTC). sha256 eba3ea17d8960bf9066125f8b311ebc719feed1b513e5b70408fdc55a290430d, the same on
ivory and eventeo.

### A1 `ubound_r14` (R14A1U): DONE
`r14-work/src/R14A1U.lean`, 202 lines; designer's test proof `tests/R14T3.lean` copied verbatim (lemmas
`a1_bracket`, `a1_mono`, `a1_num1`, `a1_num2`, `a1_upos`, `a1_r_le`; table lemmas from R14A2Cost).
compile.sh exit 0, empty log, 10.7 s (23:12:14 UTC). sha256 4201002703b1795605303e5a26cb28128831dc100581d36dfe9d82945b64f8ea,
the same on ivory and eventeo.

### A2 `cost14` (R14A2Cost): DONE
`r14-work/src/R14A2Cost.lean`, 137 lines; designer's test proof `tests/R14T2.lean` copied verbatim.
compile.sh exit 0, empty log, 7.8 s (23:11:55 UTC). sha256 cfb8c977345e9faaf0772a57236b0e372888797414f7d9afd6c7c78b1147e236,
the same on ivory and eventeo.

### A0 `t41_ge` (R14A0T): DONE
`r14-work/src/R14A0T.lean`, 26 lines; designer's test proof `tests/R14T1.lean` copied verbatim.
compile.sh exit 0, empty log, 4.8 s (23:11:45 UTC). sha256 fdd88ba9127ab11fef16c3fc5a0062fe6b365985c222e8a9b3faf342084a8bd1,
the same on ivory and eventeo.
