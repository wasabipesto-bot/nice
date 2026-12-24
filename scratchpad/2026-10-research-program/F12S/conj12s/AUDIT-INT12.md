# F12S `conj12s`: integration audit of round INT12 (`Remaining17`, `Remaining18`; final theorem `conj12_of_remaining18`)

This package is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from 13 named hypotheses. It is
**not a Lean proof of conjecture 12**.

The audit is by an independent auditor working alone; I wrote none of the audited files. In `F12S/conj12s/` I
create only this report. My evidence is in `F12S/audit18-work/`; my build is in `eventeo:~/research/f12s-int12-audit/`.

## State and next step

(2026-12-24 17:27 UTC, `date -u`.) **Final.** The audit is closed, and the verdict is in §0.
- The second kernel accepted the closure of the final theorem: "Checked 74264 declarations with no errors" (§5).
- Nothing of mine runs on eventeo or on ivory.
- The hold file `~/research/keep-up.f12s-int12-audit` is removed.
- On eventeo, `~/research/f12s-int12-audit/` (2.0 GB) holds the build of record and the export, and
  `~/research/f12s-int11-audit/` (1.7 GB) holds INT11's. Both exports are kept.

## 0. Verdict

**VERIFIED WITH RESERVATIONS** (final, 17:27 UTC; reservation 1 closed, reservations 2–6 remain). The integrated tree of round INT12 is what the round audits accepted, and the assembly
holds. The package remains a Lean check of the assembly of conjecture 12 from 13 named hypotheses, **not a Lean
proof of conjecture 12**.

- **My rebuild from empty:**
  - 1,097 of 1,097 modules exit 0;
  - no error, no sorry;
  - axiom checks 18 of 18 OK;
  - sources unchanged after the run.
- **The final theorem:** `F12S.conj12_of_remaining18 : F12S.Remaining18 → Niceness.conj12` (Expr-identical; closed;
  one binder), with axioms exactly `[propext, Classical.choice, Quot.sound]`.
- **The 13 hypotheses:** `Remaining18` has exactly 13 fields, each Expr-identical to the `Remaining11` field of the
  same name: `c12_1 c12_9 c12_44 c12_15E c12_16 c12_13 c12_64 c12_65o c12_67 c12_68 c12_41 c12_35 c12_40`.
- **The two new discharges:**
  - `c12_34 := F12S.R11.c12_34_R11 : Field34`;
  - `c12_39 := F12S.R12.c12_39_R12 : Field39`.

  `Field34` and `Field39` are term-equal to the fields they fill. Each theorem is byte-identical to the one its round
  audit accepted.
- **The earlier stages are unchanged:** the five earlier discharges (`c12_69`, `c12_55s`, `c12_62`, `c12_32` proved;
  `c12_63i` derived from `c12_67`, `c12_68`, which stay) are as INT11 audited them, every file byte-identical.

**Reservations:**
1. ~~Second kernel not finished~~ **CLOSED.** nanoda accepted the export of the closure of
   `conj12_of_remaining18`, taken from my build of record: "Checked 74264 declarations with no errors" (§5). It
   admitted exactly `propext`, `Classical.choice` and `Quot.sound`. This also closes INT11's reservation 5 for the
   whole INT11 assembly:
   - the INT11 final theorem `conj12_of_remaining16` lies in this closure (`conj12_of_remaining18` is defined through
     `conj12_of_remaining17` and `conj12_of_remaining16`, §3a);
   - every INT11 file is byte-identical in this tree (§1).
   What stays trusted is nanoda itself, as an independent but unaudited checker.
2. **Raised limits, carried from the round audits:** R11 R1 and R12 R2 (24 `set_option` lines in `R11/`, `R12/`:
   `maxHeartbeats` up to 10,000,000, `maxRecDepth` up to 100,000). Resource limits only.
3. **Round 12's false frozen statement, carried:** K1 `count2` is false at P = 1. Its negation `k1_count2_false` and
   the corrected `count2'` are proved, and `count_end` uses `count2'`. The final theorem does not use the false
   statement (R12 R1). README l. 17 says so.
4. **Routes and sampled reading, carried:** R11 R2/R3 and R12 R3/R4.
5. **INT11 reservation 3, unchanged:** the round-9 draft hash is not recorded. A record question only.
6. **`autoImplicit`:** the round files are elaborated with bare `lean` (the lakefile option is not applied). I
   elaborated `Remaining17`, `Remaining18` with it off: exit 0. The statements are compared at the Expr level.

