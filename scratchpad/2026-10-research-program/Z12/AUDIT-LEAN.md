VERDICT PENDING: the audit is in progress (nothing below is a verdict yet).

# R3: Lean audit of the outside proof of conjecture 1 (package `Niceness-1-Lean-494` in danstoyell/nice_numbers_research at df752ab)

*Auditor: one agent of this program, working alone (assignment R3 of `Z12/BRIEF.md`, which replaced assignment HC of
`W3/BRIEF.md`). Labels as in `Z3/AUDIT-LEAN.md`: **[verified]** = checked by me, with how; **[read]** = read only;
**[claim]** = the source's claim, unchecked; **[judgement]** = my judgement. All times from `date -u`. Evidence:
`Z12/audit-lean/` on ivory; `~/research/nice1-audit/` on eventeo.*

## State and next step

- 2026-12-24 04:27 UTC: started. Read: `Z12/BRIEF.md`, `Z3/AUDIT-LEAN.md`. Nothing verified yet. Nothing of mine runs anywhere.
- 04:31 UTC: **points 1 and 3 done on ivory [verified]** (details go into the sections below when written):
  (1) zip sha256 = 9ee9192e232b274ad69a7c71abf088d091a0ead2c7332715908d0330332bb1c6 = the author's README; zip against the
  unpacked folder: 489 files same, 0 different, none missing or extra (`audit-lean/zip_vs_folder.py`, `zip-vs-folder.out`);
  the four statement files of the package are byte-identical to the author's head df752ab; `Statements.lean` is
  byte-identical to our pinned 7eb2feab and `Basic.lean` differs from 7eb2feab in one doc comment (on `abbrev I`) only
  (copies of the Z3 audit); `Lemmas.lean`, `Machine.lean` against the pinned copy on eventeo and the commit 0fdccc5: still to do.
  (3) `prepare.py` and `scripts/{low,spectrum,jointweyl,middle}.py` READ line by line: they only read sha256-pinned files of
  the Nice3-proof checkout, slice line ranges, apply literal replacements and write 39 `.lean` files (5 + 2 + 1 + 31); no
  network, no other effect. Not run. Our own `audit-lean/regen39.py` reproduces them from the clone at 389b0ab (clean
  worktree): all 39 outputs have the sha256 listed in the package's `sha256.json`; the 488 archive files listed there
  match too (`gen39-check.out`). `build-serial.sh` (serial `lean -o` per line of `modules.txt`, then `lean --run Batch.lean`)
  and `Batch.lean` (a kernel replay program with IO) read; not run.
