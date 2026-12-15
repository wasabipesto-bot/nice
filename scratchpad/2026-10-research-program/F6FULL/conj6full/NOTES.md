# conj6full: the pinned `Niceness.conj6constructive`, unconditionally (line F6FULL, final assembly)

Package `~/research/leanc/conj6full` on eventeo (own git repository, nothing pushed); this directory is its mirror
on ivory (sources and logs only: no `build/`, no `lib/`; hash list `../conj6full.MIRROR.sha256`). Toolchain Lean
v4.36.0, Mathlib `v4.36.0` (fc4f59e5), the conjectures repository pinned at
`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`. No new mathematics: a case split over k < 29 that hands each case to an
existing, separately built theorem, and `F6P.conj6constructive_of_small29`. No source file of any other package was
edited, copied or renamed (see "Copied or renamed files").

## The statement (as compiled, `Conj6Full/Main.lean`, printed by `Check.lean`)

```lean
theorem Conj6Full.conj6constructive : Niceness.conj6constructive :=
  F6P.conj6constructive_of_small29 small29
```

`Check.lean` (compiled, never imported; no olean) prints `#check`/`#print axioms`, checks with
`#guard_expr type_of% Conj6Full.conj6constructive =ₛ Niceness.conj6constructive` that the declared type is the pinned
constant itself (syntactic equality, not up to unfolding), and restates by `Iff.rfl` that the pinned constant unfolds
to the pinned text (copied from conj6p's `Check.lean`).

**Result (final run 2, 2026-12-15 23:06:22–23:07:12 UTC, commit `e925f23`, `logs/final/`):** `Conj6Full/Main.lean`
exit 0; `Check.lean` exit 0 and prints

```
Conj6Full.conj6constructive : Niceness.conj6constructive
'Conj6Full.conj6constructive' depends on axioms: [propext, Classical.choice, Quot.sound]
'Conj6Full.small29' depends on axioms: [propext, Classical.choice, Quot.sound]
F6P.conj6constructive_of_small29 Conj6Full.small29 : Niceness.conj6constructive
```

(the `#guard_expr` and the two `example`s pass silently); `leanchecker Conj6Full.Main` exit 0; forbidden-construct
scan of `Conj6Full/Main.lean` and `Check.lean`: 0 hits (the raw grep, comments included, also 0 lines).

## The nineteen exponents

`F6P.conj6constructive_of_small29 (h : ∀ k, 3 ≤ k → k < 29 → ¬ 4 ∣ k → ∃ n, n ∈ Niceness.I (2^k) ∧ 3 * 2^k ≤
4 * Niceness.distinctLetters (2^k) n)` (package conj6p, audited PASSED, `F6P/conj6p/AUDIT.md`). `Conj6Full.small29`
discharges `h` by `interval_cases k` and one `exact` per case (the seven multiples of 4 between 4 and 28 by
`(h4 (by norm_num)).elim`). Every used theorem has the statement `∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 *
Niceness.distinctLetters (2^k) n`, which is the goal itself (the binder `∃ n ∈ s, p` is `∃ n, n ∈ s ∧ p`).

| k | theorem used | module (olean taken from) | package | audit status at assembly |
|---|---|---|---|---|
| 3 | `F6W.witness_3` | `F6W3` (conj6w/build) | conj6w | PASSED (`F6W/conj6w/AUDIT.md`) |
| 5 | `F6W.witness_5` | `F6W5` (conj6w/build) | conj6w | PASSED |
| 6 | `F6W.witness_6` | `F6W6` (conj6w/build) | conj6w | PASSED |
| 7 | `F6W.witness_7` | `F6W7` (conj6w/build) | conj6w | PASSED |
| 9 | `Conj6Full.witness_9` := `rw [show (2:ℕ)^9 = 512 by norm_num]; exact ⟨Lumen.Small.n9, Lumen.Small.output512⟩` | `AtPin` (conj6w/build) | contributed `AtPin.lean`/`Witness.lean` (Lumen, `contrib/lumen/c6-perturb`) | checked in `contrib-checks/pr11/CHECK.md`; the same two files (sha256 below) are also inside the audited conj6w and conj6w2 |
| 10 | `Conj6Full.witness_10` (the same with 1024, `n10`, `output1024`) | `AtPin` | as k = 9 | as k = 9 |
| 11 | `F6W.witness_11` | `F6W11` (conj6w2/build) | conj6w2 | PASSED (`F6W2/conj6w2/AUDIT.md`) |
| 13 | `F6W.witness_13` | `F6W13` (conj6w/build) | conj6w | PASSED |
| 14 | `F6W.witness_14` | `F6W14` (conj6w2/build) | conj6w2 | PASSED |
| 15 | `F6W.witness_15` | `F6W15` (conj6w2/build) | conj6w2 | PASSED |
| 17 | `C6K.witness_17` | `C6K.Witness` (conj6k/build) | conj6k | PASSED (`F6K/conj6k/AUDIT.md`) |
| 18 | `C6K.witness_18` | `C6K.Witness` | conj6k | PASSED |
| 19 | `C6K.witness_19` | `C6K.Witness` | conj6k | PASSED |
| 21 | `C6K2.witness_21` | `C6K2.Final21` (conj6k2-27/build) | conj6k2 library, built in conj6k2-27 (k = 21 moved to style 3 there) | k = 21 PASSED in `F6K2/conj6k2/AUDIT.md` and `F6K2/conj6k2-26/AUDIT.md` in the earlier layouts; the style-3 version of conj6k2-27 is NOT YET AUDITED |
| 22 | `C6K2.witness_22` | `C6K2.Final22` (conj6k2-27/build, built by this leg) | conj6k2 (files byte-identical to the audited ones) | PASSED (`F6K2/conj6k2/AUDIT.md`) |
| 23 | `C6K2.witness_23` | `C6K2.Final23` (as 22) | conj6k2 | PASSED |
| 25 | `C6K2.witness_25` | `C6K2.Final25` (as 22) | conj6k2 | PASSED |
| 26 | `C6K2.witness_26` | `C6K2.Final26` (as 22) | conj6k2-26 (files byte-identical) | PASSED (`F6K2/conj6k2-26/AUDIT.md`) |
| 27 | `C6K2.witness_27` | `C6K2.Final27` (conj6k2-27/build) | conj6k2-27 | **not yet audited** at the time of assembly (built and passed 2026-12-15, `F6K2/conj6k2-27/NOTES.md`) |

The conditional theorem's dependencies conj6a (F6A), conj6r (F6R), conj6x (F6X) are those of conj6p (audited
there and in their own audits).

