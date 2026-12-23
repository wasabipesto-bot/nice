# F12S round 8 (track S, field `c12_55s`): audit, phase 1 (reading)

Independent auditor of round 8, alone. Reading from 20:15:31 UTC to 20:20:21 UTC (each `date -u`), 2026-12-23.
Phase 1: no Lean compiled anywhere. On ivory: reading; my own files in `F12S/audit13-work/`; four short Python
runs through the rules' wrapper (`fields.py`, `stmts.py`, `mancmp.py`, each under 1 s; `gen55.py emit` and
`gen55.py out` in `audit13-work/regen/`, 2 s each, 20:18:06–20:18:14 UTC). One ssh call to eventeo
(20:18:41 UTC) running only `sha256sum R8S*.lean` in `~/research/f12s-r6/src/`. Nothing written under `/tmp`.
The package `F12S/conj12s/` and every builder file were read only.

Status of the subject at reading time: `R8SM3.lean` exists (24 lines, sha256 `6a25d728f604251f…`), `R8SM3H.lean`
(90 lines, `0336455a7cf68adc…`), `R8SCheckM3.lean` (`3f071c21da1d1f90…`). The director reports `R8SM3` compiled
20:18 UTC with axioms `[propext, Classical.choice, Quot.sound]`; I have not seen that log (phase 2).

## Framing (what is load-bearing)

`c12_55s_M3 : Field55s` is a closed theorem. If it compiles with standard axioms only and `Field55s` is the
package's field type, the field is proved, whatever the intermediate definitions (`Err`, `Row55.OK`, `table55`,
`S3Est`, …) mean. So for **correctness** only four things carry weight: (a) `Field55s` = the package field;
(b) the final theorem has no hypothesis; (c) no non-standard axiom / `sorry` in its closure; (d) the build is from
the sources of record. The faithfulness of the intermediate statements to the text (items 1–3 below) matters for
the **description** "proved in Lean from its written proof (divisor-ranks §5.3, heavy-seven §§1–5)", not for
soundness.

## Verdicts

| item | verdict |
|---|---|
| 1 statement | **holds** (reading); final confirmation needs the phase-2 compile of `R8SCheckM3` |
| 2 chain | **holds**: no open hypothesis in `R8SM3`; no circularity; every primed addition supplied |
| 3 checker and numbers | **holds**: soundness is a Lean theorem; table and Err match the text; generator reproduces byte for byte |
| 4 trusted base | **holds** (no forbidden construct); one standing caveat (autoImplicit, not load-bearing) |
| 5 generated data | **holds**: regenerated on ivory (2 s), all 33 files identical |
| 6 source of record | **holds** for sources (ivory = eventeo); **manifest stale** (defect D3) |
| 7 integration drafts | **defects D1, D2, D4** (drafts reference names that do not exist; README names the wrong theorem; incomplete rule-5 list) |

## 1. The statement

- `R8SDefs.lean` (src) is **byte-identical** to `sketch/round8/R8SDefs.lean` (`cmp`). `R8SDefs2.lean` lines 14–16
  are identical to the sketch `R8S.lean` lines 29–31 (`E85`, `E115`). No other file redefines any sketch
  declaration (grep for `def <name>` of all 20 sketch names outside the two files: none).
- `Field55s` body (R8SDefs l. 25–27) is character-identical to `Remaining11.c12_55s` (conj12s/F12S/Remaining11.lean
  l. 88–90), which is identical to `Remaining13.c12_55s` (r7-work/pkg) and to `sketch/C55.lean` l. 66–68.
- Links compiled by builders: `R8SCheckDefs` (`example (R : Remaining11) : Field55s := R.c12_55s`), `R8SLink`
  (`link55s`, `link55s'`: both directions by definitional equality, `#print axioms`), `R8SCheckM3`
  (`{ R with c12_55s := c12_55s_M3 } : Remaining11`). The last is the decisive one: it assigns the final theorem
  to the package's field, so the kernel checks the types are definitionally equal. `R8SCheckFinal` only prints
  the axioms of `c12_55s_of_ledger` (which has three hypotheses: not a link).
