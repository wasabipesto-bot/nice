# NOTES-INT13: rounds 13, 14 (and 15, on the director's word) into the package; `Remaining19` (and `Remaining20`)

Started 2026-12-25 01:36:59 UTC (`date -u` on ivory). Brief: `F12S/BRIEF-INT13.md` (procedure of `F12S/BRIEF-INT11.md`);
pattern: `NOTES-INT12.md`. The package is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named
hypotheses; it is **not a Lean proof of conjecture 12**. No audited file is edited; nothing is pushed; nothing is
written under `/tmp` or `/dev/shm` on ivory; on ivory I write only in `F12S/conj12s/`, on eventeo only in
`~/research/f12s-int13/`.
STATUS OF THIS FILE: complete for this leg (§§1–11), for the integration auditor; written last at Fri Dec 25 05:44:53 AM UTC 2026 (`date -u`).

## 1. What is integrated (so far)

- **Round 13:** `F12S.R13.c12_40_R13 : F12S.R13.Field40` (`R13/R13F1Field.lean`), `Field40 := ∀ i, 21 ≤ i → i ≤ 57 →
  NoTwoRun (9 * 2 ^ i + 1)` (`R13/R13Defs.lean` l. 28). Audit `AUDIT-R13.md` (byte-identical copy, sha256
  `f7d97fde…`), phase 2: VERIFIED WITH RESERVATIONS R1, R2. R1 (`chkT_sound`, `chkU_sound` only definitionally the
  frozen types: core's `instPowNat` against Mathlib's `NPow.toPow` in `2 ^ i`) stands unrepaired by the director's
  decision.
