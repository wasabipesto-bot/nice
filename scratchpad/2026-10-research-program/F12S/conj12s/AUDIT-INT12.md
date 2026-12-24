# F12S `conj12s`: integration audit of round INT12 (`Remaining17`, `Remaining18`; final theorem `conj12_of_remaining18`)

This package is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from 13 named hypotheses. It is
**not a Lean proof of conjecture 12**.

The audit is by an independent auditor working alone; I wrote none of the audited files. In `F12S/conj12s/` I
create only this report. My evidence is in `F12S/audit18-work/`; my build is in `eventeo:~/research/f12s-int12-audit/`.

## State and next step

(2026-12-24 12:07 UTC, `date -u`.)

**Phase 1 is done:** sources, the snapshot comparison, the round lists, the scan, a trial of my check file, and the
builder's slip.

**Running.** The from-empty rebuild of the 1,097-module tree has been running on eventeo since 12:05:03 UTC, driven
by `run-audit.sh` (a copy is in `audit18-work/run-audit.sh`).
- PIDs: `run-audit.sh` 102578 (session leader), `build-all.sh` 102581, `build11.py` 102603 (`run-audit.pid`).
- Log: `build-all.log`. 38 of 1,097 were done at 12:07.
- **End marker** `~/research/f12s-int12-audit/END`, one line:
  `END <UTC> status <build> checks <n> export <n> sources-after OK|CHANGED`.
- END is written after:
  - the build;
  - one lock hold with my check file `audit/Audit12.lean`, plus `Remaining17` and `Remaining18` elaborated with
    `autoImplicit` off;
  - the export of the closure of `conj12_of_remaining18`, under the lock.
- Expected about 15:30 UTC: INT11's 942 modules took 2 h 48 min, and the 155 new modules add about 0.6 h of lane A.
- After END, the same driver runs nanoda on that export, OUTSIDE the lock because it compiles nothing:
  - one thread; `ulimit -v 12000000`; a systemd scope with MemoryMax=9G; nice 19; a 6 h limit;
  - marker `audit/cmp/NANODA-END`, expected between 17:30 and 21:30 UTC.
- Hold file: `~/research/keep-up.f12s-int12-audit`, created 12:03 UTC.
- Not resumable: after a reset of eventeo, restart from empty.

**Next, on resume:** read END and the log, read my check output, write the verdict. If NANODA-END is not there yet,
the verdict names nanoda as open.

## 0. Verdict

Pending the build. Nothing wrong found so far.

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

Running (State, above). The sources were shipped by one tar stream: the 1,154 files of `int-tools/ship12.list`
plus `lakefile.toml`, `lake-manifest.json` and `lean-toolchain` (`audit18-work/ship.list`, hashes
`audit18-work/ivory-src.sha256`). On eventeo, `sha256sum -c` gave 1,157 OK, in a new empty folder (no `build/`).
`leanpath.txt` was copied from my INT11 folder (sha256 `3419e78d…`, the same as the builder's). No compiled file of
the builder is used, and no `B11_*` variable is set (the driver unsets them).

## 4. Statements (trial; the check of record follows the build)

`audit18-work/Audit12.lean` (sha256 `05cbe394…`) is INT11's check file extended to `Remaining17`, `Remaining18`,
`Field34`, `Field39` and four negative controls. I compiled it once as a TRIAL against the builder's `build/`, read
only through `LEAN_PATH`, inside the lock, 12:04:31–12:04:37 UTC: exit 0. Every `AUDIT` line is true, the negative
controls are false, and every `#print axioms` line is the exact three. The run of record is part of the driver
(`audit/Audit12.out`).

## 5. Second kernel

The driver exports the closure of `F12S.conj12_of_remaining18` and `Niceness.conj12` from MY `build/`, then runs
nanoda (one thread) on it; settings under State. The closure of the final theorem is the whole integrated
assembly: every stage, all seven discharge theorems and their rounds, and Mathlib.

## 6. README and the builder's points (phase 1)

- **INT11 reservation 1** (generator name) is **repaired**: README l. 43 now says `int-tools/gen_readme12.py`.
- **Reservation 2** ("sixteen forms") is **repaired**: now "twenty forms", which is correct.
- **Reservation 4** (NOTES "11 round-8 S") is **repaired**, with a marked note in `NOTES-INT11.md` l. 138.
- **Reservation 3** (the round-9 draft hash) is unchanged; a record question only.
- **Reservation 6** (`autoImplicit` in the round files) stands as a note.
- README l. 3, 5, 7: "13 hypotheses", the 13 names, "not a Lean proof of conjecture 12", "audit … pending".
  l. 9: six PROVED, `c12_63i` DERIVED. The round-12 paragraph states the false frozen K1 `count2` and its
  replacement. Full sentence-by-sentence check after the build.
- **The builder's slip** (a first start without `INTDIR` reached `~/research/f12s-int11/`). In that folder, only
  `build-incr.log` changed after INT11 ended (mtime 11:17:02 UTC), plus the folder's own mtime.
  - The log's sha256 is `9615db4e…`, equal to the package copy.
  - `build-all.log` is `97ffb541…`, equal.
  - Nothing in `build/` or `logs-all/` is newer than 05:46 UTC.
  - So, as far as mtimes and these two hashes tell, nothing else changed.

## 7. Conduct so far

ivory: reading, hashing, five short Python text scripts under the IVORY-RULES wrapper. **Slip:** one of them (the
snapshot comparison) started at load 2.99, above the 2.5 limit. I printed the load in the same command instead of
deciding on it first; since then I check before starting. Nothing under `/tmp` or `/dev/shm`; no `lean`/`lake` on
ivory. eventeo: hold file first, then the new folder, one trial compile inside the lock (6 s), and the detached
driver. The builder's folders, round 11/12's audit folders and the other hold files are not touched.
