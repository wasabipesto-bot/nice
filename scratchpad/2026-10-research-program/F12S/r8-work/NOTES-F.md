# NOTES-F (round 8, builder F), newest leg first

## Track N

### Leg N5 (NB checker, soundness, 7 rows, `LedgerNB`): NOT STARTED beyond reading; handed back at 20:25 UTC

Builder F's context was too long to carry this leg safely (said so in the hand-back). State for the next builder:
`build/R8Defs.olean` exists on eventeo (20:23 UTC). Nothing of N5 is written or compiled. Findings from reading the
sketch `R8Defs` (`RowNB`, `RowNB.side/chords/classes/budget/lines`, `LedgerNB`) against round 6's checker:

1. **`RowNB.budget` is not purely numeric.** Two of its conjuncts are analytic: `∀ Z R, Z₀ ≤ Z → IsCoprime R Z →
   outExG xw yw Z₀ 64 Z R ≤ tailUb` and the same for `axisExG … ≤ axisUb`. A Boolean check can only supply the
   rational upper values; the soundness needs the generic-weight ports of round 6's tail/axis lemmas (round 6:
   B's `tail_core` in `R6Check69SoundT`, B's `axis_le'` in `R6Costs`) at the tent weights `yw i = Ycoef aNB i`:
   that is leg N2's `out_le_G` plus the bounds of `Ycoef` (leg N1, `Ycoef_bounds`). Start N5's budget piece against
   those as explicit hypotheses (rule 3). `base` contains `∑' i, Ycoef aNB i` and `∑' j ≠ 0, |coef w h j|`: also
   analytic (N1's `Ycoef_hasSum`; round 6's `U_le`/T6 for the address side).
2. **Upper bounds of `Ycoef a i = (1 − sinc(2ai))/(π²ai²)` need a LOWER bound of `sinc(2ai)`**, i.e. a signed lower
   bound of `sin(π(1 − 2/M)i)`. `R6Enc` dropped the lower sine bound (`sinLoX`, in the pilot `e0-work/src/EvalDefs.lean`):
   take it back from there into the checker (and its soundness from the pilot's `EvalSound`, if present). For i ≤ 64
   one may instead use |1 − sinc| ≤ 1 + 1/(2πa i) (crude) — check the margins in the generator first.
3. **Vacuity (`getD 0`):** a missing direction gives `Bd = Cd = Ulo = 0`, `cap = 0`: `chords` then demands
   `fPG … ≤ 0` and `0 < Ulo` (false), so a missing direction makes the row FAIL, not pass vacuously (good); `lines`
   with cap 0 demands `2·(series) < μ` (not vacuous). A missing prime power gives `Hq = 0`: `classes` then demands
   every class sum ≤ 0, i.e. all `Cd = 0` in it (fails unless genuinely so), and `budget`'s bill counts `(0 − θ)₊ = 0`
   (consistent). A row with every cap 0 is a legitimate strong claim (every direction excluded), checked by `lines`.
   `LedgerNB.complete` pins `w`, `h` to `g·(.076, .023999)` but NOT `S`, `b₀`, `μ`: those are constrained only by
   `side` (S, b₀ lower bounds) and `budget` (μ) — fine.
4. **Port plan (as round 7's `R7Check69M9` did):** checker `R8NCheck` (imports `R6Check69`, `R6Enc` only;
   Mathlib-free): tables for `x = |coef w h ·|` reuse D's `Tab69`/`tabOK`; a new table for `y_i = Ycoef aNB i`
   (upper bounds, i up to 64·64 = 4096 strides as round 6), `INB = 64` (round 6 used 32: `primAll 64`, class lists
   for prime powers ≤ 8192 — the class data is ≈ 13× round 6's, the design's ≈ 220 s per row), `Z₀ = 16·10⁶/d`.
   Soundness per piece (`R8NCheckSoundSide`, `…Chords`, `…Classes`, `…Budget`, `…Lines`), porting D's
   `R6Check69Sound*` and C's N4 files; NO row runs before every piece's soundness compiles (brief).
5. Generator `gen/genNB.py`: from NB's text (`contrib/lumen/` NB = C12.66's proof) and `cap.py` (read, never run),
   rows for the seven (g, d) of A9: (3,3), (4,4), (4,8), (7,7), (8,8), (9,9), (9,27).