The contributed files: `Witness.lean` sha256 `e43e17e36a983aeb6f453d14f3b322c07402a08c041577e8a4296d460ecdc28d`,
`AtPin.lean` `2cb3a1c1c198264ed9058f3eb36889c5012f193f0bc0aef6d3499ba44e00de29`, identical in the public working copy
`~/projects/niceness-conjectures/contrib/lumen/c6-perturb/`, in `contrib-checks/pr11/lean/`, and in `src/` of conj6w
and conj6w2 (eventeo and ivory mirrors). The assembly loads the olean that conj6w built from them.

## Copied or renamed files

None. No source file of any package was copied, renamed or edited; no module of another package was recompiled.
The assembly imports the other packages' existing oleans in place, through the search path below. The only new files
are this package's own: `Conj6Full/Main.lean`, `Conj6Full/Milestone.lean`, `Check.lean`, `build.sh`,
`tools/wrap.py` (byte-identical to conj6p's `tools/wrap.py`), `tools/forbidden.py` (conj6p's with `unsafe` and
`partial` added to the pattern and one comment line), `.gitignore`, `lean-toolchain`, `NOTES.md`.

## Search path and the module-name clashes

`build.sh` sets `LEAN_PATH` explicitly (no `lake` is run; it is printed in full at the top of each
`logs/<stage>/summary.txt`), in this order:

1. Mathlib and its dependencies: `~/research/leanc/digitsum-crude/.lake/packages/{Cli, batteries, Qq, aesop,
   proofwidgets, importGraph, LeanSearchClient, plausible, mathlib}/.lake/build/lib/lean`. Every package involved
   (conj6w, conj6w2, conj6k, conj6k2-27, conj6p, conj6a, conj6r, conj6x) has `.lake/packages/mathlib` linked to this
   same directory (checked with `readlink -f`), so all oleans were compiled against the same Mathlib oleans;
2. the conjectures library: `~/research/leanc/conj10/.lake/packages/niceness-conjectures/conjectures/lean/.lake/build/lib/lean`
   (git head `7eb2feab…`; every package links here);
