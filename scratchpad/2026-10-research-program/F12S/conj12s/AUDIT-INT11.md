# F12S `conj12s`: integration audit of round INT11 (`Remaining12` … `Remaining16`; final theorem `conj12_of_remaining16`)

A Lean check of the ASSEMBLY of the written proof of conjecture 12 from 15 named hypotheses; not a Lean proof of
conjecture 12. Written by an independent auditor working alone; I wrote none of the audited files. In
`F12S/conj12s/` I create only this report; my evidence is in `F12S/conj12s-audit7/`; my build is in
`eventeo:~/research/f12s-int11-audit/`.

## State and next step

(2026-12-24 05:57 UTC, `date -u`.) **Phase 1 (sources, scan, trial of the check file) done; the from-empty build of
record of the 942-module tree is RUNNING** on eventeo since 05:48:33 UTC: `run-audit.sh` PID 41598 (session
leader), `build-all.sh` 41600, `build11.py` 41620, and the ssh shell that started them, 41591 (file
`run-audit.pid`); log `~/research/f12s-int11-audit/build-all.log`; END marker `~/research/f12s-int11-audit/END`
(one line `END <time> build-all.sh status <n> sources-after OK|CHANGED`). 117 of 942 exit 0 at 05:57 UTC; expected
end about 08:30–09:00 UTC (the builder's run took 2 h 34 min for 905 modules with a shared lock). Not resumable:
after a reset of eventeo the build is restarted from empty. Hold file `~/research/keep-up.int11-audit`.
Next, when the marker exists: read the log (942 lines exit 0, axiom check 16 of 16), compile `audit/Audit11.lean`
against MY `build/` (the build of record), elaborate the six stage files with `autoImplicit` off, the second-kernel
replay of `F12S.conj12_of_remaining16` (outputs in my folder only), the README sentence by sentence, the verdict.

## 0. Verdict

Pending the build. Nothing wrong found so far in the Lean or the copies; one wording slip in `README.md` (§6).

## 1. Sources

- **Manifest.** `int-tools/MANIFEST-INT11.tsv`: sha256 `76f57ea2aaa96030d64fe0011d702fd800ec212508e8cd60d94e7a2ade2b82a8`,
  as stated. 942 rows, 942 distinct modules, all exit 0 (904 from `build-all.log`, 38 from `build-incr.log`); **942 of
  942 sources on ivory have the manifest's full sha256** (`conj12s-audit7/check_manifest.py`, `.out`). The row order
  equals `MODS` of `build-all.sh`. The package holds 944 `.lean` files: the 942 plus the tools
  `int-tools/CheckInt8.lean`, `CheckInt9.lean`. `int-tools/ivory-src11.sha256` (997 entries): 0 differ, 0 missing.
- **Rounds 6–10 against the stand-alone audits' lists of record** (`conj12s-audit7/cmp_rounds.py`, `.out`): every one
  of the 796 modules in `R6/` (224), `R7/` (46), `R8S/` (57), `R8N/` (8), `R9/` (425), `R10/` (36) is
  **byte-identical** (same full sha256) to the hash its auditor audited: round 6 `F12S/audit11-work/INTEGRATION-SHA256SUMS`
  (225 entries, the list `AUDIT-R6.md` names); round 7 `r7-work/pkg/MANIFEST-R7.txt` (sha256 `9964d30b…`, the one
  `AUDIT-R7.md` names); round 8 the 76-line list at the end of `AUDIT-R8.md`; round 9
  `F12S/audit14-work/AUDITED-SHA256.txt` (sha256 `9a61b61a…`, as named); round 10 `F12S/audit15-work/p2/ivory-src.sha256`
  (the copy list `AUDIT-R10.md` names). 0 differ, 0 unlisted. Three check files are not in those lists and match the
  8-hex hash prefix the audit TEXT names for them: `R6CheckM3` (`beeb2fd5`), `R7CheckAll` (`1a9a908e`), `R8SCheckAll`
  (`6609be85`); the R7 and R8 auditors read but did not compile them; this build compiles them. The 19 round-6 files
  of round 8's list carry the same hash in both lists. `AUDIT-R6.md` … `AUDIT-R10.md` in the package are
  byte-identical to those in `r6-work/` … `r10-work/`.
- **Stage files** (`conj12s-audit7/stages_cmp.py`, `.out`, my own comment stripper: nested `/- -/`, `--`, string
  literals): `Remaining12`, `Remaining12M3`, `Remaining13`, `Remaining14`, `Remaining15` without comments and empty
  lines are identical to the drafts (82, 7, 80, 75, 72 code lines). The drafts' hashes: `d28e8a0d…`, `b317f089…` in
  round 6's list; `88416e25…` in `AUDIT-R7.md`; `64d2b1cf…` (prefix) in `AUDIT-R8.md`; **`r9-work/pkg/F12S/Remaining15.lean`
  (`e89fb797…`) is named by no audit text or list** (the round-9 auditor read "the drafts in `pkg/`" but recorded no
  hash). `Remaining16.lean` (no draft) read in full: 15 fields, each block verbatim from `Remaining15` minus `c12_32`;
  `remaining15_of_remaining16` = 15 bare projections and `c12_32 := F12S.R10.c12_32_R10`; the converse; the
  `conj12_of_remaining16` line; two `#print axioms`; header text correct (it says "integration audit pending").
  `Remaining15.lean` read in full as well (same shape, `c12_62 := F12S.R9.c12_62_M3`).
- **Pinned statement.** `lakefile.toml`: `niceness-conjectures` rev `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, subDir
  `conjectures/lean`; the directory of that package in `leanpath.txt` on eventeo
  (`~/research/leanc/conj10/.lake/packages/niceness-conjectures`): `git rev-parse HEAD` = that rev, `git status
  --short` empty. Module of `Niceness.conj12`: `NicenessConjectures.Statements` (trial output, §4).

## 2. Scan of the 942 sources

`conj12s-audit7/scan.py`, `.out` (comments and strings removed before matching; comment-only occurrences counted
apart). Code hits: **no `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `partial`,
`opaque`, `elab`, `instance`, `attribute`, `ofReduceBool`/`trustCompiler`, `skipKernel`, `csimp`, `#exit`,
`initialize`, `import Lean`.** Present:
- `syntax`/`macro_rules`: the tactic `qpos` in `R6/R6Check69SoundA.lean` l. 94–101 and `R8S/R8SCheckSoundC.lean`
  l. 102–109 (a `first | assumption | apply … <;> qpos` proof search; it can only close goals, not change a statement).
- `run_cmd`: `CheckC0.lean` l. 7 (with `open Lean Elab Command in`): a type comparison that logs or throws; declares
  nothing. `#eval`: 11 in 4 files (`F12S/Probe.lean` 7, `F12S/C70/ProbeC70.lean` 1, `F12S/C43/ProbeC43.lean` 1,
  `CheckV.lean` 2): printing computations in probe and check files of earlier rounds, audited before.
- `open Classical in`: `R9/R9B2Split.lean` l. 113, 212, before two intermediate lemmas (decidability of an `if`);
  the final statements are compared at the Expr level (§4), so it cannot reach them.
- `local notation`: `R8S/R8SMiddle.lean` l. 24–25, `R8S/R8SPair.lean` l. 27–28: `PC` = `Polynomial.C`,
  `PX` = `Polynomial.X : Polynomial ℤ`; abbreviations inside proofs of round 8.
- `set_option` (265 in 173 files): `maxHeartbeats` (0, 400000 … 4000000), `maxRecDepth` (4096 … 100000),
  `linter.unusedVariables/unusedTactic/unreachableTactic/constructorNameAsVariable false`, and `autoImplicit false`
  once (`R9/R9CheckFrozen.lean`). Resource limits and linters only; none affects what the kernel accepts.
- `decide +kernel` / `by decide`: 3,193 code occurrences in 636 files (the ledgers; kernel evaluation).
- `autoImplicit`: the build calls bare `lean`, so the lakefile's `autoImplicit = false` is not applied (as in every
  earlier round). The stage files will be elaborated with it off after the build.