## Round-7 audit repairs applied to round 8 (≈ 20:20 UTC)

`R8SLink` compiled (20:10:24 UTC, exit 0, 5.1 s, 6,587 MB) and added to manifest (53 modules) and build list;
`src/R8SCheckAll.lean` (28ac46b56d06e335, 43 `#print axioms`, compiles only with `F12S.Remaining14`) after
`F12S.Remaining14`, tested in `build-all.sh` (a1d666ab751b97a2, `bash -n` OK); scratch `src/R8SCheckAllH.lean` (38 existing
names + `c12_55s_H`) compiled 20:13:00 UTC, exit 0, 5.9 s, 39 lines, all standard. README draft: no axioms claim,
links `R8S/R8SLink.lean`, rule-5 changes cited in `R8S/MANIFEST-R8.txt` (8c2f331b2a8cac71). `gen/lean/` duplicates removed
(src/ is the one record). `decide +kernel` uses: 33 in 33 files.

## Legs F-INT8 and F-AUD8: DONE (2026-12-23 ≈ 19:59 UTC), drafts only, package untouched

- **Ledger match: no finding.** D's `c12_55s_of_ledger (hL : Ledger55 rows)` is discharged by `C55.ledger55_holds :
  Ledger55 rows55` exactly (same `F12S.R8.S.Ledger55`, compiled in `R8SIntH`).
- `src/R8SIntH.lean` (imports `R7IntH`, `R8SFinal`, `R8SLedgerRows`; written by `gen/gen_int8.py`): `IntS6/7/8` (the
  exact types of D's `hS6`, `hS7` (primed), `hS8`, copied), `c12_55s_H`, `Remaining14` (17 fields, verbatim),
  `remaining13_of_remaining14H`, `remaining14_of_remaining13`, `conj12_of_remaining14H` (hypotheses: `h69`, `rs`,
  `hrows_ok`, `hok`, `hrs` of round 6, and `hS6`, `hS7`, `hS8`). Compiled 19:55:49–19:55:55 UTC, exit 0, 6.5 s,
  6,714 MB; axioms of all three: `[propext, Classical.choice, Quot.sound]`.
- `pkg/F12S/Remaining14.lean` (final draft, NOT compiled: needs `stage_pass2`, `stage_cross'`, `stage_pair` without
  extra hypotheses): `conj12_of_remaining14 (R : Remaining14) : Niceness.conj12 := conj12_of_remaining13
  (remaining13_of_remaining14 R)`.
- `pkg/build-all.sh`: round 7's draft + the 52 R8S modules of the manifest + `F12S.Remaining14` (`gen/gen_build_all8.py`),
  `bash -n` OK, not run.
- `pkg/README-R8-draft.md`: "`c12_55s` is replaced by its numeric ledger: built, not audited"; 17 hypotheses.
- `pkg/MANIFEST-R8.txt` (`gen/gen_manifest8.py`): 52 modules beyond rounds 6–7, 33 `decide +kernel` (all mine),
  open legs marked (S3 G `R8SRanks`, S8/T2 E `R8SExtract`, S9 A `R8SPass`), audit paragraph.

## Leg S6 (checker, soundness, 7 rows, `complete`): DONE (2026-12-23 19:46 UTC, `date -u` on eventeo)