3. `~/research/leanc/{conj6a, conj6r, conj6x, conj6p}/.lake/build/lib/lean` (F6A.*, F6R.*, F6X.*, F6P.*);
4. `conj6full/lib/`, a farm of symlinks made by `build.sh` at every run (no copies):
   `Witness.olean, AtPin.olean, F6W3/5/6/7/13.olean → ../conj6w/build/`; `F6W11/14/15.olean → ../conj6w2/build/`;
   `C6K → ../conj6k/build/C6K`; `C6K2 → ../conj6k2-27/build/C6K2`;
5. `conj6full/build/` (Conj6Full.*);
6. the toolchain's `lib/lean`.

Clashes, resolved in the open:
- conj6w and conj6w2 both have top-level modules `Witness` and `AtPin`: sources byte-identical (sha256 above), and
  the oleans are byte-identical too (`Witness.olean` `6c8c6f9d…`, `AtPin.olean` `1bc80b2a…`); `build.sh` checks both
  by sha256 at every run and stops on a difference. Only conj6w's are on the path; conj6w2's `F6W11/14/15` were
  compiled against byte-identical copies.
- The top-level `Check` modules of conj6w, conj6w2, conj6k (and `Check*` of conj6k2-27) define top-level names such
  as `witness_17`; none of them is on the path (the farm links only the modules listed).
- conj6k2, conj6k2-26 and conj6k2-27 have the same module names (`C6K2.*`); only conj6k2-27's `build/C6K2` is on the
  path. Its sources for 22, 23, 25 (and 26) are byte-identical to the audited ones (its `DIFF-FROM-25.md`,
  `DIFF-FROM-26.md`; `gen/mkk.py check` reproduced every generated module byte for byte in step 0 of the run below).
- Names: `F6W.n11` (k = 11 root, conj6w2) and `Lumen.Small.n11` (the 1,500-letter non-root, `Witness`) coexist; only
  fully qualified names are used. The assembly's own names are `Conj6Full.witness_9`, `witness_10`, `small29`,
  `conj6constructive` (milestone: namespace `Conj6Full.Milestone`, never imported with Main).

Environment of every Lean process: `LEAN_NAT_MAX_SIZE=8589934592` (a GMP size limit, as in conj6k2-27), PATH with
the toolchain's `bin` first (leanchecker runs `lean` by name), systemd user scope `MemoryMax` = available − 3 GB,
`MemorySwapMax=0`, nice 19, timeout 3000 s; a step waits until the cap is ≥ 10 GB.

## The unified conj6k2 build (in conj6k2-27, by this leg)

The brief: build the conj6k2 library's modules for k = 22, 23, 25, 26 in `~/research/leanc/conj6k2-27/` with its own
`build.sh`, no source edits, so that its `Check.lean` (all six exponents) builds. Command (in
`~/research/leanc/conj6k2-27`, commit `72667d9`, clean):

```
LEAN_NAT_MAX_SIZE=8589934592 CORE_SCOPE=1 MINCAP_GB=9 MAXWAIT=1800 PY_VMEM_KB=9000000 KEEP=1 RESUME=1 \
  setsid nohup ./build.sh 22 23 25 26 > logs/nohup-22-23-25-26.out 2>&1 < /dev/null &
```

