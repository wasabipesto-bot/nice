# F12S `conj12s`: integration audit of round INT13 (`Remaining19`, `Remaining20`; final theorem `conj12_of_remaining20`)

The package is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from 11 named hypotheses. It is
**not a Lean proof of conjecture 12**.

This audit was done by an independent auditor working alone. I wrote none of the audited files. My evidence is in
`F12S/audit22-work/`; my build is on eventeo in `~/research/f12s-int13-audit/`.

## State and next step

(2026-12-25 10:30 UTC, `date -u`.) **Phase 2 is done except item 7, the second kernel.**

nanoda was started by my driver at 10:06:52 UTC. It runs detached: PID 207916, one thread, an 8 h limit. At
10:22 UTC it was at 1.7 GB resident.
- Marker: `audit/cmp/NANODA-END` in my build folder. It is due at about 13:30–15:00 UTC (INT12's export of 935 MB
  took 2 h 30 min; this one has 1,027 MB).
- What remains for the last short job:
  - read the marker and nanoda's last line ("Checked N declarations with no errors" or what it says instead);
  - record the declarations it printed and the axioms it admitted in §7 and in reservation 7;
  - confirm that it ran on the export of my run of record (sha256 below);
  - make the verdict final and remove the hold file `~/research/keep-up.f12s-int13-audit`.

## 0. Verdict

**VERIFIED WITH RESERVATIONS, pending the second kernel** (reservation 7). Nothing else is open.

- **My rebuild from empty:** 1,510 of 1,510 modules exit 0, with no error and no sorry. All 23 axiom checks are OK, and
  the sources were unchanged after the run.
- **The final theorem:** `F12S.conj12_of_remaining20 : F12S.Remaining20 → Niceness.conj12`, Expr-identical, closed,
  one binder. Its axioms are exactly `[propext, Classical.choice, Quot.sound]`.
- **The hypotheses:** `Remaining20` has exactly the 11 fields `c12_1 c12_9 c12_44 c12_15E c12_16 c12_13 c12_64 c12_65o
  c12_67 c12_68 c12_35`. Each is Expr-identical to the field of the same name in `Remaining11` … `Remaining18`.
- **The two new discharges are exactly the audited stand-alone theorems:**
  - `c12_40 := F12S.R13.c12_40_R13 : Field40`;
  - `c12_41 := F12S.R14.c12_41_R15 : Field41`, which is `c12_41_of_halves c12_41a_R14 c12_41b_R15`.

  `Field40` and `Field41` are Expr-identical to the fields they fill.
- **Round 14's namespace change alters no statement.** Its 296 run theorems have exactly the types the round-14
  audit's compiled modules had, now under `R14Runs6.`. Round 14's glue uses only those, and round 13's glue only
  round 13's.

**Reservations:**
1. **Deviation from the audited bytes (recorded, harmless).** 18 files of round 14 differ from what its auditor
   checked. The 16 run files each gained `namespace R14Runs6` … `end R14Runs6`, and the 2 glue files each gained
   `open R14Runs6`. Nothing else differs, at byte level (§2) or term level (§3).
2. **The builder's rebuild recipe is wrong.** NOTES-INT13 §4 and §11 (l. 64, 237) recommend
   `B11_LANESB=2 B11_BMEM=2000M` for a rebuild from empty. In my from-empty build, **57 light modules used more than
   2,000 MB** (largest `R6Check69N4T` at 2,557,672 KiB, `R7Data9Eq` at 2,323,332 KiB). A 2000M scope would very
   probably kill them and stop the build. The builder's own runs were incremental and never compiled those modules.
   The working setting is `B11_BMEM=3000M` (my run, and the default). To be corrected in the notes; the README does
   not repeat the recipe.
3. **Duplicate declarations, accepted by Lean's import rule, no consequence (§4).** 46 constant names are declared in
   two to four compiled modules of `CheckAll`'s closure.
   - 45 are equation lemmas (`.eq_1`, `.eq_def`, …) that Lean generates on demand in each module that needs them.
   - One is the hand-written `F12S.R6.C69.lenN_eq` (`R6Check69SoundC`, `R6Check69SoundN4a`), whose two compiled
     copies have Expr-identical types.
   - Lean 4.36's import (`subsumesInfo` in `Lean/Environment.lean`) merges theorems of equal name, type, universe
     parameters and `all` list, and rejects anything else. This is exactly why round 13/14's `r6_23_3` failed: same
     name, different types.
   - The export carries `lenN_eq` once.
