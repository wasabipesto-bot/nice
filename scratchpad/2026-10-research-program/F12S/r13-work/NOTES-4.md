# Round 13, builder 4: notes (legs S0, S1, S2, S3, S5, S6, F; newest first)

`F12S/conj12s/` is a Lean check of the assembly of a written proof from named hypotheses; it is NOT a Lean proof
of conjecture 12. Times are UTC from `date -u`.

## `set_option` lines in my files

None (grep of `set_option` over every file of mine, the 38 generated modules included: no hit).

## State (17:52)

Every leg of mine is DONE: S0, S1, S2, S3, S5, S6 and F. `#print axioms F12S.R13.c12_40_R13` (in `R13Check`):
`propext`, `Classical.choice`, `Quot.sound`, no `sorryAx`. No module of mine imports `R13Layer`, `R13Final`,
`R13Skel` or `R13DevT` or declares anything in `F12S.R13D` (grep; the name appears only in comments). No
forbidden word in my files. Nothing of mine runs on eventeo or ivory; the hold file `keep-up.f12s-r13-b4` is
removed. My folder on eventeo `~/research/f12s-r13-b4/gen/` keeps the generator's output (211 files) for the
audit.

## Slips

- At 17:32 I edited `src/R13S2Ends.lean` on ivory with a one-line `python3 -I -c` string replacement (two
  deprecated names), without the wrapper of `TOOLS/IVORY-RULES.md` and without a load reading; under a second.
  Later edits were made with the editor tool.

## F `R13F1Field`, `R13Check`: DONE (17:51)

- `src/R13F1Field.lean`, 132 lines: the body of `sketch/round13/R13Final.lean` from `namespace F12S.R13` to the
  end (its lines 18–131: `inv13`, `nec13`, `m_big`, `y_odd`, `ends40`, `c12_40_R13`) verbatim (`diff` empty),
  under a new header whose imports replace `R13Layer` by `R13A5Freq`, `R13A6Odd`, `R13A7Even`, `R13N1Rows`,
  `R13N2Nec`, `R13S2Ends`, `R13Fin` (and `R12F5Two`, as in the sketch). Every supplier was DONE in its builder's
  notes at 17:50 (builder 1: M12 … A6; builder 2: A3 … A7; builder 3: R1 … N2, S3a, S4).
  `compile.sh R13F1Field`: EXIT 0 at the first attempt, 6.2 s, 6,680 MB, empty log.
- `src/R13Check.lean`, 356 lines, written by `r13-work/b4tools/mkcheck.py` (run on ivory under the wrapper, load
  0.08, under a second): 38 `example`s, one for each frozen statement (the 34 of `R13Layer.lean` and `inv13`,
  `nec13`, `ends40`, `c12_40_R13` of `R13Final.lean`), binders and type copied character for character from the
  sketch, each closed by the theorem of that name applied to its explicit binders; then `#print axioms` of the
  38. It imports `R13F1Field` and every leg module. `compile.sh R13Check`: EXIT 0, 5.5 s, 6,646 MB. Axioms:
  `propext`, `Classical.choice`, `Quot.sound` for 35; `propext`, `Quot.sound` for `chkT_sound`, `chkJ_sound`,
  `chkU_sound`; **`c12_40_R13`: `propext`, `Classical.choice`, `Quot.sound` (no `sorryAx`)**.
- sha256 ivory = eventeo: `R13F1Field.lean` `f2d875a8ef7084b6…`, `R13Check.lean` `fcf489f349fa920b…`.

## S6 `fin13`: DONE (17:49)

- Generated on eventeo at 17:39 (`date -u`) in my folder `~/research/f12s-r13-b4/gen/` by
  `nice -n 19 python3 -I ~/research/design13/mkruns.py gen13.out ~/research/f12s-r6/src/R13Chk.lean <gen> R13S5Fin`
  (under a second; `mkruns.py` `f248f3d30d219c82…` and `gen13.out` `0bf9f9475843a055…` equal to ivory's
  `design13-work/` copies). Output: 185 exceptions, 169 run modules, 4,228 kernel theorems, 37 glue modules. The
  regenerated `R13Chk.lean` has the frozen sha256 `4ec31ab39eb61db7…`, and all 169 regenerated `R13Run*.lean` are
  byte-identical (`cmp`) to the sources in `runs2/` that the kernel compiled.