(`RESUME=1` had nothing to resume: this tag had no earlier run; `PY_VMEM_KB=9000000` only raises the cap of the
untrusted certificate generators, as in the k = 27 run.) Result: **`=== conj6k2 build OK`**, 21:01:32–23:06:08 UTC,
`logs/22-23-25-26/summary.txt` (and one log per step) in conj6k2-27 (left untracked there: I did not commit in
another agent's repository; also untracked there: `logs/nohup-22-23-25-26.out`, `build-22-23-25-26.bashpid`).

| part | steps | exit | wall (incl. waits) | max peak RSS |
|---|---|---|---|---|
| gen-check, benes 22/23/25/26, pack-26 | 7 | all 0 | 21:01:32–21:04:22 | 2.0 GiB (benes-26) |
| k = 22 modules (G, K, Final22) | 11 | all 0 | –21:13:42 (incl. G22_pk 115 s; and the 7-min pause below) | 6.5 GiB (Final22) |
| k = 23 | 19 | all 0 | –21:19:47 (G23_pk 260 s) | 6.6 GiB |
| k = 25 | 49 | all 0 | –21:54:38 (G25_pk 1,585 s) | 6.5 GiB |
| k = 26 | 77 | all 0 | –22:18:30 (G26_pk 231 s) | 8.3 GiB (K26_n14) |
| Check26, Check27, **Check (all six exponents)** | 3 | all 0 | 22:19:30, 22:19:45, 22:20:01 | Check: 10,119 MiB, 16.4 s |
| leanchecker, one module per process (156 modules + 3 Checks) | 159 | all 0 | 22:20:11–23:06:08 (incl. the 6-min pause below) | 9.4 GiB (replay of Check) |

No `sorry`/`error` line in any log. `Check.log`: `witness_21 … witness_27` and `C6K2.witness_21 … _27` each depend
on `[propext, Classical.choice, Quot.sound]`. Disk after: `build/` 52.6 GB, `cert/` 3.1 GB, 61.7 GB free on eventeo.

**Two pauses (interleaving, so that only one Lean process of mine ran at a time).** I stopped the `build.sh` bash
process (PID 1360103, the `pid` line of its summary) with `kill -STOP` while its current child step was still
running, waited for that child to exit, ran a conj6full stage, checked that no Lean process of mine was left, and
resumed it with `kill -CONT`: 21:06:01–21:13:11 (milestone; the step G22_pk was running and ended normally, its
`exit 0` line is time-stamped 21:13:11 because the stopped script wrote it on resumption) and 22:26:03–22:31:58
(final run 1; the replay of `C6K2.K25_p` was running and ended normally). No step was killed or interrupted;
per-step timeouts belong to the child processes and were not affected.

## Build table (conj6full)

All on eventeo, `./build.sh <stage>` detached, one Lean process at a time; times UTC from the logs; peak RSS is
`ru_maxrss` of the Lean process (it includes the touched pages of the mmapped oleans: Mathlib ≈ 6.5 GiB plus the
k = 27 literals).

| run | commit | step | exit | wall | peak RSS | cap |
|---|---|---|---|---|---|---|
| milestone run 1 (`logs/milestone-run1/`) | ee8fbd6 | `lean -o … Conj6Full/Milestone.lean` | 0 | 14.7 s | 9,792 MiB | 11.4 GiB |
| | | `leanchecker Conj6Full.Milestone` | **1**: "could not execute external process 'lean'" (leanchecker runs `lean` by name; `build.sh` then put the toolchain `bin` first on PATH) | 0.2 s | — | |
| milestone run 2 (`logs/milestone/`), 21:12:37–21:13:03 | dfbfaa4 (+ mode 755 of build.sh, `dirty=2`) | Milestone | 0 | 10.3 s | 9,829 MiB | 11.5 GiB |
| | | `leanchecker Conj6Full.Milestone` | 0 | 15.2 s | 9,328 MiB | |
| | | forbidden scan | 0 hits | | | |
| final run 1 (`logs/final-run1/`), 22:31:12–22:31:51, during the second pause | a960a15 | `lean -o … Conj6Full/Main.lean` | 0 | 12.7 s | 10,132 MiB | 11.5 GiB |
| | | `lean Check.lean` | 0 | 10.2 s | 10,145 MiB | |
| | | `leanchecker Conj6Full.Main` | 0 | 16.0 s | 9,667 MiB | |
| **final run 2** (`logs/final/`), 23:06:22–23:07:12, after the unified build ended OK | e925f23 (`dirty=1`: the tracked `logs/nohup-final.out`) | Main | 0 | 15.1 s | 10,171 MiB | 11.5 GiB |
| | | Check | 0 | 18.2 s | 10,122 MiB | |
| | | `leanchecker Conj6Full.Main` | 0 | 16.0 s | 9,663 MiB | |
| | | forbidden scan | 0 hits | | | |
| probe (`logs/probe-replay-no-natmax.log`), 23:07:21 | e925f23 | `leanchecker Conj6Full.Main` **without** `LEAN_NAT_MAX_SIZE` | 0 | 15.2 s | 9,661 MiB | 11.5 GiB |

Milestone axioms: `Conj6Full.Milestone.conj6constructive_of_four` depends on `[propext, Classical.choice,
Quot.sound]` (hypotheses `Fact 22`, `Fact 23`, `Fact 25`, `Fact 26`, `Fact k` := the goal shape).

**What the leanchecker replay of the final module needed:** about 9.5 GiB of resident memory (a cap of 11.5 GiB was
given), 16 s; `LEAN_NAT_MAX_SIZE` was set in the recorded runs but is not needed (the probe without it passes: the
module only loads the k = 27 literals, it evaluates nothing). `leanchecker <module>` replays that module's own
declarations against the imported environment; the imported modules are replayed in their own packages' runs (the
k = 22, 23, 25, 26 ones in the unified run above, k = 21 and 27 in the conj6k2-27 leg, the rest in their audits).