**What the result rests on (trusted, not audited here):**
- the round audits (`AUDIT-R6.md` … `AUDIT-R12.md`) for the mathematics behind each discharged field;
- Mathlib (taken built through `leanpath.txt`);
- the conjectures' author's package `NicenessConjectures`, at the pinned rev `7eb2feab…`;
- the Lean 4.36.0 kernel with its GMP arithmetic.

**Not covered:**
- the truth of the 13 remaining hypotheses (recorded results);
- the proof bodies of rounds 11 and 12 beyond kernel acceptance;
- the faithfulness of the round Lean to the written texts (the round audits' scope);
- `autoImplicit`-off elaboration of the 153 round files;
- the generators of rounds 11 and 12 (not run);
- nanoda's own correctness (it is the second kernel, run as a tool).

## 3a. The run of record (eventeo `~/research/f12s-int12-audit/`)

- **Run.** `build-all.sh start 2026-12-24T12:05:03Z` … `build-all.sh end 2026-12-24T14:45:48Z status 0`, 2 h 41 min.
  - Log: `build-all.log` (1,412 lines, sha256 `acefaac6…`, copied as `audit18-work/build-all.audit12.log`).
  - `files compiled: 1097 of 1097 (at most 2 Lean compiles at once)`.
  - END: `END 2026-12-24T14:48:02Z status 0 checks 0 export 0 sources-after OK`.
- **Every module** (`audit18-work/cmp_log.out`): 1,097 lines, none duplicate, none missing. Every one has exit 0, the
  manifest's source path and the manifest's 16-hex source prefix. No other result line. No per-module log contains
  "error" or "declaration uses 'sorry'".
- **Lanes:** A 540, B 424, A-light 133. 82 lock acquisitions; the longest wait was 7 s.
- **Memory:**
  - The EXCL modules ran alone: `MixedLedger` 12:19, `Row62` 13:16, `R9F_C62Link` 13:17, `R9F_CasesOK` 14:40,
    `R9B2SplitA` 14:43.
  - Peaks: `MixedLedger` 9.44 GiB, `R9F_C62Link` 9.08, `R9F_CasesOK` 8.74, `R9B2SplitA` 8.09, `Row62` 7.85.
  - Round 11 and 12 modules: ≤ 7.1 GiB.
  - Lowest `MemAvailable` in the monitor lines: 11,510 MB.
- **Axiom check: 18 of 18 OK.**
  - `CheckAll`: 167 lines (161 exactly the three, 3 a proper subset, 3 none).
  - The 15 INT11 logs: the same counts as in `AUDIT-INT11.md` §3, with the same subset and none lines.
  - `F12S.Remaining17`: 2 lines, exact three. `F12S.Remaining18`: 2 lines, exact three.
  - The subset lines are those of INT11: `rows69_survData`, `h9_rs9`, the R7 and R8 row facts `[propext]` or none,
    and `F12S.R9.l6_cover` `[propext, Quot.sound]`. The only new names are round 12's `count2'` and
    `k1_count2_false`, among the 161 with the exact three.
- **My checks, in the same driver, inside one lock hold** (14:45:48–14:46:06 UTC, rc 0; output
  `audit18-work/Audit12.out`, sha256 `5130819a…`). `audit/Audit12.lean` against MY `build/`: **48 lines true, and the
  four negative controls false.** In detail:
  - the type of `conj12_of_remaining18` == `F12S.Remaining18 → Niceness.conj12` (closed, one ∀);
  - stages 12 to 18 have 19 … 13 fields, each the previous minus one in the same order, every field type
    Expr-identical to `Remaining11`'s (13 of 13 for `Remaining18`);
  - `Remaining18`'s fields are exactly the 13 named, and equal `Remaining11` minus the seven;
  - `Field34`, `Field39` (values) are Expr-identical to `Remaining11.c12_34`, `c12_39`, and
    `c12_34_R11 : Field34`, `c12_39_R12 : Field39`;
  - `remaining16_of_remaining17` is 14 projections plus `c12_34 := F12S.R11.c12_34_R11`; `remaining17_of_remaining18`
    is 13 projections plus `c12_39 := F12S.R12.c12_39_R12`; the converse maps are all projections;
  - `conj12_of_remaining18 = fun R => conj12_of_remaining17 (remaining17_of_remaining18 R)`, and likewise for 17;
  - all earlier stage checks of INT11 are repeated and true;
  - all 29 `#print axioms` lines are exactly the three.

  `F12S/Remaining17.lean` and `Remaining18.lean` with `-D autoImplicit=false -D relaxedAutoImplicit=false`: exit 0,
  their 4 axiom lines the exact three, no warning.
- **Export** (`lean4export F12S.Remaining18 -- F12S.conj12_of_remaining18 Niceness.conj12`, under the lock, nice 10,
  from MY `build/`): 116.4 s, peak 7,740 MiB, exit 0. Output `audit/cmp/int12.ndjson`: 934,983,169 bytes,
  17,527,065 lines, sha256 `39202dbd…`. nanoda checked 74,264 declarations in it (§5).
- **My folder:** 2.0 GB (`du -sh`, 15:35 UTC); `build/` about 1.0 GB plus the export of 935 MB. My INT11 export
  (772 MB) is kept: the disk was not short.

## 1. Sources (phase 1, ivory)

- **Manifest.** `int-tools/MANIFEST-INT12.tsv`:
  - Its sha256 is `400d6d9ff848eaddbd1e1036c92374d90f308130abaf3948733c4050ff8c85be`, as claimed.
  - It has 1,097 rows for 1,097 distinct modules, all exit 0 (904 from `build-all.log`, 37 from `build-incr.log`,
    156 from `build-incr12.log`), in the order of `MODS`.
  - **1,097 of 1,097 sources on ivory have the manifest's full sha256** (`audit18-work/check_manifest.out`).
  - The package's other `.lean` files are only `int-tools/CheckInt8.lean` and `CheckInt9.lean`.
  - `int-tools/ivory-src12.sha256` (1,154 entries): 0 differ, 0 missing.
- **Rounds 11 and 12** (`audit18-work/cmp_r1112.out`). All files are byte-identical both to the round audit's list
  and to the round's `src/` folder, and every entry of each list is present:

  | round | files in package | list (`ivory-src.sha256`) | identical to list | identical to `src/` |
  |---|---|---|---|---|
  | R11 | 64 | `F12S/audit16-work/p2/`, 64 entries | 64 | 64 (`r11-work/src`) |
  | R12 | 89 | `F12S/audit17-work/p2/`, 89 entries | 89 | 89 (`r12-work/src`) |

  `R11/SHA256SUMS` and `R12/SHA256SUMS` agree with the files. Round 12's auditor also compiled the round-9
  `LayerSin.lean` (`extra-src.sha256`); it is among the files unchanged since INT11 (below).
- **Against the INT11-audited snapshot `RECORDER-SCRATCH/conj12s-int11/`** (`audit18-work/cmp_snapshot.out`, every
  file). The snapshot has 1,135 files and the package 1,319: **1,123 identical (943 of them `.lean`), 12 changed,
  184 new, 0 gone.**
  - **Every stage file before `Remaining17` is byte-identical.** So is every other INT11 `.lean` file except
    `CheckAll.lean`.
  - The 12 changed files, each judged:
    - `CheckAll.lean`: only additions —
      - the imports `F12S.Remaining17`, `F12S.Remaining18`, `R11OddEnds`, `R12K1Count`, `R12K5aScal`, `R12F2NoEnd`;
      - the doc comment ("sixteen" → "twenty forms": now correct, 19 `conj12_of_*` plus `12_M3` = 20; 151 → 167);
      - the four link `example`s: `R.c12_34 : Field34`, `{ R with c12_34 := c12_34_R11 }`, and the same for
        `c12_39`/`Field39`/`c12_39_R12`;
      - 4 `#check` and 16 `#print axioms`, among them round 12's `count2'` and `k1_count2_false`.

      Correct.
    - `build-all.sh`, `int-tools/build11.py`, `int-tools/toposort.py`: `R11/`, `R12/` added to the module tables
      and hash checks; `MODS`; `AXCHECK` (+ `Remaining17:2`, `Remaining18:2`, `CheckAll:167`); the default
      directory `f12s-int11` → `f12s-int12`. Comments otherwise. `LIGHT` and `EXCL` unchanged. Correct.
    - `int-tools/stages11.sha256`: + the hashes of `Remaining17`, `Remaining18` ("no builder's draft"). Correct.
    - The generators `gen_build_all11.py`, `gen_readme12.py`, `gen_remaining12.py`, `lanes11.py`, `manifest_int11.py`:
      extended to the new stages and rounds; not run by me. Their outputs (the stage files, `build-all.sh`) are
      judged directly.
    - `NOTES-INT11.md` l. 138: the count "11 round-8 S" → "10 … (and `R8Defs`, which is in `R8N/`; count corrected in
      INT12 after `AUDIT-INT11.md` reservation 4)". This is a marked correction to a past round's notes, and it is
      correct.
    - `README.md`: regenerated (§6).
  - **New (184):** `R11/` 65 and `R12/` 90 (the modules plus `SHA256SUMS`), the two stage files, `NOTES-INT12.md`,
    `AUDIT-R11.md`, `AUDIT-R12.md`, `build-incr12.log`, 22 tool/evidence files under `int-tools/`, and this report.
- **New stage files, read in full.**
  - `F12S/Remaining17.lean`: 14 fields, `Remaining16`'s minus `c12_34`. `remaining16_of_remaining17` is 14 bare
    projections plus `c12_34 := F12S.R11.c12_34_R11` (l. 78); the converse is all projections;
    `conj12_of_remaining17 R := conj12_of_remaining16 (remaining16_of_remaining17 R)`.
  - `F12S/Remaining18.lean`: 13 fields, minus `c12_39`; `c12_39 := F12S.R12.c12_39_R12` (l. 84); same shape.
  - Both headers say "not a Lean proof of conjecture 12" and "integration audit pending".
- **Driver,** read against INT11's audited one. Only the module tables changed (above). `wrap.py` is identical.

## 2. Scan of the 1,097 sources (`audit18-work/scan.out`; comments and strings removed)

There is **no code occurrence** of `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`,
`partial`, `opaque`, `elab`, `attribute`, `ofReduceBool`/`trustCompiler`, `skipKernel`, `csimp`, `#exit`,
`initialize` or `import Lean`. What rounds 11 and 12 add beyond INT11's list (`AUDIT-INT11.md` §2):
- **A tactic macro:** `macro "l14_num"` (`R11/R11O2d.lean` l. 32, a `simp only …; norm_num …` call).
- **A `run_cmd` check:** with `open Lean Elab Command in`, in `R12/R12CheckM3.lean` l. 20–21. It compares
  `Field39` with the field `Remaining11.c12_39` and throws if they differ; it declares nothing.
- **`local notation` `PC`/`PX`:** in `R11/R11M1Seg7.lean`, `R12/R12S1Seg.lean` and `R12/R12S2Seg.lean`, as in round 8.
- **Four `Decidable` instances,** each by `unfold …; infer_instance`:
  - `l14_act` (`R11/R11O2c.lean` l. 240);
  - `Adm`, `ArcOK` (`R12/R12Defs.lean` l. 140, 222);
  - `Shape39` (`R12/R12V2Per.lean` l. 114).

  These are derived instances; a decision via them is checked by the kernel.
- **`set_option` in R11/R12** (24 lines): `maxHeartbeats` 400,000 to 10,000,000 (17), `maxRecDepth` 10,000 or
  100,000 (4), `linter.unusedVariables false` (3). These are the known reservations of the round audits (R11 R1,
  R12 R2), carried, not re-judged here.
- **`decide +kernel` / `by decide`:** 4,342 occurrences in 672 files.

## 3. Build of record

Result in §3a. The sources were shipped by one tar stream: the 1,154 files of `int-tools/ship12.list`
plus `lakefile.toml`, `lake-manifest.json` and `lean-toolchain` (`audit18-work/ship.list`, hashes
`audit18-work/ivory-src.sha256`). On eventeo, `sha256sum -c` gave 1,157 OK, in a new empty folder (no `build/`).
`leanpath.txt` was copied from my INT11 folder (sha256 `3419e78d…`, the same as the builder's). No compiled file of
the builder is used, and no `B11_*` variable is set (the driver unsets them).

## 4. Statements (trial before the build; the check of record is in §3a)

`audit18-work/Audit12.lean` (sha256 `05cbe394…`) is INT11's check file extended to `Remaining17`, `Remaining18`,
`Field34`, `Field39` and four negative controls. I compiled it once as a TRIAL against the builder's `build/`, read
only through `LEAN_PATH`, inside the lock, 12:04:31–12:04:37 UTC: exit 0. Every `AUDIT` line is true, the negative
controls are false, and every `#print axioms` line is the exact three. The run of record is part of the driver
(`audit/Audit12.out`).

## 5. Second kernel

- **What was checked.** The export is `audit/cmp/int12.ndjson`, made by my driver from MY `build/` right after the
  build of record (§3a). nanoda's configuration names that file. Its sha256, read again after the run, is
  `39202dbd706bd87f14dd1754b5a5951f6341b393ec3c4d4455aed80967d61af8` (934,983,169 bytes, 17,527,065 lines). That is
  the hash recorded at export time, so nanoda ran on the export of the run of record.
- **Settings.** `nanoda_bin` (nanoda_lib `7aa17cf6…`):
  - one thread;
  - permitted axioms exactly `propext`, `Classical.choice`, `Quot.sound`, any other a hard error;
  - Nat/String extensions on;
  - `ulimit -v 12000000`, a systemd scope with MemoryMax=9G, nice 19, outside the lock.
- **Run.** 14:48:02–17:18:08 UTC. The marker reads
  `NANODA-END 2026-12-24T17:18:08Z exit 0 (MEASURE wall_s=9005.2 peak_rss_MiB=4047 user_s=8787.8 sys_s=215.4 exit=0)`.
- **What nanoda printed.** It printed `theorem F12S.conj12_of_remaining18 (R : F12S.Remaining18) : Niceness.conj12 := _`
  and the definition of `Niceness.conj12`: for all b, n, u, v, a, c with 2 ≤ b, 1 ≤ u, 1 ≤ v, a ≠ c, a ≠ 0, a < b,
  c < b and `Nat.digits b n = List.replicate v c ++ List.replicate u a`, `Niceness.Nice b n → b = 10 ∧ n = 69`. It
  printed `inductive F12S.Remaining18 : Sort 0`, and the three axioms and no other. Its last line, verbatim:
  **`Checked 74264 declarations with no errors`**. The full log is in `audit18-work/int12.nanoda.log` (848 bytes).
- **Meaning.** An independent kernel, with its own type checker, re-checked every declaration in the closure of the
  final theorem: Mathlib's used part, Dan's statement, the package's stages and all seven discharges with their
  rounds. It found no error. INT11's two attempts on the smaller closure had been stopped by limits (memory cap,
  40 min); one thread with a 6 h limit needed 2 h 30 min.

## 6. README and the builder's points (phase 1)

- **INT11 reservation 1** (generator name) is **repaired**: README l. 43 now says `int-tools/gen_readme12.py`.
- **Reservation 2** ("sixteen forms") is **repaired**: now "twenty forms", which is correct.
- **Reservation 4** (NOTES "11 round-8 S") is **repaired**, with a marked note in `NOTES-INT11.md` l. 138.
- **Reservation 3** (the round-9 draft hash) is unchanged; a record question only.
- **Reservation 6** (`autoImplicit` in the round files) stands as a note.
- README l. 3, 5, 7: "13 hypotheses", the 13 names, "not a Lean proof of conjecture 12", "audit … pending".
  l. 9: six PROVED, `c12_63i` DERIVED. The round-12 paragraph states the false frozen K1 `count2` and its
  replacement. l. 7's build description (905 from empty + 37 + 155 incrementally = 1,097; `CheckAll` 167 lines;
  "the independent audit … is pending") is true as written. "Pending" is now done by this report, and the
  from-empty build of the final tree is mine (§3a). I did not re-read the rest of the README sentence by sentence
  this round; the paragraphs for rounds 6 to 10 are unchanged in substance from INT11's audited text.