## 3. Build of record

Driver read line by line before use: `build-all.sh` (59 lines) and `int-tools/build11.py` (262 lines),
`int-tools/wrap.py`. From empty (`rm -rf build logs-all`), it checks `R6 R7 R8S R8N R9 R10 Lumen Generated` against
their `SHA256SUMS` and the stage files against `int-tools/stages11.sha256`; asserts `MODS` = every module once and in
import order, LIGHT Mathlib-free, LIGHT ∩ EXCL empty; lane A under `~/research/pr-lean.lock` (≤ 8 per acquisition, no
new module after 150 s), EXCL alone with lane B drained, LIGHT in a systemd scope with MemoryMax=3000M; stops at the
first non-zero exit or "declaration uses 'sorry'"; axiom check of 16 logs (status 4 otherwise). The test hooks
`B11_LEAN`, `B11_LOCK`, `B11_AXONLY` and `B11_INCREMENTAL` are unset in my wrapper `run-audit.sh` (it `unset`s them).
Sources shipped by one tar stream (`conj12s-audit7/ship.list`: the 997 files of `int-tools/ship11.list` plus
`lakefile.toml`, `lake-manifest.json`, `lean-toolchain`; hashes `conj12s-audit7/ivory-src.sha256`); on eventeo
`sha256sum -c`: 1000 OK; `leanpath.txt` copied from `~/research/f12s-int11/` (read only). Toolchain: Lean 4.36.0,
commit `611c117b…`. Result: pending.