- **`AUDIT-STATEMENTS-C55.md` covers the field as it stands: yes.** It audited `c12_55s` in `sketch/C55.lean`
  (verdict EXACT, both runs, i ≥ 41, gcd-7 digit interior), and that text is identical to the field in
  `Remaining11` and `Remaining13` today (diff, no output).
- Rule-5 and other deviations, each followed to its use:

| deviation | where supplied | reaches `Field55s`? |
|---|---|---|
| `test_sep'` + `hfM : 2 < f·M55` (A) | rows' `Row55.OK` conjunct `2 < f·9·10¹²` in `pass_core`, `cross_contra`, `stage_pair_H`; numeric (f = .0424) inside `test_extract'` | no; text needs fm−1 > 0 and √m/(fm−1) decreasing (§1), so faithful |
| `test_sep'` + `hS3 : S3Est …` (rule 3) | `test_sep_full` (R8SRanks l. 1105) via `s3est_row` from T1's own `hh hc hcp hp1` | no; `test_sep_full` header = frozen T1 + `hfM` only (token diff, `audit13-work/stmts.out`) |
| `test_extract'` + `hlohi : E85 m − 7 ≤ hi − lo` (E) | `window_of_end` (R8SPass l. 43–49): high window hi − lo = E − 7, low E − 1 | no |
| `test_extract'` + `hS3`, `hFi`, `hFii` (rule 3) | `t2_closed` (R8SM3H): `s3est`, `hFi_026`, `hFii_A` (= `lemmaF_ii` at a₀ = 26/1000, Q₁ = 80, three `norm_num`) | no |
| Lemma F (i), (ii): `a₀ < 1/2` instead of `≤` (B) | used only at a₀ = .026 | no |
| `stage_cross'` + `1 ≤ u`, `1 ≤ v` (E) | `Field55s`'s own `hu`, `hv` (R8SFinal l. 120, 141) | no |
| `stage_pair_H` writes `cdiv (85 * ·) 1000` for `E85` | `E85 m := cdiv (85*m) 1000` is a plain `def`; `E85_eq … := rfl` compiles; M3 passes `E85`-typed terms to `cdiv`-typed binders (definitional unfolding, not a restated hypothesis) | no |
| `stage_*_H`, `T1Stmt`, `T2Stmt`, `IntS*`, `S7Type`, `S8Type` | bridge types; each literally the type the producer proves (below) | no |
| W1 `cross_runs`, W2 `middle_runs` | verbatim (token diff: no difference) | — |
| S5, S6 | `stage_extract_H`/`stage_pass2_H`: frozen + `hT2`/`hT1 hT2` only; `stage_pass2_closed` identical to frozen | — |
| S9 `c12_55s_of_ledger` | frozen + `hS6` (frozen S6), `hS7` (primed S7), `hS8` (frozen S8) | discharged in `R8SM3` |

## 2. The chain (as in `R8SM3.lean`, `R8SM3H.lean`)

```
c12_55s_M3 : Field55s                                         (R8SM3, no hypothesis)
 = c12_55s_M3_of hS7 hS8                                      (R8SM3H)
   = c12_55s_of_ledger C55.ledger55_holds stage_pass2_closed hS7 hS8      (R8SFinal; C12.0 c12_0_holds, Endpoints lemmas: package theorems)
     ledger55_holds : Ledger55 rows55 = ⟨rows55_ok, complete55⟩          (R8SLedgerRows)
       rows55_ok: row55_k_OK = rowErr_of_check … sq55_ok tab_ok tab_ok row55_k_ok   (R8SCheckSoundC; kernel pieces _a,_z,_e, R8STab_*, R8SDataOK)
       complete55: decide +kernel
     stage_pass2_closed = stage_pass2_H t1_closed t2_closed        (R8SPass: S5 stage_extract_H inside, rows 0–4)
       t1_closed : T1Stmt := test_sep_full …                       (R8SRanks → test_sep' (R8STest: R8SVanish, R6Final…) + s3est_row)
       t2_closed : T2Stmt := test_extract' … (s3est …) hFi_026 hFii_A   (R8SExtract/ExtractCore; R8SFcut)
 hS7 := stage_cross_H stage_pass2_closed hL (s3r_of_ledger hL) …   (R8SCrossStage: W1 cross_runs, T1, row 5)
 hS8 := stage_pair_H  stage_pass2_closed hL (s3r_of_ledger hL) …   (R8SPair: W2 middle_runs, T1, row 6)
 s3r_of_ledger: from Row55.OK (0<h, 0<c, c≤p, p+c<1) and s3est_row
```

