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

# Phase 2: result (written 23:41–23:45 UTC, 2026-12-23)

**Verdict: yes. The package's hypothesis `c12_55s` may be replaced by `F12S.R8.S.c12_55s_M3`. In a rebuild from
empty in my own tree, that theorem has exactly the type `Field55s` of the field, no hypothesis, and only the axioms
`[propext, Classical.choice, Quot.sound]`.**

## What the rebuild shows
- **The tree.** eventeo `~/research/f12s-r8-audit/`, starting from an empty `build/` (21:22 UTC). Only Mathlib and
  Dan's `NicenessConjectures` came from leanpath; nothing came from `~/research/f12s-r6/build/`.
- **The modules.** The tree compiled 196 modules: the import closure of `R8SM3`, `R8SCheckM3` and `R8SLink`. That is
  the 74 round-6/8 modules of the FINAL manifest plus the package (to `F12S.Remaining11`), Lumen, WeylTop and F12.
  It then compiled my `AuditM3.lean`.
  - Every one exits 0: 197 distinct modules, with no duplicate and none skipped; there are 197 oleans.
  - The `SORRY` flag is never set. No log contains "error" or "sorry".
  - Every source was checked against `sources.sha256` (all OK) and against the FINAL manifest (0 differences).
- **The driver was restarted once.** The first driver (`driver.sh`, PID 82085) compiled 15 modules, from `F12S.Defs`
  to `R8SDefs`. I then stopped it at the director's request: one module per lock acquisition was starving. The
  batched `driver2.sh` (PID 93234, 22:03:58–23:34:49 UTC, `status 0`) compiled the rest in the same tree.
- **`AuditM3` (exit 0).** It checks three things:
  - the assignment `{ R with c12_55s := c12_55s_M3 } : Remaining11`;
  - the reverse read `R.c12_55s : Field55s`;
  - the field's type, written out by hand from `Remaining11` (l. 88–90), proved by `c12_55s_M3` as a bare term.

  `#check` prints `c12_55s_M3 : F12S.R8.S.Field55s`, a constant with no binder. `#print Field55s` and
  `#check Remaining11.c12_55s` print the same proposition.

  The 20 results' `#print axioms` all give `[propext, Classical.choice, Quot.sound]`: `c12_55s_M3`,
  `c12_55s_M3_of`, `stage_pass2_closed`, `t1_closed`, `t2_closed`, `s3r_of_ledger`, `ledger55_holds`,
  `rowErr_of_check`, `complete55`, `test_sep_full`, `test_extract'`, `lemmaF_ii`, `hFi_026`, `stage_cross_H`,
  `stage_pair_H`, `cross_runs`, `middle_runs`, `link55s`, `link55s'`, and the `M3` assembly. No `sorryAx`,
  `ofReduceBool` or `trustCompiler` appears.
- **The rule-5 corrections are not in the final type.** `test_sep'` (`2 < f·M55`), `stage_cross'` (`1 ≤ u, v`),
  `test_extract'` (`E85 m − 7 ≤ hi − lo`) and Lemma F's `a₀ < 1/2` are each discharged inside `R8SM3H`/`R8SM3`.
  The final type is `Field55s` itself, and the hand-written field type is proved by it.
- **autoImplicit off.** The 22 hand-written files (R8SDefs, Defs2, Vanish, Test, Ranks, ExtractCore, Extract, Fcut,
  Pass, Final, CheckSoundA/B/C, LedgerRows, M3H, Middle, Pair, Cross, CrossStage, M3, Link, Check) were elaborated
  again with `-D autoImplicit=false -D relaxedAutoImplicit=false`. All exit 0, with warnings only (linter and
  deprecation). So no statement binds an implicit variable automatically, and no meaning changes.
- **Forbidden constructs.** I grepped all 196 sources for
  `sorry|admit|^\s*axiom |native_decide|ofReduceBool|trustCompiler|unsafe|implemented_by|extern|csimp`. The only
  hits are docstrings saying "No `sorry`".

## Coverage
- **Covered:**
  - The statement and its link to the package field.
  - The hand-over chain and the rule-5 corrections.
  - The checker's soundness (as a theorem) and the ledger's numbers (regenerated byte for byte; margins reproduced).
  - `table55` against divisor-ranks §5.3, and `Err` against §1 (1).
  - The trusted base and the rebuild from empty.
