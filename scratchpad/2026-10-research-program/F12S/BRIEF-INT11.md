# Brief INT11 (2026-12-24): integrate rounds 6, 7, 8 (and 9 when its audit is in) into the package `F12S/conj12s/`

Written by the director. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on ivory.
You are the integration builder. You work alone (no subagents). Read first, in this order:
`TOOLS/IVORY-RULES.md` (it binds; see "Rules"), `F12S/conj12s/NOTES-INT10.md` (the PATTERN of an integration round:
follow its sections 1 to 8 step for step), `F12S/conj12s/README.md` (what the package is), `F12S/conj12s/build-all.sh`,
`F12S/conj12s/int-tools/` (`gen_remaining11.py`, `gen_readme11.py`, `toposort.py`, `wrap.py`).

## What the package is, and what must stay true

`F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named hypotheses:
`F12S.conj12_of_remaining11 : F12S.Remaining11 → Niceness.conj12`, with 20 fields. It is NOT a Lean proof of
conjecture 12 and no text of yours may say or suggest that it is. After this round it is the same kind of object with
fewer fields.

## What is audited and ready (each as a stand-alone theorem, in the auditors' own rebuilds from empty)

| round | field removed | theorem | audit report (verdict "yes") | files to copy byte-identical |
|---|---|---|---|---|
| 6 | `c12_69` | `F12S.R6.c12_69_M3 : Field69` | `F12S/r6-work/AUDIT-R6.md`, "Phase 2" | `F12S/audit11-work/INTEGRATION-SHA256SUMS` (225 files) |
| 7 | `c12_63i` | `F12S.R7.c12_63i_M3 : Field67 → Field68 → Field63` (fed `R.c12_67`, `R.c12_68`) | `F12S/r7-work/AUDIT-R7.md`, "Phase 2" | the list with sha256 in that section |
| 8 | `c12_55s` | `F12S.R8.S.c12_55s_M3 : Field55s` | `F12S/r8-work/AUDIT-R8.md`, "Phase 2: result" | the list of 76 files at the end of that report |
| 9 | `c12_62` | `F12S.R9.c12_62_M3 : Field62` | **NOT YET AUDITED** (the rebuild runs; `F12S/r9-work/AUDIT-R9.md`) | `F12S/r9-work/pkg/MANIFEST-R9.txt` (473 modules), final list from the auditor |

Sources of record: `F12S/r6-work/src` (and `gen/lean4`), `F12S/r7-work/src`, `F12S/r8-work/src`, `F12S/r9-work/src`;
integration DRAFTS by the builders (read them; they are drafts, check everything): `F12S/r6-work/pkg/`,
`F12S/r7-work/pkg/`, `F12S/r8-work/pkg/`, `F12S/r9-work/pkg/` (each: `F12S/Remaining1k.lean`, `build-all.sh`,
`MANIFEST-Rk.txt`, `README-Rk-draft.md`). Each audit report has a section on what remains for the integration: do
every item of those sections (among them: the axiom check must accept a SUBSET of the three standard axioms, because
`rows69_survData` depends on `[propext]` only and `l6_cover` on `[propext, Quot.sound]`: exact rule below; the stale
generated tables `gen/manifest_R6M3.tsv`, `r7-work/gen/manifest_R7M3.tsv`, `manifest_R6M3_now.tsv` carry the old
`R6M3` hash `add0b9bf…`, the source of record is `2dd4ffbe…`: regenerate, do not copy; record genN4's block size
40000). Track N of round 8 (`R8N*`) is NOT part of this integration except where round 9's closure imports it.

## The task

1. **Stages.** `Remaining12` = `Remaining11` minus `c12_69`; `Remaining13` = minus `c12_63i`; `Remaining14` = minus
   `c12_55s`; `Remaining15` = minus `c12_62` (ONLY when the director confirms round 9's verdict). For every stage:
   the remaining field blocks are token-for-token the blocks of the previous structure (generated from it by a
   script `int-tools/gen_remaining12.py` in the manner of `gen_remaining11.py`, not typed), `remaining(k−1)_of_remaining(k)`
   with bare projections and the one new term, the converse where the pattern has one, and
   `conj12_of_remaining(k) R := conj12_of_remaining(k−1) (remaining(k−1)_of_remaining(k) R)`. The headline of the round is
   `conj12_of_remaining14` (or `15`). The proposal `Remaining15n` (narrowing `c12_65o` to bases below 10⁹ through
   `R9Follow65o`) is NOT part of this round unless the director says so after the round-9 auditor's word.
2. **Copies.** Byte-identical, `cmp` after copying, hashes into sha256 lists in the manner of INT10; a name-clash
   check before copying (the round modules are top-level modules `R6…`, `R7…`, `R8S…`, `R9…`: choose their place in
   the package as the drafts intend, one directory per round, and say what you chose). Generated Lean files (ledger
   rows, tables, case files): either copied byte-identical from the audited sources with the generator beside them,
   or regenerated and compared byte for byte; say which for each family. No audited file is edited. Existing `.lean`
   files of the package are not edited, except `CheckAll.lean` (as in the pattern).
3. **Build files.** `build-all.sh` (previous kept as `int-tools/build-all.sh.prev11`, and so on for every replaced
   file): from an EMPTY `build/`, every file, dependency order checked by `toposort.py --check`, stop at the first
   non-zero exit or `declaration uses 'sorry'`. The round adds about 800 files, many of them kernel-heavy and
   Mathlib-free: design the script so that a full run on eventeo takes hours, not a day (for example: files that do
   not import Mathlib run in a second lane outside the Lean lock, each under a memory cap; Mathlib files one at a
   time under `flock ~/research/pr-lean.lock`, ONE acquisition per batch of up to eight files, no new file after
   150 s of holding). Limits on eventeo: 15 GB of memory in all, your processes together under 12 GB, at most three
   Lean processes of yours at once, `nice -n 10` or weaker. The axiom check at the end: every `#print axioms` line of
   `CheckAll` must list only axioms from {`propext`, `Classical.choice`, `Quot.sound`} (a subset is accepted, anything
   else fails), and the count of lines must be the expected number; a result with NO axiom line ("does not depend on
   any axioms") is counted separately and reported.
4. **`CheckAll.lean`**: `#check` and `#print axioms` of the new headline, of each stage's theorems, of the four final
   theorems and of the main intermediate results the auditors listed.
5. **README** by a generator `int-tools/gen_readme12.py` (previous README kept as `.prev11`): the chain to the new
   headline; the list of the fields that remain (16 after four rounds, 17 after three) with the designers' groups
   recounted; for each removed field one honest paragraph: what the Lean theorem states, from what (round 6, 8, 9: a
   numeric ledger checked by the kernel, with the row counts; round 7: derived from the fields `c12_67` and `c12_68`
   and a numeric ledger), what its auditor covered and did NOT cover (copy the auditors' own "not covered" lists),
   the rule-5 corrections of round 8 and the deviations of round 9 as their notes state them; the label of every new
   unit is "audited as a stand-alone theorem; integration not yet audited" until the integration audit. Keep the
   sentence that this is a Lean check of the assembly from hypotheses and not a Lean proof of conjecture 12. Copy the
   four round audit reports into the package as `AUDIT-R6.md` … `AUDIT-R9.md` (R9 only when it is final). No
   Anthropic model name anywhere in a file of yours; no login name of the Mac, no absolute home path of it.
6. **Full rebuild on eventeo** in a NEW directory `~/research/f12s-int11/` (do not delete or change
   `~/research/f12s-int/` or any other tree; take `lakefile.toml`, `lake-manifest.json`, `leanpath.txt`,
   `lean-toolchain` as the pattern says). Never `lake update`, never `lake exe cache get`, never `lake build` of
   Mathlib. Before the start create the hold file `~/research/keep-up.int11` (the director removes it). Start the
   run detached (`nohup setsid`), PID into `build-all.pid`, start time from `date -u` in the same call.

## Order of work and hand-backs

- **Hand-back 1 (preparation done, no full build yet):** stages 12 to 14 written and each compiled once on eventeo
  against the builders' existing `~/research/f12s-r6/build` or an auditor's tree (read only: copy what you need into
  your own tree) as a quick test; the generators, the copies, the build script (`toposort --check` clean), `CheckAll`,
  the README generator ready. Say what you chose and what deviates from the drafts. The director then tells you
  whether round 9 (stage 15) is included, and you add it.
- **Hand-back 2:** right after the detached start of the full build (PID, number of files, expected duration, the
  line that marks the end in `build-all.log`). The director resumes you when it has ended.
- **Hand-back 3:** the result (files, exit codes, the axiom lines' count, times, peak memory), `build-all.log` copied
  back, `NOTES-INT11.md` written in the manner of `NOTES-INT10.md`, the README regenerated. An independent auditor
  follows; write the notes for that reader.

## Rules

- `TOOLS/IVORY-RULES.md` binds: on ivory only editing and computations of a few seconds; nothing under `/tmp` or
  `/dev/shm` on ivory, drafts included; every tool call under ten minutes with an explicit timeout; no foreground
  sleep, no wait loops (also not inside ssh), no status polling; no cargo, lake, npm or lean on ivory.
- eventeo (`ssh claude@eventeo`, only under `/home/claude`): other work runs there and is never touched: the
  round-9 auditor's driver (PID 137065, shares the lock in batches), a long stream of track N (PID 101541, outside
  the lock, until about 05:00 UTC), a research batch of another line. Kill only processes whose PID you recorded
  yourself; never `pkill`, never `pgrep -f`. Do not run the off script. `scp` drops the execute bit.
- Nothing is pushed to any git remote; nothing is written outside `F12S/conj12s/` on ivory (your notes included)
  except this: nothing. The working copy `~/projects/niceness-conjectures` is read only.
- A clock time in a file comes from `date -u` in the same call.
- If a file's hash does not match an auditor's list, if a stage does not typecheck with the audited term, or if a
  draft claims something the sources do not show: stop and report; no repair of an audited file.