## 4. Statements (trial; the check of record follows the build)

My check file `conj12s-audit7/Audit11.lean` (sha256 of the trial version `504b83f4…`; the present one adds three
negative controls and prints the `c12_63i` argument raw: `36d81f34…`) was compiled once, as a TRIAL, against the
BUILDER's `build/` (read only, `LEAN_PATH` only, no `-o`), inside the lock, 05:55:11 UTC, exit 0. Every line true:
type of `conj12_of_remaining16` == `F12S.Remaining16 → Niceness.conj12` (closed, one ∀); `Niceness.conj12` from
`NicenessConjectures.Statements`; each stage's fields == the previous minus the discharged one, same order, every
field type Expr-identical to `Remaining11`'s (19, 18, 17, 16, 15 of each); `Remaining16`'s fields are exactly the 15
of the brief; `Field69`, `Field63`, `Field67`, `Field68`, `Field55s`, `Field62`, `Field32` (values) Expr-identical to
the `Remaining11` fields; the five theorems have types `Field69`, `Field55s`, `Field62`, `Field32`,
`Field67 → Field68 → Field63`; in the five maps every argument is the same-name projection except exactly one:
`c12_32 := F12S.R10.c12_32_R10`, `c12_62 := F12S.R9.c12_62_M3`, `c12_55s := F12S.R8.S.c12_55s_M3`,
`c12_63i := F12S.R7.c12_63i_M3 R.c12_67 R.c12_68` (both arguments the projections of the same `R`),
`c12_69 := h69` with `conj12_of_remaining12_M3 R := conj12_of_remaining12 R F12S.R6.c12_69_M3`; the converse maps are
all projections; the `conj12_of_*` chain is `fun R => prev (map R)`; 21 `#print axioms`, all
`[propext, Classical.choice, Quot.sound]`. To be repeated against my own build.

## 5. Second kernel

Feasible: `~/research/cmp/src/lean4export` (commit `cd26dd8c…`) and `nanoda_lib` (`7aa17cf6…`) are built on eventeo.
I will run the two binaries directly with outputs in my own folder (the scripts in `TOOLS/CMP` write into
`~/research/cmp/out/`, an existing folder). Pending.

## 6. README and status text (first reading; to finish after the build)

- l. 3 "not a Lean proof of conjecture 12: the 15 hypotheses are recorded results that Lean does not prove": present,
  unweakened. Counts 15 / four proved (`c12_69`, `c12_55s`, `c12_62`, `c12_32`) / one derived (`c12_63i`, "DERIVED in
  Lean from the fields `c12_67`, `c12_68`, which remain hypotheses"): correct; `c12_63i` is never called proved.
- **Wording slip (defect, minor): l. 39 "This file is generated by `int-tools/gen_readme11.py`"** — it was generated by
  `int-tools/gen_readme12.py` (NOTES-INT11 §11), whose l. 538 still emits the old name.
- l. 19 "467 modules … (425 …, 8 track-N …, 24 of round 6, 10 of round 8 S)": correct by `int-tools/closure_r9.tsv`
  (425 + 24 + 8 + 10); NOTES-INT11 §6 says "11 round-8 S" (it counts `R8Defs`, which lies in `R8N/`): slip in the
  notes, not in the README.
- AI model names: none in files written by this program (`grep` over the package outside `Lumen/`: only the
  user name of the machine in paths and logs). Contributed files under `Lumen/` carry their contributor's attribution
  line ("Contributor: Lumen, model …") in all 59 `.lean` files of `Lumen/`; not changed.

## 7. Conduct so far

ivory: reading, `sha256sum`, `grep`, five short Python text scripts at `nice -n 19 ionice -c3`, `ulimit -v 1500000`,
`timeout 300` (load 0.07–2.50 before each; 2.50 once, at the limit, not above it), and one inline string patch of my
own check file (milliseconds, not under `nice`); nothing under `/tmp` or `/dev/shm`; no `lean`, `lake`, `cargo`,
`npm`. eventeo: new directory `~/research/f12s-int11-audit/`, hold file created; one trial compile of my check file
inside the lock (lock wait 2 min 42 s, compile 6 s). **Slip:** my start command chained `chmod && cat && uptime &&
nohup setsid ./run-audit.sh … &`, so the whole chain went to the background (the slip NOTES-INT11 §9 records for the
builder). Harmless here (nothing needed stdin; the script started and checks passed), but the PID `$!` printed was
that of the chain's shell (41591), not of the script; I read the real PIDs from `ps` and recorded them 40 s later
(`run-audit.pid`, 05:49:15 UTC). A first tar of my hash list landed in a subfolder of my build directory (tar strips
`../`); moved, nothing outside my directory written.