- **Not covered:**
  - The internals of the proofs (they are kernel-checked).
  - Heavy-seven `PROOF.md` §§1–5, which I did not read. The faithfulness of W1/W2/T1/T2/S5–S8 to those sections is
    not audited: it bears on the description "from its written proof", not on correctness.
  - Round 6's and round 7's own audits. The round-6 modules in the closure are compiled here but audited by round
    6's auditor.
  - Track N (`R8N*`) and round 9 (`F12S/r9-work/`).

## Remaining for the integration (order: round 6 → `Remaining12`, round 7 → `Remaining13`, round 8 → `Remaining14`)
1. Round 8 can be integrated only after rounds 6 and 7 are integrated and their audits are finished (round 6's
   phase 2b is running).
2. Builder A repaired defects D1–D4 at 20:26 UTC. I read the repairs:
   - `pkg/F12S/Remaining14.lean` (`64d2b1cf…`) now has `import R8SM3` and `c12_55s := F12S.R8.S.c12_55s_M3`.
   - `src/R8SCheckAll.lean` (`6609be85…`) has 60 lines, including `c12_55s_M3`.
   - `pkg/build-all.sh` (`368b8585…`) has `… R8SCrossStage R8SM3H R8SM3 R8SCheckM3 R8SLink F12S.Remaining14
     R8SCheckAll` and `R8SCheckAll:60`.
   - The README draft (`e88e4c93…`) names `c12_55s_M3` and all four corrections.

   `Remaining14` and `R8SCheckAll` are **not compiled** in my tree: they need `F12S.Remaining13`. The package build
   must show `conj12_of_remaining14` and `remaining14_of_remaining13` with standard axioms. The field types of
   `Remaining14` were compared in phase 1: 17 fields, identical.
3. The README may move from "built, not audited" to "proved in Lean (audited)" for `c12_55s` only when the
   integration build passes. In any case it stays "a Lean check of the assembly, not a Lean proof of conjecture
   12", with 17 hypotheses.
4. The manifest's FINAL section is the build order. `R8SCheckM3` and `R8SLink` need `F12S.Remaining11`, which comes
   earlier in the package list.