**Result: `ledger55_holds : Ledger55 rows55` compiles, axioms `[propext, Classical.choice, Quot.sound]`.** No
change to a frozen statement (`Row55`, `Row55.OK`, `RowErr`, `Err`, `Ledger55`, `table55`, `lam55` used as in
`R8SDefs`). `E85`/`E115` (director's note): not used by the checker.

### Files (sources of record in `r8-work/src/`, generated ones also in `r8-work/gen/lean/`)

| file | lines | sha256 (16) | wall | peak | content |
|---|---:|---|---:|---:|---|
| `R8SCheck` (imports `R6Enc` only, Mathlib-free) | 212 | 3ac0573fa2a5e477 | 0.6 s | 0.5 GB | `Tab55`, `Row55c`, `tab55OK`, `sq55OK`, `zsAux`, `certOK`, `sideOK`, `tabsMatch`, `normU`, `normU1`, `cB`, `b0B`, `b1B`, `b2B`, `errOK`, `check55` |
| `R8SCheckSoundA` | 346 | a5dbe5d60bdb5827 | 8.8 s | 6.6 GB | list lemmas, `vR` and its rules, `TabF`/`tab_sound`, `SqF`/`sq_sound`, `uU_le`, `u1U_le` |
| `R8SCheckSoundB` | 267 | e85206224532c657 | 7.2 s | 6.6 GB | `zsAux_sound`, `quarter_le`, `Y25_bound`, `zc_le`, `CU_le`, `b0U_le`, `b1U_le`, `b2_le` |
| `R8SCheckSoundC` | 328 | 66de524045e266f6 | 44.9 s | 6.7 GB | `decode55`, `Roots`/`roots_sound`, **`rowErr_of_check`** |
| `R8SData` (generated) | — | 7a898962451e7245 | 24.6 s | 1.3 GB | `sq55`, 10 tables |
| `R8SDataOK`, `R8STab_0…9` | small | — | ≤ 3 s each | ≤ 0.7 GB | `sqOK`, `tab55OK` by kernel |
| `R8SRows_k`, `_k_z`, `_k_e` (k = 0…6) | — | — | ≤ 11.3 s each | ≤ 1.3 GB | the rows; pieces by `decide +kernel` (all 21 exit 0; a whole row ≈ 20 s, not 75 s) |
| `R8SLedgerRows` | 100 | ee07fbec3db62b0c | 4.9 s | 6.6 GB | `row55_k_ok`, `row55_k_OK`, `rows55`, `rows55_ok`, `complete55` (`decide +kernel`), `ledger55_holds` |
| `R8SCheckLedger` | 6 | 403ebf6dc86b6dac | 5.1 s | 6.5 GB | axioms |

All compiled through `compile.sh` 18:42–19:46 UTC; the 29 data/row pieces by one sequential script
(`~/research/f12s-r6/gen-f8/runall.sh`, log `gen-f8/run.log`, ALLDONE), each through the lock.

### Generator `gen/gen55.py` (ours; `bounds.py` read, never run)

Re-implements `cost` with R6Enc's `coefU` (copied from D's `gen69.py`), D-grid tables, certificates
`Ac, Vc, Wc, sc` (integer roots rounded up), `zs_n = ⌈(max_i (i²+n²) yy_i⁴)^(1/4)⌉`. Exact-arithmetic result
(err / lhs in ppm, relative margin): tag 0 1475/4766 (.69); 1 19016/44000 (.57); 2 23032/40000 (.42);
3, 4 67473/70000 (**.036**, tightest); 5 22542/30000 (.25); 6 21367/70000 (.69). Interior and cross agree with
layer I's probe (21367, 22541 ppm). Output `gen/out` on eventeo `~/research/f12s-r6/gen-f8/out/summary55.txt`.

### Deviations / decisions

1. **Rank tail.** `Err` has `U·u·v + (V − U)·u·K` (`U = min(V, W)`, `K = b₂ + 2b₀`), not monotone in `U`. The
   checker evaluates it at the upper values with `Uc = min(Vc, Wc)` and ALSO checks `K_up ≤ v_up` (`qle K v` in
   `errOK`); then `U(v_up − K) + V·K` is increasing in `U`, `V`, `K` and the bound is sound (proved, `t4` in
   `rowErr_of_check`). A first attempt replacing the tail by `W·u·v + V·u·K` failed rows 3, 4 (−5 %): not used.
2. Tables `Tab55` (my own, not D's `Tab69`, whose `TabFacts` is being changed): only `xs` (4096 values) checked by
   `coefU j ≤ x_j·D`; sums, dot products, block maxima are computed in the row check.
3. `rowErr_of_check` takes the shared checks as hypotheses:
   `(hsq : sq55OK sq) (htx : tab55OK tx) (hty : tab55OK ty) (h : check55 sq tx ty r = true) : (decode55 r).OK`.
4. Row pieces in three files per row (`_a` in `R8SRows_k`, `_z` central maxima, `_e` error bound), each rerunnable.

Exported (names in no sketch; namespace `F12S.R8.S.C55`): everything in the files above, in particular
`decode55`, `rows55`, `rows55_ok`, `complete55`, `ledger55_holds`, `rowErr_of_check`.