4. **Carried from the round audits, not re-judged:**
   - round 13: R1 (`chkT_sound`, `chkU_sound` are only definitionally the frozen types: core's `instPowNat` against
     Mathlib's `NPow.toPow`), R2 (sampled reading);
   - round 14: R1 (reading scope, rounds taken from audited trees);
   - round 15: R1–R3 (reading scope, trees taken over, the lower half rests on round 14's verdict);
   - rounds 11 and 12: raised `set_option` limits; round 12's false frozen K1 `count2` (not used).
5. **README remarks** (§8; none says more than is checked):
   - l. 194: the rebuild description still says the light lane takes "the light Mathlib-free modules of rounds 6 to
     9". It now also takes rounds 13 and 14's 220 run modules and their checkers, and it says nothing of the second
     worker.
   - The "Axioms" paragraph names `l6_cover` as the `[propext, Quot.sound]` case but not round 13's `chkT_sound`,
     `chkU_sound` ("Some results …", so incomplete rather than wrong).
   - The `AUDIT-R15.md` line of the audit list has a line break inside its bold verdict.
6. **`autoImplicit`:** the build uses bare `lean`, so the lakefile's `autoImplicit = false` is not applied. I
   elaborated `Remaining19`, `Remaining20` with it off: exit 0. I did not do this for the 415 round-13 to 15 files.
   The statements are compared at Expr level.
7. **Second kernel: pending** (State).

**What the result rests on (trusted, not audited here):**
- the round audits `AUDIT-R6.md` … `AUDIT-R15.md`, for the mathematics of each discharged field;
- Mathlib, taken built through `leanpath.txt`;
- the conjectures' author's package at the pinned rev;
- the Lean 4.36.0 kernel with its GMP arithmetic;
- nanoda, once it reports.

**The one sentence the public record may state (after the second kernel passes):** "The integration of rounds 13 to
15 (`conj12_of_remaining20`, conjecture 12's statement from 11 named hypotheses) was rebuilt from empty and verified
with reservations by an independent audit; it is a Lean check of the assembly, not a Lean proof of conjecture 12."

**Not covered:**
- the truth of the 11 hypotheses;
- the proof bodies of rounds 13 to 15 beyond kernel acceptance;
- the faithfulness of the round Lean to the written texts;
- the generators of rounds 13 to 15 (not run);
- `autoImplicit`-off elaboration of the round files;
- whether the 45 merged equation lemmas have equal *values* (Lean keeps one; proof irrelevance makes this immaterial
  for theorems).

## 1. Byte identity (`audit22-work/bytes.py`, `bytes.out`)

- **Against the INT12-audited snapshot `RECORDER-SCRATCH/conj12s-int12/` (1,319 files).** The package has 1,810 files
  (the builder's 1,809 and this report). **1,311 are identical** (1,098 `.lean`), **8 changed**, 491 new, 0 gone.
- **The diffs of all eight changed files, read whole** (saved as `audit22-work/diff-*.txt`):
  - `CheckAll.lean` (52 diff lines): only additions.
    - Imports: `F12S.Remaining19`, `F12S.Remaining20`, `R13S4Loops`, `R13Fin`.
    - The doc comment: "twenty-two forms" (correct: `conj12_of_inputs`, `_remaining`, `_remaining2` … `20` and
      `12_M3`), "nine theorems", "181".
    - The four link `example`s: `R.c12_40 : F12S.R13.Field40`; `{ R with c12_40 := F12S.R13.c12_40_R13 }`;
      `R.c12_41 : F12S.R14.Field41`; `{ R with c12_41 := F12S.R14.c12_41_R15 }`.
    - 6 `#check` and 14 `#print axioms`.
  - `build-all.sh` (35 diff lines outside `MODS`/`LIGHT`):
    - the default `INTDIR`;
    - `R13 R14 R15` in the hash check;
    - `AXCHECK`: `CheckAll:181`, `+F12S.Remaining19:2`, `R13Check:38`, `R14Axioms:1`, `F12S.Remaining20:2`,
      `R15Axioms:2`;
    - comments.

    `MODS` and `LIGHT` were checked by the driver's own assertions at start (every module once, in import order;
    LIGHT Mathlib-free) and by the build.
  - `int-tools/build11.py` (49 diff lines): the second lane-B worker and `B11_BMEM` (§5); the `R13`–`R15` table entries.
  - `int-tools/gen_build_all11.py` (43 diff lines):
    - rounds 13 and 14 in an import order computed by Kahn's algorithm, with `F12S.Remaining19` after round 13's last
      module;
    - round 15 in its `SHA256SUMS` order, then `F12S.Remaining20`;
    - the `AXCHECK` additions; the hash-check directories; the table entries.

    It only writes `build-all.sh`.
  - `int-tools/lanes11.py` (18 lines): reads the round 13/14 runner logs for recorded costs; table entries.
  - `int-tools/toposort.py` (8 lines): table entries.
  - `int-tools/stages11.sha256` (5 lines): the hashes of `Remaining19`, `Remaining20` added.
  - `README.md` (82 lines): §8.
- **New files outside `R13/`–`R15/` (64):** listed in `bytes.out`. They are:
  - the two stage files;
  - `NOTES-INT13.md`; `AUDIT-R13/14/15.md`;
  - the `.prev13` copies; `build-incr13a/b/c.log`;
  - `int-tools/`: `MANIFEST-INT13.tsv`, `copy13.py`, `declscan13.py`, `declscan_all.py`, `gen_readme13.py`,
    `gen_remaining13.py`, `ns14.py`, `ns14-pristine/` (18 + `SHA256SUMS`), `ship13*.list`, `ivory-src13*.sha256`,
    `status13.txt`, evidence and patch files;
  - this report.
- **Round 13:** 266 of 266 files equal `F12S/audit19-work/p2/` (`ivory-src`, `gen`, `runs-sources`, `extra-src`).
- **Round 14:** 96 of 114 equal `F12S/audit20-work/p2/integration-src.sha256`; the 18 of §2 differ.
- **Round 15:** 36 of 36 equal `F12S/audit21-work/p2/integration-src.sha256`.

## 2. Round 14's namespace change, text level

- **The pristine copies:** `int-tools/ns14-pristine/` (18 files) is byte-identical to `F12S/r14-work/src/` and to
  the audited list.
- **`ns14.py`, read whole.** It refuses non-audited input. It inserts `namespace R14Runs6` before the first `theorem`
  line and appends `end R14Runs6`; in the glue files it inserts `open R14Runs6` after the last `import`. It asserts
  that removing the inserted lines restores the pristine text.
- **My own diff of each file against its pristine copy** (`ns14-diff.out`): each run file has exactly two added
  lines, each glue file exactly one, and nothing is removed or changed. `R14Runs6` occurs in no other file.
- **Import closures from the sources** (`closure.py`, `.out`): `R14Glue_23/24` contain 5 round-13 modules but no
  `R13Run6_*`. Only `F12S.Remaining20` and `CheckAll` see both run families, and neither names a run theorem.

## 3. Round 14's change and the discharges, at term level (my build of record)

`audit22-work/Audit13b.lean`, compiled against MY `build/` under the lock, 10:23:44–10:27:28 UTC, exit 0, peak
9.4 GiB (output `Audit13b.out`, sha256 `bab692f9…`). It imports `CheckAll`, so it sees the whole package.
- **Which run theorems the glue uses:**

  | glue module | declarations | distinct run theorems used | namespace | declaring modules |
  |---|---|---|---|---|
  | `R14Glue_23` | 313 | 148 | all `R14Runs6` | `R14Run6_23_0` … `7` |
  | `R14Glue_24` | 313 | 148 | all `R14Runs6` | `R14Run6_24_0` … `7` |
  | `R13Glue_23` | 935 | 421 | all root | 22 modules `R13Run6_23_*` |
  | `R13Glue_24` | 935 | 421 | all root | 22 modules `R13Run6_24_*` |

  **No use resolves to the other round.** The environment holds 296 constants in `R14Runs6` and 842 root-level
  `r6_23_*`/`r6_24_*` (round 13's).
- **The 296 types against the round-14 audit.** I read the round-14 auditor's 16 compiled run modules
  (`~/research/f12s-r14-audit/runs/R14Run6_{23,24}_k.olean`, read only) with `readModuleData`. They hold 296 run
  theorems, and **all 296 have an Expr-identical type** (and equal universe parameters) in `R14Runs6.*` in my build.
  0 differ, 0 missing. So the statements are those the round-14 audit accepted, up to the new name.
- **The discharge theorems** (`Audit13.lean`, in my driver's lock hold 10:04:40–10:04:57 UTC, exit 0; output
  `Audit13.out`, sha256 `254eb1ff…`):
  - every `AUDIT` check is true (63 lines), and the six negative controls are false;
  - `F12S.R13.Field40`, `F12S.R14.Field41` (values) are Expr-identical to `Remaining11.c12_40`, `c12_41`;
  - `c12_40_R13 : Field40`, `c12_41a_R14 : Half41a`, `c12_41b_R15 : Half41b`, `c12_41_R15 : Field41`,
    `c12_41_of_halves : Half41a → Half41b → Field41`;
  - `#print` shows `Half41a := ∀ i, 23 ≤ i → i ≤ 57 → NoTwoRun (3 * 2 ^ i + 1)`,
    `Half41b := ∀ i, 58 ≤ i → NoTwoRun (3 * 2 ^ i + 1)`, `Field40`, `Field41` as in the round audits.

## 4. Duplicate declarations (item 3)

`Audit13b.lean` read the compiled `.olean` of every non-library module in `CheckAll`'s closure (1,394 modules, 46,091
constant entries, 46,031 distinct names). Results:
- **46 names are declared in more than one module** (`duplicates.txt`): 36 in two, 6 in three, 4 in four.
- **45 of them are equation lemmas** (`.eq_1`, `.eq_def`, e.g. `F12S.cdiv.eq_1` in `F12S.C70.Bridge` and
  `F12S.Endpoints`). Lean generates these on demand in each module whose proof unfolds the definition.
- **One is hand-written: `F12S.R6.C69.lenN_eq`.**
  - Both `R6Check69SoundC` and `R6Check69SoundN4a` contain it as a compiled theorem with no universe parameters and
    Expr-identical types: `∀ {α : Type} (l : List α), lenN l = l.length`.
  - Both lie in `Remaining20`'s and `CheckAll`'s closures. By the sources, 30 modules have both in their closure
    (`closure.out`).
  - The environment holds one constant, attributed to `R6Check69SoundC`.
  - 13 constants use it, all in rounds 6 to 8 (e.g. `F12S.R6.C69.tabOK_sound`, `F12S.R8.NY.tab_bms64`).
- No package name is attributed to a module other than its declaring ones (0), so there is no clash with Mathlib.
- **Why Lean 4.36.0 accepts it.** `finalizeImport` in the toolchain's `Lean/Environment.lean` (l. 2697–2708) calls
  `subsumesInfo` (l. 2633). A name already present is accepted when both are theorems with the same name, Expr-equal
  type, equal `levelParams` and equal `all` list; the later copy replaces the stored one. Otherwise import throws
  "environment already contains". The source comment: "We allow different modules to prove the same theorem …
  Remark: we do not check whether the theorem `value` field match … relies on … proof irrelevance". This is why the
  two `lenN_eq` pass and round 13/14's `r6_23_3` (different types) failed.
- **What the second kernel sees.** The export of `conj12_of_remaining20` contains the name `lenN_eq` once (name record
  363567) and exactly one theorem declaration with that name. The kernel checks that one.
- **Consequence for what the package states: none.** The statement is the same, and by proof irrelevance which proof
  is kept does not matter.
- **Should INT11 and INT12 have reported it?** Yes, as a remark. Both audits scanned sources for forbidden constructs
  and compared module names, but did not compare declaration names, so they did not see it. It was never a defect.

## 5. The driver and my run (item 4)

- **New in `build11.py`:** `NB = B11_LANESB` (1 or 2) lane-B threads named `B` and `B2`; `MemoryMax=B11_BMEM`; an
  EXCL module waits until no `B*` lane runs. A module is picked under the condition lock, so two workers cannot take
  the same one. **Correct.** Cosmetic: the "test hook only" comment of `B11_LEAN` now ends the `assert NB` line.
- **My settings:** `B11_LANESB=2 B11_BMEM=3000M`, no other `B11_*` (the driver unsets them first). The two workers test
  the new code; 3000M is the cap tested in INT11 and INT12 (reservation 2 explains why not 2000M).
- **Run.**
  - `build-all.sh start 2026-12-25T05:53:40Z` … `end 2026-12-25T10:04:40Z status 0`, 4 h 11 min.
  - `files compiled: 1510 of 1510 (at most 3 Lean compiles at once)`.
  - Log `build-all.log`: 1,911 lines, sha256 `c0072be9…`; copy `audit22-work/build-all.audit13.log`.
  - END: `END 2026-12-25T10:06:52Z status 0 checks 0 export 0 sources-after OK`.
- **Every module** (`cmp_log.out`): 1,510 lines, none duplicate, none missing, each with exit 0 and the manifest's
  source path and 16-hex hash prefix. No other result line. No per-module log contains "error" or "declaration uses
  'sorry'".
- **Lanes and memory:**
  - Lanes: A 730, B 366, B2 366, A-light 48.
  - 105 lock acquisitions; the longest wait was 0 s.
  - The five EXCL modules ran alone (06:09–07:36).
  - Peaks: `MixedLedger` 9.40 GiB, `R9F_C62Link` 9.08, …; rounds 13 to 15 ≤ 6.73 GiB.
  - Lowest `MemAvailable`: 9,290 MB.
- **Warnings:** 196 logs carry warnings. In rounds 13 to 15 they are deprecations, unused variables and simp
  arguments, and unreached tactics.
- **The two stage files with `autoImplicit` off:** exit 0, 4 axiom lines, the exact three.
- **Export** (under the lock): 114.7 s, peak 7,927 MiB, exit 0. `audit/cmp/int13.ndjson`: 1,026,616,574 bytes.

## 6. Axioms (item 6)

All **23 axiom checks are OK** in my log.

**`CheckAll`: 181 lines** — 173 exactly the three, 5 a proper subset, 3 none.
- The subsets:
  - `F12S.R6.rows69_survData`, `F12S.R7.h9_rs9`: `[propext]`;
  - `F12S.R9.l6_cover`, **`F12S.R13.chkT_sound`, `F12S.R13.chkU_sound`**: `[propext, Quot.sound]`.
- None: `F12S.R7.LC9.cover63_rows69`, `pp9_eq`, `cls9_eq`.

**The other check files:**
- `R13Check`: 38 lines; 35 exactly the three; `chkT_sound`, `chkJ_sound`, `chkU_sound` `[propext, Quot.sound]`.
- `R14Axioms`: 1 line, the exact three.
- `R15Axioms`: 2 lines, the exact three.
- `F12S.Remaining19`, `F12S.Remaining20`: 2 lines each, the exact three.
- The INT12 logs: as in `AUDIT-INT12.md`.

In my check file, all 43 `#print axioms` lines are the exact three, among them the stage-19/20 theorems and maps,
`c12_40_R13`, `c12_41a_R14`, `c12_41b_R15` and `c12_41_R15`.

## 7. Second kernel (item 7)

- **Export:** `int13.ndjson`, made from MY `build/` at the end of the run of record; sha256 to be read with the
  result.
- **nanoda:** running since 10:06:52 UTC (State). Result pending.

## 8. The README (item 8): the sentences new since INT12, one by one

- **Headline (l. 3, 5)**: "follows from the 11 hypotheses of the structure `Remaining20`; it is a Lean check of the
  assembly … not a Lean proof of conjecture 12". **True** (§3).
- **State paragraph (l. 7)**:
  - The build steps, their times and statuses, including run 2's failure "on the duplicate names": true per the logs
    in the package.
  - "No sorry; every `#print axioms` line names a subset … (`CheckAll`: 181 lines)": true (§6).
  - The 11 names: true.
  - "not a Lean proof of conjecture 12": present.
  - "The integration of rounds 13 to 15 has not been audited; its independent audit … is pending": true when
    written. It does not call INT13 audited.
- **l. 9:**
  - "Nine fields … `c12_69`, `c12_55s`, `c12_62`, `c12_32`, `c12_34`, `c12_39`, `c12_40` and `c12_41` are PROVED …
    `c12_63i` is DERIVED": 8 + 1, true.
  - `Remaining19` = `Remaining18` without `c12_40`, `Remaining20` = `Remaining19` without `c12_41`: true.
  - "generated by … `gen_remaining13.py`": per the notes; not run by me.
  - "for `c12_41` its two halves" audited as stand-alone theorems: true per `AUDIT-R14/15`.
  - "copied unmodified (except 18 files of round 14 …)": true (§1).
- **Rounds 14 and 15 paragraph:**
  - The type and the `c12_41_of_halves` term: true.
  - "576 kernel decisions in 51 run modules": true (`grep`: 576 `decide +kernel` in 51 `R14Run*` files).
  - "Closed, no hypothesis; `Field41` term-equal to the field": true (§3).
  - The reservations and not-covered lists are given as quotations from `AUDIT-R14.md`/`AUDIT-R15.md`. I did not
    compare the quotations with those files word for word.
  - "integration not yet audited": true when written.
- **The paragraph on the 18 files:** every sentence true (§§2, 3). "so no module could import both rounds" is exactly
  Lean's rule (§4). "nothing else changes (no statement, no proof text, no import)" is confirmed at byte and term
  level.
- **Round 13 paragraph:**
  - "169 kernel run modules (each importing only the checker `R13Chk`)": true (169 files, each `import R13Chk` only).
  - "`Field40` term-equal to the field": true.
  - R1 quoted in the auditor's words.
- **Axioms paragraph:** "rounds 6 to 15" with examples. Remark: it does not name `chkT_sound`, `chkU_sound`
  (reservation 5).
- **Tables:**
  - `Remaining19` (12 fields), `Remaining20` (11): true.
  - The two new rows of proved statements: the line counts (132, 84, 86, 61, 233; 27, 20, 227, 123, 119, 81, 187)
    are correct by `wc -l`.
  - "The 29 proved statements", "3 written hypotheses" + "The 8 others" = 11: consistent.
- **Copied sources paragraph:** the counts (`R13/` 263 Lean files, `R14/` 112, `R15/` 36) are true; the exception of
  the 18 files is stated.
- **l. 49:** "generated by `int-tools/gen_readme13.py`": correct.
- **Audit list:** the `AUDIT-R15.md` line has a line break inside its bold verdict (cosmetic).
- **l. 222** "Not yet audited: the integration of rounds 13, 14 and 15 …": true until this audit.
- **Stale, not new:** l. 194's lane description (reservation 5).

No sentence found that is wrong or says more than is established; the quotations of the round audits were not compared word for word.

**To correct (for the builder or the recorder, not repaired by me):**
- NOTES-INT13 l. 64 and l. 237: the rebuild recipe `B11_BMEM=2000M`, which should be 3000M (reservation 2);
- README l. 194;
- README "Axioms" paragraph;
- the `AUDIT-R15.md` line break;
- `build11.py`'s misplaced comment;
- after nanoda: README l. 7 and l. 222 to the audited state.

## 9. Coverage

- **Read whole:**
  - the brief; `NOTES-INT13.md`; `TOOLS/IVORY-RULES.md` (re-read whole at 10:22 UTC in phase 2);
  - `ns14.py`;
  - the diffs of all eight changed files;
  - `Remaining19`/`Remaining20` (via their compiled terms; the maps' and headers' text through the diffs and the
    notes);
  - the new README paragraphs;
  - the relevant part of Lean's `Environment.lean` (l. 2600–2735).
- **Read in part:** `AUDIT-R13/14/15.md` (verdicts, reservations, the quoted lines); `gen_readme13.py` (not read; its
  output was).
- **Checked by hash only, not read:** the other 1,800 files.
- **Not at all:** the generators of rounds 13 to 15; `copy13.py`, `declscan*.py`.

## 10. Conduct

- **ivory:** reading, `diff`, `grep`, `sha256sum`, and five short text scripts under the wrapper. Each started at load
  ≤ 2.5; one waited at 2.63 and ran at 2.33. Nothing under `/tmp`. No `lean` or `lake`.
- **eventeo:**
  - the hold file first;
  - my own folder only: two trial and check compiles under the lock, and the driver;
  - read only: the builder's folder and the round-14 auditor's compiled run modules.
- **Slips:** in phase 1, one compile was attempted before the sources were shipped ("no default toolchain"; nothing
  ran). In phase 1 I had re-read `IVORY-RULES.md` only in part; it was re-read whole in phase 2.
- **Disk:** my folder takes 2.2 GB, and eventeo has 54 GB free. My INT11 folder is kept.

## 11. Addition of 2026-12-25 17:26 UTC (`date -u`): the second kernel's result, and the final verdict

**Final verdict: VERIFIED WITH RESERVATIONS.** The second kernel accepted the closure of the final theorem.
Reservation 7 ("Second kernel: pending") is **closed**. Reservations 1 to 6 stand unchanged. The words "pending the
second kernel" in §0 are superseded by this section.

- **nanoda's result.** I read the log whole: `int13.nanoda.log`, 850 bytes, copy in `audit22-work/`.
  - Marker: `NANODA-END 2026-12-25T17:10:10Z exit 0 (MEASURE wall_s=25398.7 peak_rss_MiB=4101 user_s=24876.5
    sys_s=514.2 exit=0)`.
  - Last line: **"Checked 95755 declarations with no errors"**.
  - It printed `theorem F12S.conj12_of_remaining20 (R : F12S.Remaining20) : Niceness.conj12`. This matches
    `F12S/Remaining20.lean` (`theorem conj12_of_remaining20 (R : Remaining20) : Niceness.conj12`).
  - It printed `inductive F12S.Remaining20 : Sort 0`. This matches `structure Remaining20 : Prop`; a structure is an
    inductive type in the kernel.
  - It printed the definition of `Niceness.conj12`, identical to the one printed in INT12.
  - **The admitted axioms are exactly `propext`, `Classical.choice` and `Quot.sound`**, with no other and none of the
    package's own. Any other axiom would have been a hard error under the configuration.
- **The export checked** is `audit/cmp/int13.ndjson`, as the configuration names it: 1,026,616,574 bytes, 19,219,708
  lines, sha256 `d8679a45309650564effac0437951d0db4a195ece60039f25948d7133efab319`.
  - I did not record this sha256 before the run. It was read after the run, so it identifies the file nanoda read,
    not a prior record.
  - My driver wrote the file at 10:06:51 UTC from my `build/` of the run of record. The END line followed one second
    later with `sources-after OK`: all 1,578 shipped files still matched my pinned list `audit22-work/ivory-src.sha256`,
    which is the tree audited here.
- **The count.**
  - Lean's own kernel and the builder report no declaration count.
  - INT12's closure had 74,264 declarations. The 21,491 more here are the closures of rounds 13 to 15: the run
    modules' theorems and the legs, glue and checkers of the three rounds.
  - Round 13's own export alone was checked before by its auditor.
- **What the public record may say (one sentence):** "The integration of rounds 13 to 15 — `conj12_of_remaining20`,
  conjecture 12's statement from 11 named hypotheses — was rebuilt from empty by an independent audit and verified
  with reservations, and a second kernel (nanoda) re-checked its closure of 95,755 declarations with no errors and
  only the three standard axioms; it is a Lean check of the assembly from those hypotheses and must not be called a
  Lean proof of conjecture 12."
- **State, final.** Nothing of mine runs on eventeo (`ps`, 17:25:58 UTC) or on ivory. The hold file was removed at 17:26:22 UTC
  (`date -u`). Left on eventeo: `~/research/f12s-int13-audit/`, about 2.2 GB, with the build of record and the export
  (kept).