## Files the integration must copy byte-identical (76: the FINAL closure of 74, plus `R8SCheckM3`, `R8SLink`)
```
r6-work/src/R6Base.lean  a49dcf39230b59a3dbbea869c27d9e44bb06988ede36c7356ca689a5988f4234
r6-work/src/R6LayerDefs.lean  34bebd951e4b5769112c4fe02a30e6b9f5fb274a046aa85122bc4bd97658b07c
r6-work/src/R6LedgerDefs.lean  f8e387bb2832a242c3af063649e143f9c84f736d7c70c74090ebb9bd6e0630f6
r8-work/src/R8SDefs.lean  4c5ee6fdffc614e1ca9cae53af7442d970292829377964b7b3a7833fc9795cd6
r6-work/src/R6Trap.lean  c578252e7fa5062bf98502b30e45c65d4f2fc6f7eb23f5ba4948b70e12a21ff2
r6-work/src/R6Zero.lean  4fcd03ccca81ecbc83769d737b5a0a5b695273dcf381281ae7e7abbdc9a66720
r8-work/src/R8SVanish.lean  d7d2db3602efe524b5a2b393b2efeffea4cab9d1144703d832c771e178afeed5
r6-work/src/R6Arith.lean  7e05ce34753027e270ab75e061130b48e5c149ba74fb3f7a3e0d9a119ca08c4c
r6-work/src/R6Costs.lean  67980a065b77143822f2067ae0558d5676f4b1cd1d325320383d2ac60d1a3d44
r6-work/src/R6Master.lean  30fef75fcf578ebf142aa208f8b5f8921912b83de79ace639b092cf303a81a16
r6-work/src/R6Split.lean  a3c13ed4b9f30ba62dba9ca921f544f091485dcbd3e230d680cee50de301e8fb
r6-work/src/R6Joint.lean  1ba51591ec779bbc3c994e7bb3cc27fb58991a046a5bc179d4d4c58f75c957ec
r6-work/src/R6Row.lean  acd33f008e2218cede09f9199a900b9c983018facc0ae3ffd5f4a0e9ddf4036c
r6-work/src/R6Line.lean  1d36cbb2e1910be414aab5e5da2f41238b82b4349cd802e9ea9565474b448d81
r6-work/src/R6Diag.lean  92bc683505dafa1f1b3576c5c564e42e4dd32a1f28dd254b41a000db721bc011
r6-work/src/R6DiagArith.lean  3a04f1af54c343cb2190fc6ffa307f5550ce1cd4842be18bb2accc4a9d15bfcf
r6-work/src/R6DiagId.lean  84e6b2687330d627ebdf8f4122f5d864017b5373bb5ca3a15a7ed00031ee2e04
r6-work/src/R6DiagSound.lean  c0ffbdf77da767c0c899d52ada0d7f57e2df70504a4d8712f81c0142a64393ab
r6-work/src/R6Final.lean  b0a83e7846bc352aa657456cfdd6d5c579dbdd7c3c127263703426990949b9bc
r8-work/src/R8STest.lean  a1007a7b5fd024b8ec9c33cd9e5b550b3baa4eb33097252b3df19268fdaacb90
r8-work/src/R8SDefs2.lean  f2ade2b6f160e7cf2f3ad720db21689ea2b9d06c4387bb6fb3739309f7924e3e
r8-work/src/R8SPass.lean  45763257219c6573617f262337fd4a8e7853dd3e3a2f6c9be2b586859f12c0d4
r8-work/src/R8SRanks.lean  e262158ce9e077b59fd96ee2a45cbe015ca0a4ec8b0776594bff90a5468409cd
r8-work/src/R8SExtractCore.lean  1ede5a68e31b50e73d4f20ce661aedbe2b80578ea1f9a65df5146e158632f8da
r8-work/src/R8SExtract.lean  984540876f4025af79319dfba5c91a438292e1fe5a4849506727a39ce2d81150
r8-work/src/R8SFcut.lean  69aeabd4d6ee8323e2be08ab2a1633ab73ee8beb6daaf9901dfb26a45ae3b876
r8-work/src/R8SFinal.lean  5520ee70b81ead3d3af3bbd3374a955d2dc912126267e0abbf0093b1d5a05ff4
r6-work/src/R6Enc.lean  a57b239e4734965f63e88b0ef02b26b976b901b3a453e888620e6f25955c712b
r8-work/src/R8SCheck.lean  3ac0573fa2a5e4779abc069f310b35252803a86fd04dd8c110fa9333c068bc06
r8-work/src/R8SData.lean  7a898962451e72457f2b9966774f9dece108bde2517cc7b90b8ddff73f4bb398
r8-work/src/R8SDataOK.lean  505a36cf8bdd6708cf8ea840a7f41bee9f0eb2fcc5fbf90f6bbdb2f1c3684b9c
r8-work/src/R8STab_0.lean  d48e8b396197bd30e9a233da83183af312d82a7b4cbb85065dca7b7a74dc02b8
r8-work/src/R8STab_1.lean  f3a98d073bb70cd92c64e033b9075d17e5fa5691229f5d38a3089938a865f1fc
r8-work/src/R8STab_2.lean  d4c77051e119eeff84bfdf0848f205d2378d36bb9839611a44d3dc126f11ade4
r8-work/src/R8STab_3.lean  f1bcce442c737de16d2704d059ee7e41ca72a3071553a0d15c4012444b00f18a
r8-work/src/R8STab_4.lean  881652e0fd77b2885aa7d7e61cbb5b4c60b07e8d86b9bf0eee498272ad7f499a
r8-work/src/R8STab_5.lean  ee9c5f5bbc05cd6226a22f71fa9130a2ee66d2f1d75a3d7a86f1db06e0804960
r8-work/src/R8STab_6.lean  4542feaef6b1a57186d124a77910513016f75aec82543196414602c7254ee668
r8-work/src/R8STab_7.lean  8c8595787fbeccd266957100f0e803a07bce4e486377e461585fd7ee3dc32fe2
r8-work/src/R8STab_8.lean  1cc94db7f73494c4ab902d65a7d0cde08a2a2a98ca1c54077f106e5117e06ffa
r8-work/src/R8STab_9.lean  17a07a7e1ba034e0875d476d1d22addd4148b78f18d702b323f7d5c3c1135342
r8-work/src/R8SRows_0.lean  a612da3f4936404b160cb03abba66cfe5c600c1b11551f0e1a204463aecdd291
r8-work/src/R8SRows_0_z.lean  1cb690a663252895fdeec4204f4a3f5bf574fd39a1dfb145f01d9b5780f6e15b
r8-work/src/R8SRows_0_e.lean  b8488f5c17a9f27f5165efa6d4f979bb3bb3995e32ffdc2025491b7711e7758c
r8-work/src/R8SRows_1.lean  f41932437427618aa8cd43f6d9069fa29ea9f3445c659263684c868ce15a8d64
r8-work/src/R8SRows_1_z.lean  514ff4838b825e481fb97a78e8774fb19673f51aef6eef555b279a5cd5625e09
r8-work/src/R8SRows_1_e.lean  32c7f9bb7dd97c200cc22b745033b81964671c954364d3f7ad1db38aab829575
r8-work/src/R8SRows_2.lean  fa3d134ee0809482cf004074c0987cb5ae46bf125de431108cfba8f6d3ff53c8
r8-work/src/R8SRows_2_z.lean  d8c0bd90eb75b7dce942543613df7efed24265278908b1418d958cc7acba3300
r8-work/src/R8SRows_2_e.lean  f2480ec3b728a2838684d8e5b7252025640bd4c4cc56b3a606515c0cd6c0c033
r8-work/src/R8SRows_3.lean  205b569379497878324af155b5d61f13e4bbaebfa04ca7ae5cdd103050447e49
r8-work/src/R8SRows_3_z.lean  d671763e59275180beb7a3c6648575ad7de744e6cc9f9d873c2b49d5eeb2ad80
r8-work/src/R8SRows_3_e.lean  6f7119b426ef70e573a70cfae21fa94720bba85a0a950bd125d03e55efa4a351
r8-work/src/R8SRows_4.lean  06bf6717b158b23f3adc45284a53e6cb496cb9a1d7d08c07ec8ad88e434a8ad0
r8-work/src/R8SRows_4_z.lean  f34fc9131ed3b3ad341aa684e275131c1c75118e638a810d5bd1153bf9c6dcc8
r8-work/src/R8SRows_4_e.lean  b5ca83d3428f1235b835a57edeff2b5b772b1b9e18f0fdaaf91f52daadb71394
r8-work/src/R8SRows_5.lean  7b8b26da96fd77d22737704b19e104938c025d457678b86ae8163a3e4c400e0e
r8-work/src/R8SRows_5_z.lean  175757cf52814062b215910aa5b73add6a18bf52c1958bd2c4527413aea6abde
r8-work/src/R8SRows_5_e.lean  f860dd98f63fda8328c24ce62e2e5b43836f49420c7b20ab9db72f7efaadf0a9
r8-work/src/R8SRows_6.lean  7180b9a23d4b56a082486fd55bcfcbeeef7904012fcd0fa484677981aaa5cc31
r8-work/src/R8SRows_6_z.lean  69fb0420ce40514537458547b613880b0eecd4331fdf507c0998804040d2fe6d
r8-work/src/R8SRows_6_e.lean  030ca4af2fba5453508b48f44a189c98e8ad40a02f37c34dfe38f6d0c9b76ef0
r6-work/src/R6EncSound.lean  36d3f7f7ecef189f46097bdf7460da5fe8c0e3727b280afa58662ab61dd3fcfd
r8-work/src/R8SCheckSoundA.lean  a5dbe5d60bdb582730fe10db7740994e0273f1c0f7d1cc023edd68c9bfb24c2d
r8-work/src/R8SCheckSoundB.lean  e85206224532c6578e35c28d2127cfbc7bf23c31d524b33402af854a02f811a4
r8-work/src/R8SCheckSoundC.lean  66de524045e266f65cdfac356e622546df4a8a795c08635386926308c8ba03a6
r8-work/src/R8SLedgerRows.lean  ee07fbec3db62b0cdb6cf2735a44a85317868bde0006eb6e67d16ef0a0a491b5
r8-work/src/R8SM3H.lean  0336455a7cf68adc4a74f18f40a325b256c73588de3629d47286932db51403ce
r8-work/src/R8SMiddle.lean  66a4df827e7dd647a27c0fede93c37d7fe786fd7724d49e5bc356e0cceab1702
r8-work/src/R8SPair.lean  e1de1b864cddaa470990ebcea9c5495a4d7468a733d8d5cb585e7bf3d5b70b37
r8-work/src/R8SCross.lean  955707704047ab7492cd1ff1d5b4c3788e859a024cdf6fdcde750eefb7ee9cc9
r8-work/src/R8SCrossStage.lean  0bf7e56ec426ab9613ff1ad7d5f7fc3bcb2055bfd6ff8682d620df6c238e0f55
r8-work/src/R8SM3.lean  6a25d728f604251f38ee0778880b47bc1a7be44ad315fc86c32c26ac393bc6ed
r8-work/src/R8SCheckM3.lean  3f071c21da1d1f90b01b4aadc8d0f07dd11cd854517443baa1b3b403040b52ef
r8-work/src/R8SCheckM3.lean  3f071c21da1d1f90b01b4aadc8d0f07dd11cd854517443baa1b3b403040b52ef
r8-work/src/R8SLink.lean  9d78520aa62d63d4572594c676151f8aef52bf235957d7825a24a5d5cea48301
```