- 04:35 UTC: **THE REBUILD RUNS on eventeo.** Driver `~/research/nice1-audit/build-nice1.sh`, **PID 23222**, started
  **2026-12-24T04:35:25Z** (from `date -u` in the starting call; the driver's own first log line says the same PID).
  Log `~/research/nice1-audit/build.log` (one line per module); end marker **file `~/research/nice1-audit/END`**
  (`ALL DONE <time>` or `FAILED <module> <time>`). 498 compiles in the order of `order.txt`: the 494 modules of
  `modules.txt`, the author's `SievePos`, `Corollaries`, our `AuditR3`, `AuditR3Cor`. Resumable (`done/<module>.ok`):
  after a power loss start it again with `cd ~/research/nice1-audit && nohup setsid bash build-nice1.sh >/dev/null 2>&1 </dev/null &`.
  Hold file `~/research/keep-up.nice1-audit` exists (to be removed at the end of the audit). First module: 5 s, peak 6.35 GiB.
  Before the start [verified]: Lean 4.36.0 commit 611c117b on eventeo; the nine package revisions of the package's
  `lake-manifest.json` equal the git heads of the built packages used (`leanc/digitsum-crude/.lake/packages`, all
  clean; Mathlib fc4f59e5) (`audit-lean/eventeo-mathlib-revs.txt`); no lake command; `modules.txt` is a dependency
  order (0 violations; imports outside the project: Mathlib modules only; `order-check.out`); the 39 modules were
  regenerated a second time on eventeo from `~/research/nice3-audit/src` and equal the ivory ones; all 494 files of
  the compile tree have the sha256 of the package's `sha256.json`, the two corollary files equal the clone's
  (`tree-sha256.txt`, `eventeo-setup.out`).
- Next (static, while it runs): the scan (point 4); `Exact.lean` against the pinned `conj1` (point 2); `Lemmas.lean`,
  `Machine.lean` against the pinned copy and 0fdccc5; `verify.py`, `replay.sh`, `Audit.lean` read; the corollaries'
  statements; reservations. After the marker: logs, axioms, source hashes compiled, second kernel, the report proper.
- 2026-12-24 04:39 UTC: static points 1 to 4 written below (§§1–4, 6); §5 result, §7 (axioms from our own file), §8 (second kernel)
  wait for the end marker. One reading of the build at 04:37:52Z: 3 modules done, the fourth (`AuxNice3`, 566 KB) running.
  **Expected end [judgement]:** about 90 minutes of compile time if the lock were free; the lock is shared with a full
  build until about 07:00 UTC and with two designers, so between about 06:15 and 09:30 UTC.
- 2026-12-24 04:39 UTC: second reading at 04:39:40Z: 5 of 498 done, all exit 0; `AuxNice3` took 204 s (201 s in the Z3 audit), the
  others 5 to 6 s; the driver PID 23222 is alive. **Handed back to the director with the driver running.** On ivory
  nothing of mine runs (`ps` read at hand-back).
- **On resume:** read `END`; copy `build.log` and `logs/` to `Z12/audit-lean/eventeo-logs/`; check every line is `exit 0`,
  no warning of `sorry`, every `#print axioms` line within [propext, Classical.choice, Quot.sound]; compare the sha256
  prefixes of the compiled sources with `tree-sha256.txt`; compare the set of `depends on axioms` lines with the
  author's `lake-build.log`; read `logs/AuditR3.log` and `logs/AuditR3Cor.log`; then the second kernel (lean4export +
  nanoda as in `Z3/audit-lean/recheck-nanoda.sh`, roots `r3_dan_conj1`, `Niceness.conjecture_one` and the five
  corollaries); provenance of the .olean files; remove `~/research/keep-up.nice1-audit`; first line = verdict.

## 1. The sources are the published ones **[verified]**

- **Clone.** `Z12/src-df752ab/` is at commit `df752abec56968393ce0c07ad56ade17a4b13774` with a clean worktree (a shallow
  clone: one commit).
- **Archive.** sha256 of `Niceness-1-Lean-494.zip` = `9ee9192e232b274ad69a7c71abf088d091a0ead2c7332715908d0330332bb1c6`,
  the value in the author's README (computed on ivory and again on the copy on eventeo).
- **Unpacked folder against the archive.** All 489 files of the zip are byte-identical to the unpacked folder; nothing is
  missing and nothing is extra (`audit-lean/zip_vs_folder.py`, `zip-vs-folder.out`; the zip is read in memory, nothing is
  extracted).
- **The four statement files** (`NicenessConjectures/{Basic,Lemmas,Machine,Statements}.lean` in the package):
  - byte-identical to the author's files at his head df752ab (same git blob ids `191f3f0e`, `7cd2f147`, `a25bae35`,
    `5b928e04`) and at the commit his README names, `0fdccc56eca4c004d15769cda1c175c99e652bae` (2026-12-23T04:50:20Z;
    files fetched read-only with `gh api` into `audit-lean/dan/`);
  - against the revision this program's packages pin (`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, `F12S/conj12s/lake-manifest.json`;
    fetched the same way): `Lemmas`, `Machine`, `Statements` byte-identical; `Basic` differs in one doc comment (the
    comment on `abbrev I`, line 81) and in nothing else. So the code of the statement files is the pinned code.