- **Round 14:** `F12S.R14.c12_41a_R14 : F12S.R14.Half41a` (`R14/R14F1Field.lean`), `Half41a := ∀ i, 23 ≤ i → i ≤ 57 →
  NoTwoRun (3 * 2 ^ i + 1)`, one HALF of the field `c12_41` (`Field41 := ∀ i, 23 ≤ i → NoTwoRun (3 * 2 ^ i + 1)`,
  `R14/R14Defs.lean`). Audit `AUDIT-R14.md` (sha256 `4ca2e4eb…`), phase 2: VERIFIED WITH RESERVATIONS R1. Round 14
  discharges no field by itself; the field `c12_41` waits for round 15 (`c12_41_R15 := c12_41_of_halves c12_41a_R14
  c12_41b_R15`, in round 15's `R15F9Field`). Round 14's stubs `R15F9Half`/`R15F9Field` are NOT carried (they are not
  in `r14-work/src/`; the package will take both from round 15's sources).

## 2. Byte identity (`int-tools/copy13.py`, 2026-12-25 01:38 UTC; load 0.12)

Every source checked against its auditor's list before copying, each copy after; no mismatch, no name clash.
- `R13/` (266 files): the 92 of `r13-work/src/` (= `audit19-work/p2/ivory-src.sha256`: 54 hand-written leg and check
  modules, 37 glue modules, `R13Fin`; the glue and `R13Fin` also agree with `gen.sha256`); from
  `audit19-work/p2/gen/` (= `gen.sha256`; the 169 run modules also = `runs-sources.sha256`): the 169 run modules,
  `R13Chk.lean` (`4ec31ab3…`), and the three text files `exc.lean.txt`, `order.txt`, `runs.txt` (in `R13/gen-text/`);
  `R13Defs.lean` from `F12S/sketch/round13/` (= `extra-src.sha256`, `ac8f0c60…`). 263 Lean modules.
- `R14/` (114 files): the 114 of `r14-work/src/` (= `audit20-work/p2/integration-src.sha256`): 51 run modules, 35 glue
  modules, 26 others (19 legs, `R14Chk` `67ec3131…`, `R14Defs`, `R14Fin`, `R14F1Field`, `R14Check`, `R14Dump`,
  `R14Axioms`), and `runs.txt`, `order.txt` (in `R14/gen-text/`). 112 Lean modules.
- Families: round 13 runs 169, glue 37, the rest copied; round 14 runs 51, glue 35. Generated families are copied
  from the audited sources of record (the auditors regenerated them byte for byte: round 13 211 files, round 14 90).
- Left out: nothing. `R14Axioms` (a pure check file, may be left out) is kept: it compiles cheaply and its one axiom
  line is checked by the build. All 25 round-13 check files and `R13Check` are kept, as the auditor compiled them.
- `R13/SHA256SUMS`, `R14/SHA256SUMS` (origin and family above each hash), `sha256sum -c`: OK.

## 3. Stage 19 (`int-tools/gen_remaining13.py`, from `gen_remaining12.py`, which stays)

`F12S/Remaining19.lean`: 12 fields, `Remaining18` minus `c12_40`; `remaining18_of_remaining19` bare projections
except `c12_40 := F12S.R13.c12_40_R13` (l. 81); `remaining19_of_remaining18` bare projections; `conj12_of_remaining19 R
:= conj12_of_remaining18 (remaining18_of_remaining19 R)`. Imports `F12S.Remaining18`, `R13F1Field`. Fields: `c12_1 c12_9
c12_44 c12_15E c12_16 c12_13 c12_64 c12_65o c12_67 c12_68 c12_41 c12_35`. Stages 12–18 regenerate unchanged
(`int-tools/stages11.sha256` OK; `Remaining19` appended there).

## 4. Build files (prepared; the build waits)

Previous files kept as `.prev13` (`build-all.sh`, `CheckAll.lean`, `README.md`, `int-tools/toposort.py`, `build11.py`,
`lanes11.py`, `gen_build_all11.py`, `gen_readme12.py`, `gen_remaining12.py`). One-off patch:
`int-tools/int11-evidence/patch_int13.py`.
- Module tables (`toposort.py`, `lanes11.py`, `build11.py`) know `R13/`, `R14/`, `R15/`. `toposort --check`: 1,473 files,
  none missing, none extra, no order violation.
- `build-all.sh` (by `gen_build_all11.py`): rounds 13 and 14 in a dependency order of their imports, `F12S.Remaining19`
  after round 13's last module; default `INTDIR` = `~/research/f12s-int13`; source hash check includes `R13`, `R14`;
  AXCHECK adds `F12S.Remaining19:2`, `R13Check:38`, `R14Axioms:1`.
- Lanes from the auditors' logs (`int-tools/int11-evidence/r13a-*.log`, `r14a-*.log`): the 169 + 51 run modules and the
  two checkers `R13Chk`, `R14Chk` are Mathlib-free (they import only `R13Chk`/`R14Chk`, which import only core) with
  recorded peaks ≤ 1,372 MB: they go to the LIGHT lane, outside the lock, as the auditors' runner ran them; the
  Mathlib-side modules (legs, glue, `R13Fin`/`R14Fin`, fields, checks; peaks ≈ 6.5–6.7 GB) one at a time under the lock.
- `build11.py` can now run TWO lane-B workers (`B11_LANESB=2`) with a chosen scope limit (`B11_BMEM`), defaults 1 and
  3000M as before. For this build I propose 2 workers at `MemoryMax=2000M` (the auditors' runner cap was 2,000 MB,
  three lanes): at most three Lean processes, worst ≈ 2 × 1.4 + 7.9 GB.
  [Correction 2026-12-25T17:28:36Z (`date -u`), after `AUDIT-INT13.md` reservation 2: the proposal `B11_BMEM=2000M` holds only for
  the incremental runs, which compiled no module above 2,000 MB. For a rebuild from empty it is wrong: in the
  integration auditor's from-empty build 57 light modules used more than 2,000 MB (largest `R6Check69N4T`, 2,557,672
  KiB). The working setting is `B11_BMEM=3000M`, the default.]
- Not yet: `CheckAll.lean` and `gen_readme13.py` (on the director's word, with round 15).

## 5. Quick compile of `Remaining19` (eventeo `~/research/f12s-int13/`)

Hold file `~/research/keep-up.f12s-int13` created 01:39 UTC before the first compile. Tree: the 1,537 files of
`int-tools/ship13.list` shipped (`int-tools/ivory-src13.sha256`, `sha256sum -c` OK), INT12's compiled `build/` and
`logs-all/` copied from `~/research/f12s-int12/`, `prev-int12.log` = INT12's `prev-int11.log` + `build-incr.log`. Round 13's
compiled modules copied read-only from its auditor's tree (`~/research/f12s-r13-audit/runs/*.olean`,
`build/R13*.olean`, 264 files) into `quick/build/`; `LEAN_PATH` = `leanpath.txt` : `build` : `quick/build`. Under the lock,
01:39:59–01:40:12 UTC: `F12S/Remaining19.lean` **exit 0**, 5.2 s, 6.80 GiB; `conj12_of_remaining19` and
`remaining19_of_remaining18` depend on exactly `[propext, Classical.choice, Quot.sound]` (log `quick/Remaining19.log`).
`quick/build/` removed afterwards (01:40 UTC). The tree takes 1.2 GB (`du -sh`, 01:40 UTC). Nothing of mine runs there.

## 6. First incremental run (rounds 13, 14, `Remaining19`; director's word of 01:41 UTC)

- **New code of this leg, to be tested by the integration auditor in the rebuild from empty:** the second lane-B worker
  of `int-tools/build11.py` (`B11_LANESB=2`) and the configurable scope limit (`B11_BMEM`); with the defaults (1 worker,
  3000M) the driver behaves as in INT11/INT12.
- Started 2026-12-25 01:42:25 UTC in `~/research/f12s-int13/`: `INTDIR=$HOME/research/f12s-int13
  B11_INCREMENTAL=$HOME/research/f12s-int13/prev-int12.log B11_LANESB=2 B11_BMEM=2000M nohup setsid ./build-all.sh`,
  PID 170271 in `build-incr.pid`, driver PID 170297 (logged). Load 2.88 and 14.2 GB available at the start.
  1,097 modules up to date, **376 to compile**: 223 light (the 169 + 51 run modules, the checkers `R13Chk`, `R14Chk`, and the core-only `R13S0Eq`;
  two lane-B workers at MemoryMax=2000M, lane A helping when no locked module is ready) and 153 under the lock, one at
  a time (the other modules of rounds 13 and 14 and `F12S.Remaining19`). End marker: the line
  `build-all.sh end <time> status <n>` in `~/research/f12s-int13/build-incr.log`.

## 7. Result of run 1 (checked 2026-12-25 05:03 UTC; log copied to the package as `build-incr13a.log`)

- `build-all.sh start 2026-12-25T01:42:25Z` … `build-all.sh end 2026-12-25T04:00:31Z status 0` (2 h 18 min). 1,097 up
  to date, **376 compiled, 376 lines `exit 0`, no other result line**; no log of the 376 with "declaration uses 'sorry'"
  or "error"; sources unchanged after the run (`sha256sum -c` OK); at most 3 Lean compiles at once.
- By lane (my parse of the log): lane A (lock) 153 modules, 1,178 s of compile, longest `R13A6Odd` 47.9 s, peak
  6.78 GiB (`F12S.Remaining19`); lane B 78 modules, 8,179 s, longest `R13Run3_57` 237.5 s, peak 1.34 GiB; **lane B2
  (the new second worker) 81 modules, 8,190 s, longest `R13Run3_23` 229.2 s, peak 1.30 GiB**; lane A on light modules
  outside the lock 64, 7,097 s, peak 1.31 GiB. The 2000M scope cap was never reached. 22 lock acquisitions; 47 monitor
  lines, lowest `MemAvailable` 12,125 MB.
- Axiom check: every file OK, among them `F12S.Remaining19` (2 lines, exactly the three), `R13Check` (38: 35 exactly
  the three, 3 a proper subset), `R14Axioms` (1, exactly the three).
- Warnings (`int-tools/int13-evidence/run1-warnings.txt`): five modules, all known from the audits: `R13A1Red` 2,
  `R13A7Even` 2, `R14A1Red` 2, `R14A7Even` 2 (unused frozen hypotheses), `R14A6Odd` 4 (deprecations).

## 8. Round 15 and stage 20 (director's word of 2026-12-25 ~05:00 UTC; round 15 audit FINAL, VERIFIED WITH RESERVATIONS)

- Copies (`int-tools/copy13.py`, round-15 section added; 05:03:57 UTC): the 36 files of `r15-work/src/`, each equal to
  `F12S/audit21-work/p2/integration-src.sha256` before and after copying: **36 of 36**; no name clash; `R15/SHA256SUMS`.
  `R15F9Half` (round 15's, replacing round 14's stub, which was never copied) and `R15F9Field` (round 14's file
  unchanged) come from round 15's sources. Kept: the check files `R15Check`, `R15Dump`, `R15Axioms` (the last is
  axiom-checked by the build). `R15Local`'s first line names its contributor and a model: copied unchanged.
  Rounds 13 and 14 were re-verified by the same run of the script (266 and 114 files equal). `AUDIT-R15.md` copied
  byte-identical (sha256 `e907d8c2…`).