- **The builder's slip** (a first start without `INTDIR` reached `~/research/f12s-int11/`). In that folder, only
  `build-incr.log` changed after INT11 ended (mtime 11:17:02 UTC), plus the folder's own mtime.
  - The log's sha256 is `9615db4e…`, equal to the package copy.
  - `build-all.log` is `97ffb541…`, equal.
  - Nothing in `build/` or `logs-all/` is newer than 05:46 UTC.
  - So, as far as mtimes and these two hashes tell, nothing else changed.

## 7. Conduct

ivory: reading, hashing, five short Python text scripts under the IVORY-RULES wrapper. **Slip:** one of them (the
snapshot comparison) started at load 2.99, above the 2.5 limit. I printed the load in the same command instead of
deciding on it first; since then I check before starting. Nothing under `/tmp` or `/dev/shm`; no `lean`/`lake` on
ivory. eventeo: hold file first, then the new folder, one trial compile inside the lock (6 s), and the detached
driver. The builder's folders, round 11/12's audit folders and the other hold files are not touched.

At the end, on eventeo: the driver and nanoda have exited, nothing of mine runs, and the hold file is removed. I did
not run the off script. The second kernel ran beside other kernel jobs without Mathlib on the same machine, with 4.0 GiB at its peak. [Wording of this sentence changed by the director, 2026-12-24 17:36 UTC: the other jobs are not named here.]