## Git heads

Every package used, on eventeo (`~/research/leanc/<dir>`), at the time of the final run 2 (tracked files clean in all):

| package | git head | note |
|---|---|---|
| conj6full | see the last commit (`git log`); final run 2 built `e925f23` | this package |
| conj6p | `96963fd212aab3b7cbd1f07c417d4a43458094f0` | untracked there (not mine): `NOTES.md`, `logs/full.log` |
| conj6a | `604cf0bb2ab85b8a2570136519fa42e05437fea7` | |
| conj6r | `4fa0a793bfeb1124a61d73dc7c6c3c8eaf9c079c` | |
| conj6x | `ccdcdf8a37148fc505a73a4f6c0e68a63a5713d5` | |
| conj6k | `4ac765fec9f683f6ac07db1fe63a3dce62a7e0e0` | |
| conj6k2-27 | `72667d9bebaad91699e5b80bf13c903a5a6a08b6` | untracked: this leg's `logs/22-23-25-26/`, `logs/nohup-22-23-25-26.out`, `build-22-23-25-26.bashpid` |
| conj6w | not a git repository | sha256 of sources and oleans below |
| conj6w2 | not a git repository | sha256 below |
| niceness-conjectures (`conj10/.lake/packages/niceness-conjectures`) | `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` | the pin |
| Mathlib (`digitsum-crude/.lake/packages/mathlib`) | `fc4f59e5` (manifest of conj6p) | |

conj6w (eventeo; `src/` identical to the ivory mirror `F6W/conj6w/src/`): `src/AtPin.lean 2cb3a1c1…`,
`src/Witness.lean e43e17e3…`, `F6W3 c97e6523…`, `F6W5 7f096bc6…`, `F6W6 24b6805a…`, `F6W7 37b58937…`,
`F6W13 3f2f0fc3…`; oleans `AtPin 1bc80b2a…`, `Witness 6c8c6f9d…`, `F6W3 ce2bafbe…`, `F6W5 271a79dc…`,
`F6W6 3512ab92…`, `F6W7 158f80b5…`, `F6W13 6e84f141…`.
conj6w2 (identical to `F6W2/conj6w2/src/`): `F6W11 100cfb9a…`, `F6W14 a8c54b8d…`, `F6W15 82813dc6…` (and the same
`AtPin`, `Witness`); oleans `F6W11 d2c239a6…`, `F6W14 fad54e29…`, `F6W15 491959f7…` and the same `AtPin`, `Witness`
oleans as conj6w.

## For an auditor of the assembly

Look first at:
1. `Conj6Full/Main.lean` (about 90 lines): the import list, the 26 cases of `small29` (each `exact` names the theorem
   for that k; the multiples of 4 are refuted from `h4`), the two numeral-base rewrites for k = 9, 10, and the last
   line. Then `Check.lean` (the `#guard_expr` syntactic check and the `Iff.rfl` restatement of the pinned text).
2. `build.sh`: the search path and the symlink farm (is every module taken from the package the table says?), the
   sha256 clash check for `Witness`/`AtPin`.
3. The k = 27 dependency: `C6K2.witness_27` is not yet audited; the assembly is unconditional only modulo that audit
   (and the audit of the conj6k2-27 style-3 version of k = 21, whose earlier layout was audited).

What must be rebuilt for an audit of the assembly (one Lean process at a time, a machine with about 12 GiB free and
about 60 GB of disk for the k = 21–27 oleans):
- conj6full itself: `./build.sh final` (about 1 minute; needs every olean below in place);
- the conj6k2 library in one directory with all six exponents: the conj6k2-27 checkout with its own `build.sh` (here:
  the k = 21 and 27 oleans of the k = 27 leg plus this leg's 22, 23, 25, 26 run), or a fresh clone built with
  `./build.sh 21` then `KEEP=1` runs for 22 23 25, 26, 27 (settings as in its NOTES.md; about 4–5 hours);
- nothing else needs rebuilding if the auditor accepts the existing, audited oleans of conj6w, conj6w2, conj6k,
  conj6p/a/r/x (byte-identical sources to their audited mirrors); otherwise those packages' own `build.sh`.
`leanchecker Conj6Full.Main` replays only the assembly's own declarations; it trusts the imported oleans, which are
replayed in their own builds.