- Stage 20 (`int-tools/gen_remaining13.py`): `F12S/Remaining20.lean`, 11 fields `c12_1 c12_9 c12_44 c12_15E c12_16
  c12_13 c12_64 c12_65o c12_67 c12_68 c12_35`; `c12_41 := F12S.R14.c12_41_R15` (l. 78); `conj12_of_remaining20 R :=
  conj12_of_remaining19 (remaining19_of_remaining20 R)`; imports `F12S.Remaining19`, `R15F9Field`. Stages 12–19
  regenerate unchanged (`int-tools/stages11.sha256` OK; `Remaining20` appended).
- `CheckAll.lean` (previous `.prev13`): "twenty-two forms"; the field links for `c12_40`/`Field40` and
  `c12_41`/`Field41` as four `example`s; 6 `#check`; 14 more `#print axioms` (stages 19, 20 and their maps,
  `c12_40_R13`, `chkT_sound`, `chkU_sound`, `fin13`, `c12_41a_R14`, `c12_41b_legs`, `c12_41b_R15`, `c12_41_R15`): 181 lines.
- `int-tools/gen_readme13.py` (from `gen_readme12.py`, which stays; one-off patch
  `int-tools/int11-evidence/patch_readme_int13.py`): stages 19, 20; paragraphs for round 13 and for rounds 14–15 with
  the reservations and "not covered" lists in the auditors' words; round 13's R1 as its auditor states it; Round 4's
  "others" now 8 (`c12_40`, `c12_41` proved); the generator names itself. README regenerated after the run.