- **Open hypotheses: none** in `R8SM3`. Every `_H` binder type matches its producer: `T1Stmt` vs `test_sep_full`
  (same binders, same order), `T2Stmt` vs `test_extract'` (only `hlohi` moved; the lambda in `t2_closed`
  reorders), `hS6` of `stage_cross_H`/`stage_pair_H` vs `stage_pass2_closed` (identical up to `E85` ≡ `cdiv`),
  `S7Type`/`S8Type` vs D's `hS7`/`hS8` (identical text), `hS3r` vs `s3r_of_ledger` (identical). The compile of
  `R8SM3` is what certifies these; I checked them by reading.
- No producer is weaker than its consumer: each hypothesis is discharged by a theorem of literally that type
  (or a definitional unfolding of it).
- **No circularity:** `Field55s` appears as a type only in `R8SFinal`, `R8SM3H`, `R8SM3`, `R8SIntH`
  (conclusions) and in the check files; no theorem takes it or `Remaining*` as a hypothesis on the path.
  S6 does not depend on S7/S8.
- `Ledger55` fields: `rows_ok` = each listed row's real inequality `RowErr` (for all admissible values of the
  seven series below their explicit finite upper values, `Err < lhs`) plus rational side conditions; a closed
  statement about explicit rationals, proved via a proved-sound Boolean checker; it does not mention any word, digit
  or base, so it restates nothing of the conclusion. `complete` = each of the seven literal tuples of `table55` has a
  row with exactly those parameters and left side; decidable equality of rationals, proved by kernel evaluation.

## 3. Checker and numbers

- `table55` (R8SDefs l. 109–116) equals the §5.3 table of divisor-ranks `PROOF.md` (l. 437–445) in all 7 × 7
  entries (tag, Q₊, f, w, h, p, c). `Err` equals (1) of §1 (l. 92–96) term by term (a = 7Q₊²/M, d₋ = 7, L = 80,
  √(M/d₋)·B/(fM−1)). `lam55` reproduces the margin 4765 (= .2·λ, λ ≈ .023829). 7 rows = the 7 table lines;
  `M55` = 9·10¹² (§5.3, "M"); `E85`, `E115` = bars β = .085, α = .115 (§5.3); `41 ≤ i` = §5.3's range;
  `16000000` = the domain of C12.0 / W1 / W2 (package `c12_0_holds`).
- `rowErr_of_check` (R8SCheckSoundC l. 115) is a Lean theorem from `sq55OK`, two `tab55OK`, `check55` to
  `(decode55 r).OK`. Hence a vacuous or wrongly directed check could not have produced `ledger55_holds`; it would
  have made the soundness proof fail. I still read `R8SCheck`: lengths 4096 are enforced (`sq55OK`, `tab55OK`, row
  `zs`), so `sqAux`/`colAux`/`zsAux`/`dotL` do not run over short lists; `takeN 40`, `blkMaxSum 80 50 (dropN 40 ·)`
  cover indices 1–40 and 41–4040 as in `b2`, `b0U`, `b1U`; truncated subtractions `pd − pn`, `fn·M − fd`,
  `Vc − Uc` are guarded by `sideOK` (p + c < 1, 2fd < fn·M) and `Uc = min(Vc, Wc)`; `qlt`/`qle` with a zero
  denominator would return false (safe). The rank-tail monotonicity (`qle K v`) is checked and used (`t4`).