- The 37 `R13Glue_<i>.lean` and `R13Fin.lean` copied to eventeo's `src/` and to ivory's `F12S/r13-work/src/`;
  sha256 of their concatenation `4013896bb9aa8022…` on both machines. Not edited.
- Compiled one per call in the order `R13Glue_21` … `R13Glue_57`, `R13Fin`, 17:40–17:49: all 38 EXIT 0 with
  empty logs (`logs/R13Glue_*.log`, `logs/R13Fin.log`: 0 bytes); 16.9–17.0 s and 6,740 MB for i = 21 … 26
  (with NB (6)), 4.9–5.1 s and about 6,567 MB for i = 27 … 57, `R13Fin` 4.5 s, 6,583 MB. Lines: 2,460 for
  i = 21 … 26, 335 for i = 27 … 57, `R13Fin` 86.
- Check file `src/R13CheckS6.lean` (verbatim `example` of `fin13`): EXIT 0, 4.4 s. Axioms of `fin13`: `propext`,
  `Classical.choice`, `Quot.sound` (the 4,228 kernel-run theorems add none). sha256 `eaf52ea80d093af2…` both sides.

## S5 `fin_of_runs`: DONE (17:39)

- `src/R13S5Fin.lean`, 126 lines, imports `R13Defs`, `R13S3Chk`, `R13S4Loops` (builder 3's S4, DONE in
  `NOTES-3.md`, sha256 `c260814dcdd1d7c2`). Helpers `s5_cong` (an integer congruence `m | A − t`, `t = τ − B`,
  is the checker's residue `(m + τ − B) mod m`), `s5_big` (`9·2^i ≥ 18874368`), `s5_row18` (rows 1 and 8). Row 9:
  NB (3) with `c = 3j`, and NB (6) with `3 | t` from `3 | m`, `t = 12u − 1260990`, `u < 210166`. No
  `set_option`; the case split is three rows, not 143 grid indices (the hypotheses are per index).
- `compile.sh R13S5Fin`: EXIT 0, 5.7 s, 6,588 MB, empty log (the first compile at 17:38:35 was EXIT 0 with
  deprecation and unused-simp-argument warnings; cleaned).
- Check file `src/R13CheckS5.lean`: EXIT 0, 4.4 s. Axioms of `fin_of_runs`: `propext`, `Classical.choice`,
  `Quot.sound`.
- sha256 ivory = eventeo: `R13S5Fin.lean` `cd1cc109cc11d603…`, `R13CheckS5.lean` `43896f4e75acfbd3…`.

## S3 `chkCT_sound`: DONE (17:36)

- `src/R13S3Chk.lean`, 176 lines, imports `Mathlib.Data.Nat.Prime.Basic`, `Mathlib.Tactic.Ring`, `R13S3Root`
  (builder 3's S3a, DONE in `NOTES-3.md`, sha256 `a09ff6f1d4bc9f1f`), `R13S0Eq`. Helpers `s3_twoPart` (the 2-part
  `2^v` of `c`, `v < 16`), `s3_test`, `s3_lifts`. The early `true` of `chkCT` is shown impossible for a
  solution (`2^v | T`, `T/2^v` odd, `gcd(9, c) | T`); the checked root is `y mod 2^(i−v)` by `cube_root_unique`
  after cancelling the odd `c/2^v` (`Nat.ModEq.cancel_left_of_coprime`); `j = y / P ≤ 9·2^v/h`. Nothing about
  `rootAux` is used.
- `compile.sh R13S3Chk`: EXIT 0 at the first attempt, 2.3 s, 1,789 MB, empty log.
- Check file `src/R13CheckS3.lean`: EXIT 0, 1.4 s. Axioms of `chkCT_sound`: `propext`, `Classical.choice`,
  `Quot.sound`.
- sha256 ivory = eventeo: `R13S3Chk.lean` `20d08eda5a6c2534…`, `R13CheckS3.lean` `3584741ceb9bccb5…`.

## S2 `ends_sound`: DONE (17:32)

- `src/R13S2Ends.lean`, 129 lines, imports `R13S1Lab`, `R12G1Seg`. Helpers `s2_E` (`R13K.E m = E39 m`),
  `s2_cond_or`, `s2_findHi`, `s2_findLo`, `s2_excOK_hi`, `s2_excOK_lo` (by induction on fuel / list, through the
  S0 lemmas; nothing about `invM`, `lcg` or the proposed address is used). The windows are `seg_high`/`seg_low`.
- `compile.sh R13S2Ends`: EXIT 0, 4.7 s, 6,558 MB, empty log (a first compile at 17:32:10 had two deprecation
  warnings, `cond_true`/`cond_false`, replaced by `Bool.cond_true`/`Bool.cond_false`).
- Check file `src/R13CheckS2.lean` (verbatim `example`): EXIT 0, 4.3 s. Axioms of `ends_sound`: `propext`,
  `Classical.choice`, `Quot.sound`.
- sha256 ivory = eventeo: `R13S2Ends.lean` `a32e336fb6acde5d…`, `R13CheckS2.lean` `b480d07ee7ec539c…`.

## S1 `labC_sound`, `labCn_sound`, `labS_sound`, `labSn_sound`: DONE (17:30)

- `src/R13S1Lab.lean`, 85 lines, imports `Labels`, `R13S0Eq`. From `cube_eq`, `lab_eq_rho`, `square_eq` and S0;
  helpers `s1_cast`, `s1_tri`.
- `compile.sh R13S1Lab`: EXIT 0, 4.9 s, 6,566 MB, empty log (a first compile at 17:30:11 failed on one `rw`
  pattern in `labC_sound`; fixed).
- Check file `src/R13CheckS1.lean` (four verbatim `example`s): EXIT 0, 4.3 s. Axioms of the four: `propext`,
  `Classical.choice`, `Quot.sound`; `s0_chkCT`, `s0_endsOK`: no axioms.
- sha256 ivory = eventeo: `R13S1Lab.lean` `cb52a7492918816b…`, `R13CheckS1.lean` `655389a5dee175b7…`.

## S0 `R13S0Eq`: DONE (17:28)

- File `F12S/r13-work/src/R13S0Eq.lean`, 182 lines, imports `R13Chk` only (core Lean, the smallest import that
  works; the design's table names `R12Defs`, which no lemma needs). sha256 `01cc47e64d3eacbf…` on ivory and on
  eventeo (`src/R13S0Eq.lean`), the same.
- `compile.sh R13S0Eq`: EXIT 0, 0.6 s, 471 MB, empty log.
- Content: one `rfl` lemma per definition of `R13Chk` (`s0_E`, `s0_labC`, `s0_labCn`, `s0_labS`, `s0_labSn`,
  `s0_nstep`, `s0_invM`, `s0_lcg`, `s0_endsOK`, `s0_chkCT`), and for each recursion two (`_zero`, `_succ`:
  `liftInv`, `findHi`, `findLo`, `twoPart`, `rootAux`, `lifts`, `chkT`, `chkJ`, `chkU`; `excOK`: `_nil`,
  `_cons`). `exc` is data: `s0_exc : exc 58 = []`. Ordinary `+ * / % - ^`, `&&`, `||`, `!`; comparisons stay
  `Nat.beq`/`Nat.ble`/`Nat.blt` and branches stay `cond` (an `if` on a variable is not `rfl`-equal to `cond`).
  Every proof is `rfl`; no axioms (rfl lemmas). Namespace `F12S.R13`, prefix `s0_`.

## Kernel runs (17:26–17:27)

- sha256 in `~/research/f12s-r6/src/` on eventeo: `R13Chk.lean` `4ec31ab39eb61db7…`, `R13Defs.lean`
  `ac8f0c60eaa04114…`: both equal to the design's 3.1 (and to ivory's `sketch/round13/`).
- `~/research/design13/runs2/krun.log`, read once: three `BATCH_DONE` lines (`batchA.txt` 14:18:17Z, the
  design's; `batchP.txt` 16:54:59Z; `batchQ.txt` 17:05:49Z); 171 `END` lines, every one `exit 0` (no `END` line
  with another exit code); each of the 169 `R13Run*.lean` names has an `END … exit 0` line (none missing); 169
  `R13Run*.olean` in `runs2/` (170 `.olean` with `R13Chk.olean`); no `STOP` file.
- Copied with `cp -p` the 145 `R13Run*.olean` not yet in `~/research/f12s-r6/build/` (24 were there). Now 169
  there. sha256 of all 169 `R13Run*.olean`: identical on both sides (`diff` of the two `sha256sum` lists empty;
  hash of the list `feda4bb847ba26f…`). `R13Chk.olean` not copied: `build/` and `runs2/` hold the same file
  (sha256 `7321533894d6ea97…` on both sides).
- I started no batch. The hold file `keep-up.f12s-r13-runs` is not mine and was not touched.