- Build files: `build-all.sh` (1,510 modules, `toposort --check` clean): round 15 in its auditor's chain order after
  rounds 13–14, then `F12S.Remaining20`; source hash check includes `R15`; AXCHECK adds `F12S.Remaining20:2`,
  `R15Axioms:2`. All round-15 modules go under the lock (they import Mathlib; auditor's peaks 6,557–6,903 MB, 383 s in
  all, `int-tools/int11-evidence/r15a-compile-times.tsv`).
- **Run 2** started 2026-12-25 05:06:15 UTC (run 1's log kept on eventeo as `build-incr-run1.log`, `prev-int13a.log` =
  `prev-int12.log` + run 1): `INTDIR=$HOME/research/f12s-int13 B11_INCREMENTAL=$HOME/research/f12s-int13/prev-int13a.log
  B11_LANESB=2 B11_BMEM=2000M nohup setsid ./build-all.sh`, PID 180957 in `build-incr.pid`, driver PID 180985.
  **1,472 modules up to date, 38 to compile**, all under the lock, none outside it: the 36 of round 15,
  `F12S.Remaining20`, `CheckAll`. End marker: `build-all.sh end <time> status <n>` in `~/research/f12s-int13/build-incr.log`.

## 9. Run 2 stopped: duplicate declaration names between rounds 13 and 14 (diagnosis only, 2026-12-25 05:1x UTC)

- `build-incr.log` (run 2): the 36 round-15 modules exit 0; `F12S.Remaining20` exit 1, `import R14Run6_23_0 failed,
  environment already contains 'r6_23_3' from R13Run6_23_0`; `build-all.sh end 2026-12-25T05:12:45Z status 1`.
  `Remaining19` imports round 13 only, `R15F9Field` round 14 only, so `Remaining20` is the first module that imports
  both. My clash check of §2 compared module (file) names only, not declaration names: my slip.
- Extent (`int-tools/declscan13.py`, a source scan of `R13/`, `R14/`, `R15/` with namespaces tracked and comments
  removed; it does not see names made by macros, `deriving`, structure projections or equation lemmas; output
  `int-tools/int13-evidence/declscan13.out`): **296 names in 16 module pairs, all between rounds 13 and 14, all at the
  root namespace**: `R13Run6_{23,24}_k` against `R14Run6_{23,24}_k` (k = 0…7), theorems `r6_23_0` … `r6_23_147` and
  `r6_24_0` … `r6_24_147` (20 per pair, 8 in the last). None with round 15.