- 33 `decide +kernel`: `sq55_ok`; 10 `tab55_*_ok` (coefU j ≤ x_j·D, j = 1…4096); 7 × `row55_k_a` (side
  conditions, table match, root certificates, length), 7 × `_z` (central maxima), 7 × `_e` (`errOK`: the final
  exact-rational comparison); `complete55`. No `native_decide`.
- Margins: tags 3, 4 err 67,472.5 / lhs 70,000 ppm (3.6 %), recomputed by my run of `gen55.py out`
  (`audit13-work/regen/out/summary55.txt`, all 7 match the builder's figures and the text's "cost" column within
  1 ppm). They rest on exact rational arithmetic in the kernel over upper bounds (`coefU`: R6Enc's Taylor sine, π
  between 20-digit brackets, proved in round 6's `R6EncSound`; roots by integer certificates rounded up). The
  plateau margins of S5/S6/S7/S8 (.3647 ≤ .38, .4765 ≤ .494, .6865 ≤ .712, arcs .59 ≤ .595 − 35/m) are real
  inequalities proved in Lean (`num_row4`, `num_49`, `pass_tail_le`, …: `linarith`/`norm_num`), nothing rounded.

## 4. Trusted base (all 77 files of `src/`)

No `sorry`, `admit`, `axiom`, `native_decide`, `ofReduceBool`, `trustCompiler`, `unsafe`, `implemented_by`,
`extern`, `opaque`, `partial`, `elab`, `instance`, `attribute`, `@[`, `#eval`, `run_cmd`. Hits, none mattering:
- `R8SCheckSoundC.lean:104–110` `syntax "qpos" : tactic` + `macro_rules`: a tactic abbreviation (expands to
  `positivity`/`apply …`); proofs are still kernel-checked.
- `R8SMiddle.lean:24–25`, `R8SPair.lean:27–28` `local notation "PC"/"PX"` for `Polynomial.C`/`Polynomial.X`.
- `set_option`: `maxHeartbeats 1000000` (Pass, Pair, CrossStage, Extract, ExtractCore, SoundC), `maxRecDepth
  100000` (generated files), `linter.*` off: harmless.
- **autoImplicit (caveat, not load-bearing):** the files are compiled with bare `lean` (as the package build), so
  the lakefile's `autoImplicit = false` does not apply. A misspelt name in an intermediate statement could become a
  bound variable. It cannot affect `c12_55s_M3`, whose type is checked against the package field. INT10's practice
  was to recompile new files with `-D autoImplicit=false -D relaxedAutoImplicit=false`; for phase 2.
- Shadowing: statement-level constants are fixed in `R8SDefs` (identical to the sketch) before any leg file, and
  the final type is checked against the package. Name clashes between leg files would fail the compile of `R8SM3`
  (the director reports one fixed by renaming in `R8SPass`).

## 5. Generated data

`gen55.py` (sha256 `ed87b535…`, = manifest) run on ivory (load 0.19, wrapper, 2 s each): `emit lean` produced 33
files, **all byte-identical** to `src/` (R8SData, R8SDataOK, R8STab_0–9, R8SRows_k, _k_z, _k_e). The generator
iterates over the fixed `TABLE` (= `table55`) and makes no data choice that depends on a check's outcome; every
number is trusted only through `rowErr_of_check` + kernel evaluation, and `complete55` forces all 7 tags.

## 6. Source of record

- ivory `src/` vs eventeo `~/research/f12s-r6/src/`: all 72 `R8S*.lean` files on eventeo identical to ivory;
  `R8SCheckAll.lean` exists only on ivory (expected: it compiles only with `Remaining14`). Lists:
  `audit13-work/ivory-src-sha256.txt`, `audit13-work/eventeo-src-sha256.txt`.
- **`MANIFEST-R8.txt` is stale** (D3): sha256 differs for `R8SRanks`, `R8SExtractCore`, `R8SExtract`, `R8SPass`,
  `R8SPair`, `R8SCrossStage`; `R8SM3H`, `R8SM3` (and their check files, `R8SIntH`) are not listed; it still says
  legs S3, S8, S9 are open. Imported by a listed module but unlisted: `R8SM3H` ← `R8SM3` (both final). The director
  reports a FINAL section being added; not present at 20:20 UTC.

## 7. Integration drafts

- `Remaining14` (pkg draft and `R8SIntH`): 17 fields, exactly `Remaining13`'s minus `c12_55s`, same order, each
  type text-identical (`audit13-work/fields.py`). Holds.
- **D1** `pkg/F12S/Remaining14.lean`: `c12_55s := c12_55s_of_ledger … stage_pass2 stage_cross' stage_pair` and
  `pkg` imports `R8SPass`, `R8SCrossStage`, `R8SPair`: the names `stage_pass2`, `stage_cross'`, `stage_pair` do not
  exist. Must become `c12_55s := F12S.R8.S.c12_55s_M3` with `import R8SM3`.
- **D2** `src/R8SCheckAll.lean`: prints axioms of the same nonexistent names and not of `c12_55s_M3`,
  `c12_55s_M3_of`, `stage_pass2_closed`, `t1_closed`, `t2_closed`, `test_sep_full`, `test_extract'`,
  `stage_cross_H`, `stage_pair_H`. `build-all.sh`'s R8S module list lacks `R8SM3H`, `R8SM3` (and `R8SCheckM3`);
  its count `R8SCheckAll:43` must follow. The axiom test itself is right: it accepts "does not depend on any
  axioms" or a bracketed subset of the three and fails on anything else, and line count must equal the expected
  count. Also stops on `sorry`.
- **D4** `pkg/README-R8-draft.md`: says `c12_55s_of_ledger` "gives the field's exact type"; that theorem has three
  hypotheses: name `c12_55s_M3` (`R8S/R8SM3.lean`). Its list of corrected statements omits `test_extract'`
  (`hlohi`) and Lemma F's `a₀ < 1/2`; the manifest's audit paragraph item 1 omits `test_extract'` too. Otherwise
  the README claims no more than allowed: "replaced by its numeric ledger: built, not audited", 17 hypotheses,
  "not a Lean proof of conjecture 12", no axiom claim before the build.

## Defects, by severity

No defect can make `c12_55s_M3` typecheck while the mathematics is wrong (reading).
1. **D4** (could make the package claim something misleading): README draft names `c12_55s_of_ledger` (with
   hypotheses) as the result; rule-5 list incomplete (`test_extract'`, Lemma F a₀ < 1/2).
2. **D1** `pkg/F12S/Remaining14.lean` l. 4–6, 128–129 (the `c12_55s :=` line, imports): nonexistent names; will not
   compile.
3. **D2** `src/R8SCheckAll.lean` (stale names, misses the M3 results); `pkg/build-all.sh` (R8S list without
   `R8SM3H`, `R8SM3`; AXCHECKS count).
4. **D3** `pkg/MANIFEST-R8.txt`: six stale sha256, two final modules missing, "PROVISIONAL … open" text.

## For phase 2

- Rebuild from empty: rounds 6, 7 closure, then the closure of `R8SM3` (≈ 54 round-8 files), `R8SCheckM3`,
  `R8SLink`, then corrected `F12S.Remaining14` and `R8SCheckAll`.
- Show: `R8SCheckM3` compiles (the field assignment) and `#print axioms F12S.R8.S.c12_55s_M3` ⊆ standard three;
  likewise for `c12_55s_M3_of`, `stage_pass2_closed`, `t1_closed`, `t2_closed`, `s3r_of_ledger`,
  `C55.ledger55_holds`, `C55.rowErr_of_check`, `C55.complete55`, `test_sep_full`, `test_extract'`, `lemmaF_ii`,
  `hFi_026`, `stage_cross_H`, `stage_pair_H`, `cross_runs`, `middle_runs`, `F12S.link55s`,
  `F12S.conj12_of_remaining14`, `F12S.remaining14_of_remaining13`. No "declaration uses 'sorry'" in any log.
- sha256 of every compiled source = ivory `src/` (list in `audit13-work/ivory-src-sha256.txt`, which also records
  `R8SPass` `45763257…`).
- Recompile `R8SDefs`, `R8SDefs2`, `R8SFinal`, `R8SM3H`, `R8SM3`, `R8SLink` with `-D autoImplicit=false
  -D relaxedAutoImplicit=false`.
- Under the compile lock: all of the above; the kernel-heavy pieces are `R8SRows_k_z` (≈ 11 s, 1.25 GB) and the
  Mathlib-importing files (≈ 6.5–6.8 GB each: `R8SRanks` 52 s, `R8SExtract` 68 s, `R8SCheckSoundC` 45 s, `R8STest`
  43 s).

## Not checked

The proofs' internals (they are kernel-checked; I read statements, hand-overs and the numeric argument). The
round-6 and round-7 files `R8S` imports (`R6Final`, `R6Enc(Sound)`, `R6Trap`, `R6Zero`, …: audited in rounds 6, 7).
Whether the `.olean` files on eventeo are fresh (phase 2). Heavy-seven `PROOF.md` §§1–4 against W1/W2/S7/S8 line by
line (not load-bearing for correctness). Track N (not started).

## Rule log

Reading only on ivory, plus four sub-second scripts and two 2-second generator runs via
`nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout …'`, one at a time, load ≤ 0.2. One ssh to eventeo
(sha256sum only). Nothing under `/tmp` or `/dev/shm`; no `pkill`/`pgrep -f`; no `keep-up.*` touched; no Lean anywhere;
nothing sent or pushed. At 20:20 UTC `ps` shows no process of mine running. Writes: this file and
`F12S/audit13-work/` only.

# Phase 2 (rebuild from empty), in progress

Started 21:19:49 UTC (`date -u`).
- **Sources against the FINAL manifest:** all 74 modules of the `R8SM3` closure (the FINAL section of
  `pkg/MANIFEST-R8.txt`) have the same sha256 on ivory (`r8-work/src`, `r6-work/src`). There are 0 differences
  (`audit13-work/finalcmp.py`). Track S is unchanged since phase 1: every sha256 equals my phase-1 list.
- **Forbidden constructs in the whole closure** (196 sources: round 6/8, package, Lumen, WeylTop, F12; staged copy
  `audit13-work/stage/src`): I grepped for `sorry|admit|^\s*axiom |native_decide|ofReduceBool|trustCompiler|unsafe|
  implemented_by|extern|csimp`. The only hits are docstrings that say "No `sorry`".
- **Rebuild:** eventeo `~/research/f12s-r8-audit/`, empty `build/`, driver PID 82085 started at 21:22:28 UTC
  (`audit13-work/RUNNING.md`). After the 196 modules it compiles `AuditM3.lean`, then the 22 hand-written R8 files
  with autoImplicit off. `AuditM3.lean` does three things: it assigns `c12_55s_M3` to the field, reads the field back
  as `Field55s`, and proves the field's type, written out by hand, by `c12_55s_M3`; it then prints the axioms of 20
  results. Results are to follow at the end of the run.
- **Driver restarted** at 22:03:58 UTC (new PID 93234, `driver2.sh`). One module per lock acquisition was starving
  (14 modules in 40 min): the lock is shared with seven or more builders' queued `flock`s. The new driver takes up to
  8 modules per acquisition (≤ 150 s per hold). The 15 modules already compiled in this directory were kept. Every
  olean still comes from this rebuild, which started from the empty `build/` of 21:22 UTC; nothing was taken from
  elsewhere.