- **Counts.** `modules.txt` lists 494 modules: 455 are files of the archive, 39 are regenerated (§3). The 494 files have
  100,462 lines (the package README's figure). The 455 archive modules have 39,716 lines by newline count; the author's
  README says 39,088 [observed difference in a line count; nothing depends on it]. Two `.lean` files of the archive are
  not in `modules.txt` and are not compiled by us: `Batch.lean` (a replay program, §3) and `checks/Small.lean` (an
  optional example).

## 2. The statement **[verified, except the last bullet, which waits for the build]**

- `Niceness.conj1` is defined in `NicenessConjectures/Statements.lean` (byte-identical to the pinned file, §1):
  `∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b → Q b 2 3 1 ≤ (b / 2) * (b / 2 - 1) * Q b 2 3 0`. That file imports only
  `NicenessConjectures.Basic` and `NicenessConjectures.Machine`, which import only `Mathlib`: the statement is elaborated
  before any module of the package exists, so no proof module can change what its text means.
- `Exact.lean` restates it as `last_two_labels_expanded`. Its type is token for token the pinned body (39 tokens), the
  only difference being the prefix `Niceness.` on `powTwoFamily` and on the two `Q` (mechanical comparison, in the state
  log above; the prefix is needed outside the namespace).
- The final theorem is `theorem conjecture_one : Niceness.conj1 := Audit.of_strips Audit.StripLayout.strips` at the end
  of `Joined.lean` (lines 933–938), inside `namespace Niceness`, with no hypotheses [read].
- **In plain mathematics [read from the definitions].** There is B such that for every b = 2^k with k ≥ 3, 4 ∤ k and
  b ≥ B: Q₁(b) ≤ (b/2)(b/2 − 1)·Q₀(b). Here Q_j(b) is the number of n in A_b (the roots n < b^(⌊(b−2)/5⌋+1) with
  ℓ_b(n²) + ℓ_b(n³) = b and n² + n³ ≡ ⌊b(b−1)/2⌋ mod b − 1) whose word (the digits of n² followed by those of n³) is
  pair-balanced at level j: every pair of labels {2i, 2i+1}, i < b/2, supplies exactly two letters, exactly j pairs use
  their even label twice and exactly j use their odd label twice. Q₀(b) is the number of nice numbers of base b.
- **The statement has content at small bases [verified by hand; A₈ = {20, 21} from `Z3/AUDIT-LEAN.md`].** In base 8,
  21² = 671₈ and 21³ = 22055₈: the pairs {0,1}, {6,7} give one letter each way, {2,3} uses 2 twice, {4,5} uses 5 twice;
  so 21 counts in Q₁(8). 20² = 620₈, 20³ = 17500₈ has three zeros and is not pair-balanced. So Q₁(8) = 1, Q₀(8) = 0 and
  the inequality is false at b = 8: the threshold B is needed.
- **The statement alone does not give a nice number.** `conj1` holds trivially at a base where Q₁ = 0. Existence comes
  from the intermediate bound 11·M ≤ 25·Q₀ (the author's corollaries, §6), not from `conj1`.
- Our own check file `audit-lean/AuditR3.lean` (compiled last but one by the driver) states
  `example : Niceness.conj1 := Niceness.conjecture_one`, re-elaborates the pinned text of `Basic.lean` and of the `conj1`
  block (revision 7eb2feab) verbatim in a fresh namespace `DanR3`, proves `Niceness.conj1 ↔ DanR3.conj1` by `Iff.rfl`
  and `DanR3.conj1` from the package's theorem, and prints the axioms. **Result: pending.**

## 3. The outside programs, read and not run **[read]**; the 39 modules regenerated by our own script **[verified]**

- `prepare.py` (10 lines): calls `scripts/low.py`, `scripts/spectrum.py`, `scripts/jointweyl.py`, `scripts/middle.py`
  with the path of the Nice3-proof `lean` directory and its own directory as output. Nothing else.
- `scripts/low.py`: reads `Nice3.lean`, stops unless its sha256 is `d4149ddc…`; writes `LowArithmetic`, `LowFourier`,
  `LowCurve`, `LowHead`, `LowBand`: a fixed header, then fixed line ranges of `Nice3.lean` and fixed closing lines;
  for `LowHead` (lines 8731–10815) it applies 20 literal text replacements (the finite set `D : Finset ℕ` becomes the
  package's `D : Bag`, and the proof lines that this change breaks are rewritten).
- `scripts/spectrum.py`: reads `Middle`, `Windows`, `Projection`, `Sparse`, `Height` (each sha256-pinned); writes
  `TariffBase` and `Tariff`: a new header and namespace `Niceness.SparseWork`, fixed line ranges with `open`, `variable`,
  `namespace`, `end`, `local notation` lines dropped, one new 7-line theorem `separated`, and three spacing replacements.
- `scripts/jointweyl.py`: writes `WeylLinear`: a header, lines 50–70 of `Middle.lean` (sha256-pinned), a footer.
- `scripts/middle.py`: for 31 modules of Nice3-proof (each sha256-pinned): replaces `Niceness` by `AuxNiceness`
  everywhere, `import X` by `import AuxX`, deletes the `#print axioms` lines, writes `Aux<Name>.lean`. So these 31 are
  the audited modules of conjecture 3 in a renamed namespace; the proof of conjecture 3 itself (`Conjecture3.lean` and
  the 11 modules after `LegalDense`) is not among them.
- All four only read the pinned files, slice, replace and write text: no network, no subprocess, no other effect.
- **Our reproduction.** `audit-lean/regen39.py` (ours) does the same with our own code (the 31 name–digest pairs are
  taken from `middle.py` as data by a regular expression). Run on ivory against the clone
  `2026-11-external/zeolite-nice3-1223` (HEAD 389b0ab, clean) and again on eventeo against `~/research/nice3-audit/src`
  (the tree the Z3 audit compiled): the two outputs are identical, and **all 39 files have exactly the sha256 recorded
  for them in the package's `sha256.json`**, the manifest inside the archive whose hash the author published
  (`gen39-check.out`). The 488 archive files listed in that manifest match it too. Against the author's build: his
  build README says his `verify.py` run "checked 527 file digests", i.e. the same manifest [claim]; after our build the
  `depends on axioms` lines of his `lake-build.log` are compared with ours (§5, pending).
- `build-serial.sh`: makes a new directory, compiles every line of `modules.txt` with `lean -o`, then runs
  `lean --run Batch.lean modules.txt`. `Batch.lean`: an `IO` program that imports Mathlib, reads each module's `.olean`
  and replays its constants into the kernel, stopping on any new axiom; it skips constants marked unsafe or partial
  and counts them. `replay.sh`: runs `leanchecker --verbose` on each module. `verify.py`: checks the manifest digests,
  the import graph from `Audit`, the recorded `replay.log` and `verification.log`, the git blob ids of the four
  statement files, and one finite combinatorial identity in base 8; it runs no Lean. None of these was run here.
- `Audit.lean` is module 494: imports and `#print`/`#check`/`#print axioms` reports only.

## 4. Scan of every Lean source **[verified]** (498 files, 101,359 lines: the 457 `.lean` files of the archive, the 39 regenerated modules, the author's two corollary files; `audit-lean/scan.py`, `scan-summary.txt`, `scan-raw.txt`)

| construct | hits |
| --- | --- |
| `sorry`, `admit`, `axiom` (declaration), `native_decide`, `ofReduceBool`, `implemented_by`, `extern`, `unsafe`, `partial`, `opaque` | 0 in the 494 modules and the corollaries. The matches are words in comments (`sorry` once in `Statements.lean`, `admit` 3, `axiom` once in `Consequences.lean`, `partial` once in `LowShift.lean`) and the text of `Batch.lean`. |
| `elab`, `macro`, `syntax`, `declare_syntax_cat`, `run_cmd`/`run_elab`/`run_meta`, `#eval`, `initialize`, `#exit`, `export`, `universe`, `deriving`, `termination_by`, `open private`, notation that is not `local` | 0 |
| `IO`, `Lean.` meta code | only in `Batch.lean` (not a module of the build; not compiled or run by us) |
| `set_option` (208 lines, 102 files) | four option names in all: `maxHeartbeats` (up to 3,000,000), `maxRecDepth` (up to 100,000), `exponentiation.threshold` (up to 33,000), `linter.constructorNameAsVariable false`. None touches the kernel check. |
| `local notation` (228) and one `local instance` | `cj` and `cc` for `starRingEnd ℂ`; `local instance … DecidableEq (Fin b) := Classical.typeDecidableEq _` in `ManyRetain.lean`. Local: not visible to an importing file. |
| `open … in` (17) | `open Classical in` (6), `open scoped Classical in` (1), `open Fin.NatCast in` (9), `open Niceness.Audit.Circle in` (1) |
| `instance` (16 besides the local one) | the `Decidable` instances of the statement files and their copies in `AuxNice3`/`LowFourier`; `Fintype`/`Nonempty` for `Aux H r` in `AllRows.lean`; `Decidable (HasProfile …)` in `Levels.lean` |
| `attribute [local irreducible]` (9), `@[irreducible] def cutoff` (1) | in the regenerated copies of zeolite's modules; they only restrict unfolding |
| `private` (76 declarations in 32 files) | 70 theorems, 4 definitions, 1 lemma, 1 structure; none has the name of an object of the statement |
| zero-width, bidirectional, private-use or control characters, no-break spaces | 0 |

- **No object of the statement is defined a second time.** Outside the statement files and the `AuxNiceness` copies, the
  only declarations whose short name equals a name used by `conj1` or `conj2` are `abbrev Q (b L u a t : ℕ)` in
  `PairedLayoutScale.lean` and `theorem word` in `PairedSlopeOrbit.lean`; both live in sub-namespaces of
  `Niceness.Audit`, so their full names differ from `Niceness.Q`, `Niceness.word`, and the kernel would in any case
  reject a second `Niceness.Q`. No namespace of the package is named like a standard one (`Nat`, `Real`, `Finset`, …).
- Since the package exports no notation, macro or syntax, a file that imports it (ours) is parsed with Mathlib's
  syntax alone.

## 5. Our own rebuild **[setup verified; result pending]**

- **Setup.** New directory `~/research/nice1-audit/` on eventeo. Lean 4.36.0 (commit 611c117b). The nine package
  revisions in the package's `lake-manifest.json` (Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, plausible,
  LeanSearchClient, importGraph, proofwidgets, aesop, Qq, batteries, Cli) equal the git heads of the built packages
  under `~/research/leanc/digitsum-crude/.lake/packages`, each with a clean worktree
  (`audit-lean/eventeo-mathlib-revs.txt`). No lake command, no download, Mathlib not rebuilt.
- **What is compiled.** `tree/`: read-only copies at their module paths of the 455 archive modules, the 39 regenerated
  modules, the author's `SievePos.lean` and `Corollaries.lean`, our `AuditR3.lean` and `AuditR3Cor.lean`. All 494
  package files have the sha256 of the package manifest; the two corollary files equal the clone's (`tree-sha256.txt`).
  `Batch.lean` and `checks/Small.lean` are not in the tree.
- **Order.** `modules.txt`, which is a dependency order (checked by our `order_check.py`: 0 violations; the only
  imports from outside the project are Mathlib modules), then `SievePos`, `Corollaries`, `AuditR3`, `AuditR3Cor`.
- **Method.** `audit-lean/build-nice1.sh` and `batch.sh`: one Lean process at a time, run from `tree/` as
  `lean -o build/<module path>.olean <module path>.lean` under `nice -n 19`, a 12 GiB systemd memory cap without swap
  and `timeout 7200`; `LEAN_PATH` = the nine built package directories, the toolchain's `lib/lean`, and `build/`. The
  shared lock `~/research/pr-lean.lock` is taken per batch (at most 8 modules; no new module after 150 s) and released
  between batches, with a 2 s pause inside the driver so that waiting builds get the lock.
- **Result:** pending (see "State and next step").

## 6. The author's corollaries: statements **[read; axioms pending the build]**

`corollaries/SievePos.lean` (imports only `NicenessConjectures.Lemmas`) and `corollaries/Corollaries.lean` (imports
`Joined`, `Consequences`, `SievePos`) were written by the conjectures' author on top of the package.
- `not_conj2 : ¬ conj2` inside `namespace Niceness.Audit.Corollaries`; his file also states
  `example : ¬ Niceness.conj2 := …`. `Niceness.conj2` is defined in `Statements.lean` with `RAM.RunsWithin` from
  `Machine.lean`, `rootLen` and `niceList` from `Basic.lean`: all three files carry the pinned code (§1). So it is the
  negation of the pinned `conj2`.
- `nice_numbers_unbounded (B : ℕ) : ∃ b ≥ B, ∃ n ≥ B, Nice b n`: for every B, some base b ≥ B (not: every base) has a
  nice n ≥ B.
- `exists_other_nice : ∃ b n, Nice b n ∧ b ≠ 10`.
- `every_large_base : ∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b → ∃ n, Nice b n`: one threshold B, then EVERY b = 2^k with
  k ≥ 3, 4 ∤ k, b ≥ B. B is not a number: it is `max D (2^7)` with D from `many_nice`, which comes from the package's
  estimates.
- `many_nice : ∃ B, ∀ b ∈ powTwoFamily, B ≤ b → 11 * mainTerm b ≤ 25 * (niceList b).length` with
  `mainTerm b = |A_b|·((b − 1)·b!/b^b)` (`Estimate.lean`).
- `SievePos.A_pos {b} (hf : b ∈ powTwoFamily) (hb : 2^7 ≤ b) : 0 < (A b).card`.
- Our file `audit-lean/AuditR3Cor.lean` restates each of these as an `example` with the type written out and prints the
  axioms. **Result: pending.**

## 7. Axioms from our own files: pending. ## 8. Second kernel: pending.

## 9. Reservations (preliminary; to be completed with the build's result)

1. Checked by machine only. Nobody here has read the 100,462 lines; R1 reads the mathematics separately.
2. The threshold B is not a number, in `conj1` and in `every_large_base`. "Large" may hide an astronomical bound (the
   proof of conjecture 3 it builds on needs b = 2^s with s beyond about 10^15, `Z3/AUDIT-LEAN.md`).
3. Only the family b = 2^k, k ≥ 3, 4 ∤ k is covered: no odd prime powers, no other bases.
4. `conj1` by itself does not assert that a nice number exists (§2). Existence, `¬ conj2` and the count 11·M ≤ 25·Q₀ are
   in the author's two files, which the package's own checks (its `Batch.lean` replay, its logs) do not cover; they are
   covered here only by our compile and, if feasible, the second kernel.
5. No explicit second nice number is exhibited anywhere.
6. Mathlib's compiled files are taken as built for this program's own packages; they were not rebuilt for this audit.

## 10. Rule notes (so far)

- No subagents. Nothing written under `/tmp` or `/dev/shm`. No lake, lean or compiler on ivory; on ivory only Python
  text scripts of at most a few seconds, niced, under `ulimit -v` and `timeout`.
- None of the outside programs was run (`prepare.py`, `scripts/*.py`, `verify.py`, `build-serial.sh`, `replay.sh`,
  `Batch.lean`); nothing was written into the clone. The Lean files of the package are compiled on eventeo with our
  own commands only.
- Read-only requests to GitHub: eight files and one commit record of the author's public repository (`gh api`, as in
  the Z3 audit). Nothing was pushed, posted or sent.
- The driver contains `sleep 2` between batches (a pause of the detached driver to hand the lock over, not a wait in a
  tool call).
- `~/research/keep-up.nice1-audit` was created by me and still exists; no other `keep-up.*` was touched.