- Content: 0 pairs identical; 14 identical up to the round prefix (`R13Chk`/`R14Chk`, `R13K.chkU`/`R14K.chkU`, header
  text), 2 different (round 13's last file of each i has one more theorem, `r6_i_148`). Same parameters, but each
  calls its own round's checker on its own base (9·2^i + 1 against 3·2^i + 1): different data, not interchangeable.
- References: only the glue of the same round and exponent (`R13Glue_23/24`: 421 each; `R14Glue_23/24`: 148 each).

## 10. Repair (b) on round 14's side (director's decision) and the whole-package scan

- **The script** `int-tools/ns14.py` (input: the 18 pristine round-14 files, kept in `int-tools/ns14-pristine/` with
  their `SHA256SUMS`, each refused unless equal to `F12S/audit20-work/p2/integration-src.sha256`; re-runnable from
  them): wraps `R14Run6_{23,24}_k` (k = 0…7) in `namespace R14Runs6` (inserted before the first `theorem` line, l. 3) …
  `end R14Runs6` (appended as the last line), and adds `open R14Runs6` after the last `import` line of `R14Glue_23` and
  `R14Glue_24` (l. 11). The name `R14Runs6` occurs in no other file of the package or of the round folders. It checks
  for each file that removing exactly the inserted lines gives the pristine text back, and prints the pristine hash,
  the new hash and the inserted lines (`int-tools/int13-evidence/ns14.out`). Run 2026-12-25 05:2x UTC (my call; load
  0.03).
- **Round 14 against its auditor's list:** 96 of 114 files equal (94 Lean modules in `R14/` and the list's two text
  files `order.txt`, `runs.txt`, which are kept in `R14/gen-text/`); 18 differ by
  exactly the script's lines (16 × 2 lines, 2 × 1 line). `R14/SHA256SUMS` regenerated by `int-tools/copy13.py` (the 18
  marked "int-tools/ns14.py from … (pristine sha256 …)"); rounds 13 and 15 untouched and re-verified by the same run
  (266 and 36 files equal to their lists); all four `sha256sum -c` OK. The 18 in round 14 no longer carry the
  auditor's bytes; the pristine copies do.
- **What the integration auditor has to check:** that the diff of each of the 18 against the pristine copy is only the
  script's lines (re-run `ns14.py`, compare); that `Half41a`, `Field41`, `c12_41a_R14`, `c12_41_R15` and round 14's
  frozen statements are unchanged at the term level (the run theorems are now `R14Runs6.r6_i_k`, same types); the
  axioms; and the second kernel over the final closure.
- **Whole-package scan** (`int-tools/declscan_all.py`, all 1,510 modules of `MODS`; the method and limits of
  `declscan13.py`, private declarations skipped; output `int-tools/int13-evidence/declscan_all.out`): 19,967
  declarations seen, 19,966 distinct names; the 296 round-13/14 clashes are gone; **one name is declared in two modules:
  `F12S.R6.C69.lenN_eq` in `R6Check69SoundC` (l. 15) and `R6Check69SoundN4a` (l. 127)**, with the same statement
  (`lenN l = l.length`) and, as far as the text shows, the same proof. Both are in `CheckAll`'s import closure (1,391
  modules; 30 modules have both in their closure, e.g. `R7M3`, `R7CheckAll`, `R8SCheckAll`, `CheckAll`), and every one
  of those compiled with exit 0 in the INT11 build of record, its audit's rebuild from empty and INT12/INT13 run 1.
  So Lean accepted this duplicate where it rejected `r6_23_3` (whose two statements differ: `R13K.chkU` against
  `R14K.chkU`); my reading is that Lean's import admits a duplicated theorem when both copies are the same, but I have
  not verified that rule in the Lean sources. I stopped and did not start run 3; the director accepted it as a known
  duplicate (his word, 2026-12-25 ~05:25 UTC).
- **Open point for the integration auditor (exact words of the director):** a duplicate public theorem of identical
  statement in two modules of round 6 (`F12S.R6.C69.lenN_eq`, `R6/R6Check69SoundC.lean` l. 15 and
  `R6/R6Check69SoundN4a.lean` l. 127), accepted by this Lean version (`leanprover/lean4:v4.36.0`) on import, present
  since INT11; the auditor says whether the second kernel's export carries it once or twice and whether anything
  depends on which copy is used. Round 6 is not changed.
- **Run 3** (director's word of ~05:25 UTC): run 2's log kept on eventeo as `build-incr-run2.log`; the 19 changed
  files shipped (`int-tools/ship13c-changed.list`, hashes `int-tools/ivory-src13c.sha256`, OK on eventeo);
  `prev-int13b.log` = `prev-int13a.log` + run 2. Started 2026-12-25 05:25:21 UTC, `INTDIR=$HOME/research/f12s-int13
  B11_INCREMENTAL=$HOME/research/f12s-int13/prev-int13b.log B11_LANESB=2 B11_BMEM=2000M nohup setsid ./build-all.sh`,
  PID 181741 in `build-incr.pid`, driver 181768: **1,483 up to date, 27 to compile** — 16 outside the lock (the
  wrapped run modules) and 11 under it (`R14Glue_23`, `R14Glue_24`, `R14Fin`, `R14F1Field`, `R14Check`, `R14Dump`,
  `R14Axioms`, `R15F9Field`, `R15Axioms`, `F12S.Remaining20`, `CheckAll`). End marker: `build-all.sh end <time>
  status <n>` in `~/research/f12s-int13/build-incr.log`.

## 11. Result and final state (checked Fri Dec 25 05:44:53 AM UTC 2026)

- **Run 3** (`build-incr13c.log` in the package, sha256 `c370de1a…`): `build-all.sh end 2026-12-25T05:35:08Z status 0`;
  1,483 up to date, **27 compiled, 27 lines `exit 0`, no other result line**; no log of the 27 with "declaration uses
  'sorry'" or "error"; sources unchanged after the run (`sha256sum -c int-tools/ivory-src13c.sha256` OK on eventeo).
  Axiom check: every file OK; `CheckAll` **181 lines: 173 exactly `[propext, Classical.choice, Quot.sound]`, 5 a proper
  subset (`F12S.R6.rows69_survData`, `F12S.R7.h9_rs9` `[propext]`; `F12S.R9.l6_cover`, `F12S.R13.chkT_sound`,
  `F12S.R13.chkU_sound` `[propext, Quot.sound]`), 3 none** (`F12S.R7.LC9.cover63_rows69`, `pp9_eq`, `cls9_eq`);
  `F12S.Remaining20` 2 lines, `R14Axioms` 1, `R15Axioms` 2, each exactly the three. `#check`: **`conj12_of_remaining20 :
  Remaining20 → Niceness.conj12`**, `R13.c12_40_R13 : R13.Field40`, `R14.c12_41a_R14 : R14.Half41a`, `R14.c12_41b_R15 :
  R14.Half41b`, `R14.c12_41_R15 : R14.Field41`; the four field-link `example`s (`c12_40`/`Field40`, `c12_41`/`Field41`)
  elaborate; axioms exactly the three for both stages, their maps, `c12_40_R13`, `fin13`, `c12_41a_R14`, `c12_41b_legs`,
  `c12_41b_R15`, `c12_41_R15`. Output: `int-tools/int13-evidence/CheckAll.log`.
- **The three runs of INT13** (eventeo `~/research/f12s-int13/`, incremental on INT12's compiled tree; none is a run of
  record): run 1 01:42:25–04:00:31 UTC, 376 modules (rounds 13, 14, `Remaining19`), status 0 (`build-incr13a.log`); run 2
  05:06:15–05:12:45 UTC, round 15's 36 exit 0, `F12S.Remaining20` exit 1 (duplicate names, §9), status 1
  (`build-incr13b.log`); run 3 05:25:21–05:35:08 UTC, 27 modules after the repair, status 0 (`build-incr13c.log`).
- **Every module of `build-all.sh`'s 1,510 has a last compile with exit 0** (`int-tools/MANIFEST-INT13.tsv`, by
  `int-tools/manifest_int11.py --out MANIFEST-INT13.tsv`, sha256 `210cd94f…`): 904 in INT11's from-empty
  `build-all.log`, 37 in INT11's `build-incr.log`, 155 in `build-incr12.log`, 353 in run 1, 34 in run 2, 27 in run 3.
- **Final theorem:** `F12S.conj12_of_remaining20 : F12S.Remaining20 → Niceness.conj12`, 11 hypotheses `c12_1 c12_9
  c12_44 c12_15E c12_16 c12_13 c12_64 c12_65o c12_67 c12_68 c12_35` — a Lean check of the assembly of conjecture 12 from
  these hypotheses, **not a Lean proof of conjecture 12**. The integration of rounds 13 to 15 is NOT audited.
- **Ivory and eventeo identical in sources:** `int-tools/ivory-src13c.sha256` (1,575 files: the 1,510 `.lean` files of
  the build, hash lists, generators, text files, scripts the build uses) checked on both machines: 1,575 OK on each;
  1,510 `.lean` files outside `build/`, `int-tools/`, `l0a-tools/` on each side.
- **README** regenerated by `int-tools/gen_readme13.py` (status `int-tools/status13.txt`; previous README
  `README.md.prev13`): headline, 11 hypotheses, the reservations of rounds 13–15 in the auditors' words, round 13's R1,
  and a plain paragraph on the 18 round-14 files changed by `ns14.py` and why; it does not call the INT13 integration
  audited. Byte-identity lists per round: round 13 `F12S/audit19-work/p2/` (`ivory-src.sha256`, `gen.sha256`,
  `runs-sources.sha256`, `extra-src.sha256`); round 14 `F12S/audit20-work/p2/integration-src.sha256` (96 of 114 equal,
  18 = pristine copies in `int-tools/ns14-pristine/`); round 15 `F12S/audit21-work/p2/integration-src.sha256` (36 of 36).
- **New code since INT12's audit:** in `int-tools/build11.py` the second lane-B worker (`B11_LANESB`, at most 2) and the
  scope limit `B11_BMEM` (used here: 2 and 2000M); `int-tools/ns14.py`; `copy13.py`, `gen_remaining13.py`,
  `gen_readme13.py`, `declscan13.py`, `declscan_all.py`; table entries for `R13/`–`R15/` in `toposort.py`, `lanes11.py`,
  `gen_build_all11.py`.
- **If I were the auditor, I would check first:** re-run `int-tools/ns14.py` from the pristine copies and diff the 18 files
  (only the namespace lines); `Remaining19`/`Remaining20` and the four link `example`s at the end of `CheckAll.lean`; the
  open point on `F12S.R6.C69.lenN_eq` (§10); then the from-empty build of the 1,510-module tree with `build-all.sh`
  (no `B11_*` set, or `B11_LANESB=2 B11_BMEM=2000M` to test the new lane) and the second kernel over
  `conj12_of_remaining20`.
  [Correction 2026-12-25T17:28:36Z (`date -u`), after `AUDIT-INT13.md` reservation 2: `B11_BMEM=2000M` is wrong for a rebuild from
  empty (57 light modules used more than 2,000 MB in the auditor's from-empty build, largest 2,557,672 KiB); to test
  the new lane use `B11_LANESB=2 B11_BMEM=3000M` (3000M is the default).]
- **Slips of this leg:** the declaration-name clash check came too late (§9: my §2 compared file names only); the first
  patch of the build tools broke an expression for a moment (§4); `copy13.py`'s clash check first counted the pristine
  copies as modules (§10); its summary line first called the 18 changed files "byte-identical" (corrected). Short
  edits of my own scripts on ivory ran as sub-second Python without the wrapper.
- Left on eventeo: `~/research/f12s-int13/` (the built tree, with `build-incr-run1.log`, `build-incr-run2.log`,
  `build-incr.log`); the hold file `~/research/keep-up.f12s-int13` stays for the auditor. Nothing of mine runs.


## 12. Notes after the integration audit (2026-12-25T17:28:36Z, `date -u`)

- `AUDIT-INT13.md` is final: VERIFIED WITH RESERVATIONS; the second kernel (nanoda) checked 95,755 declarations with no
  errors, only `propext`, `Classical.choice`, `Quot.sound` (its §11). The README states this (regenerated by
  `int-tools/gen_readme13.py`, which now holds the state paragraph itself).
- The recipe `B11_BMEM=2000M` of §4 and §11 is corrected in place by dated notes (reservation 2): use 3000M.
- The auditor's remark on `int-tools/build11.py` (§5 of the audit): the "test hook only" comment that belongs to
  `B11_LEAN` stands at the end of the `assert NB` line. **The driver itself is not edited**: it is among the files the
  audit pinned; the remark is recorded here only.