# Brief for the legs of round 13 of the Lean package `conj12s` (`F12S`): the field `c12_40` (base 9·2^i + 1, 21 ≤ i ≤ 57)

Written by the director on 2026-12-24 from `F12S/DESIGN-ROUND13.md` Part 7 and the phase-1 audit
(`F12S/r13-work/AUDIT-R13.md`, "Phase 1": "the design may be built as frozen"). You are one of the four builders
(1 to 4) of round 13. Work alone; do not spawn subagents. Everything of ours is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory (paths below are relative to it). **The
message that gives you this brief names your builder number, the clock times of the milestones and anything that
changed since this was written.**

## What it is

`F12S/conj12s/` derives Dan Stoyell's `Niceness.conj12` from its remaining hypotheses. It is a Lean check of the
assembly, **not a Lean proof of conjecture 12**, and every file and note you write says so where it names the
package. Round 13 proves the field **`c12_40`** (no nice two-run number in base 9·2^i + 1 for 21 ≤ i ≤ 57) from its
written text (the design's Part 2 names the texts, section by section, against the Lean that exists).

**The specification is `F12S/DESIGN-ROUND13.md`. Read it in full first** (Parts 2, 3, 4, 5, 6; Part 6.1 is the
leg table, 6.2 the order and hand-overs, 6.3 the milestones, 6.4 the kill criteria, 6.5 the raised limits, 6.6
the risks), then the phase-1 audit's section, then the text sections your legs formalise.

The frozen files are in `F12S/sketch/round13/`: `R13Chk.lean` (the checker; sha256 begins `4ec31ab39eb61db7`),
`R13Defs.lean` (begins `ac8f0c60eaa04114`), `R13Layer.lean` (the 34 inner statements with `sorry`, namespace
`F12S.R13`; begins `08c3dccadea54df3`), `R13Final.lean` (the four final proofs, no `sorry` of its own),
`R13Skel.lean` (the bodies of N2 and A4 with their scalar conditions as hypotheses), `R13DevT.lean` (the pattern
of rule 4 below), `R13Probe.lean`. `R13Chk`, `R13Defs` and `R13Layer` are compiled in `~/research/f12s-r6/build/`
on eventeo. **`R13Chk.lean` and `R13Defs.lean` are never edited** (one changed byte of a definition invalidates
every kernel run): a defect in a definition is reported, not repaired. **`R13Chk` is never compiled with
`compile.sh`**: its one compiled file is the runner's.

## Your legs

| builder | legs, in this order | modules |
|---|---|---|
| 1 | M12, M3, M4, M5a, M5, A6a, A6 | `R13M1Kernel`, `R13M3Count`, `R13M4Mass`, `R13M5Sub`, `R13M5Cert`, `R13A6Theta`, `R13A6Odd` |
| 2 | A3, A2, A1, A1bc, A4, A5, A7 | `R13A3Nest`, `R13A2Cost`, `R13A1U`, `R13A1Red`, `R13A4Claim`, `R13A5Freq`, `R13A7Even` |
| 3 | R1, R2, R3, N1, N2, S3a, S4 | `R13R1Int`, `R13R2Three`, `R13R3Two`, `R13N1Rows`, `R13N2Nec`, `R13S3Root`, `R13S4Loops` |
| 4 | S0, S1, S2, S3, S5, S6, F | `R13S0Eq`, `R13S1Lab`, `R13S2Ends`, `R13S3Chk`, `R13S5Fin`, the generated `R13Glue_21` … `R13Glue_57` and `R13Fin`, `R13F1Field`, `R13Check` |

The statements of each leg, what it imports from rounds 8, 10, 11, 12 and which legs it needs are the rows of
the design's 6.1; where this table and 6.1 differ, 6.1 wins and you say so. Hand-overs across builders (6.2):
M5 (1) → A4 (2); A6a (1) → A7 (2); S0 (4) → S4 (3), due within 30 minutes of the start; S3a, S4 (3) → S3, S5 (4);
R1, R2, R3, N2 (3), A5, A7 (2), A6 (1) → F (4). Builder 1 may do A6a early if builder 2 is waiting for it.

## Rules

1. **The section "Rules" of `F12S/BRIEF-LEG12.md` holds word for word** with `R12` read as `R13`, `round12` as
   `round13`, `r12-work` as `r13-work`, **except its rule 6's first paragraph, its rule 10 and its rule 12**,
   which rules 4, 7 and 8 here replace. In short, and binding: `TOOLS/IVORY-RULES.md`; ivory is for reading and
   writing files only; nothing under `/tmp` or `/dev/shm` (your default scratch directory is under /tmp: do not
   use it); every tool call under ten minutes with an explicit timeout; no sleep, no wait loops, no status
   polling (also not inside ssh); clock times only from `date -u` in the same call; kill only PIDs you started
   and recorded, never `pkill` or `pgrep -f`; no model name in any file; nothing pushed, posted or sent; other
   agents' files are read, not edited.
2. **Files.** Source of record on ivory: `F12S/r13-work/src/` (flat modules, names as in the table; your helpers
   carry your leg's prefix in lower case, `m4_…`, `a1_…`, `r2_…`, `s3_…`: two legs never define the same name).
   Notes: `F12S/r13-work/NOTES-<builder number>.md`, newest leg first. You write only your modules, your check
   file `R13Check<Leg>.lean` and your notes, and nothing outside `F12S/r13-work/`.
3. **Compiling.** On eventeo, one Mathlib-importing file at a time through `~/research/f12s-r6/compile.sh <Name>`
   (it takes the lock `~/research/pr-lean.lock` and has its own limit of 900 s: never wrap it in a shorter
   `timeout`; give the call at least 400 s; after a timed-out call look with a new call whether your `lean`
   still runs before you compile again; never end your turn on a queued compile). One compile per ssh call.
   Each compile under two minutes: split a file that takes longer. Import the smallest modules that work. After
   every compile the source on ivory and the file compiled on eventeo have the same sha256 (say so in the
   notes). Never `lake update`, `lake exe cache get`, a Mathlib build. Your hold file is
   `~/research/keep-up.f12s-r13-b<number>`: create it first, remove it at the end; touch no other hold file
   (`keep-up.f12s-r13-runs` and `keep-up.f12s-r6` are the director's), no other agent's folder, no audit folder
   (`~/research/f12s-int12-audit/`), no process that is not yours. Do not run the off script.
4. **A leg whose supplier is not DONE yet** imports the compiled sketch module `R13Layer` in the supplier's
   place and works in the sibling namespace `F12S.R13D` with `open F12S.R13`, exactly as `R13DevT.lean` shows.
   When the suppliers are DONE, replace the import of `R13Layer` by their modules and the namespace line by
   `namespace F12S.R13`, and only then compile the leg for good. A module never imports `R13Layer` together
   with a leg module. At the end of the round no leg module imports `R13Layer`, `R13Final`, `R13Skel` or
   `R13DevT`, and none declares anything in `F12S.R13D`. Look with a new call whether a supplier is DONE; never
   wait in a loop.
5. **DONE** means: the frozen statement proved under its frozen name with its type token for token (copied
   from `R13Layer.lean` or `R13Final.lean`, binders and all, never retyped), shown by an `example` in your check
   file that restates the frozen type and closes it with your theorem; `compile.sh` exit 0; `#print axioms`
   shows only `propext`, `Classical.choice`, `Quot.sound` or fewer; no `sorry`, `admit`, `axiom`,
   `native_decide`, `opaque`, `implemented_by`, `extern`, `unsafe`; the notes say DONE with the file, its line
   count, the compile time and the axioms. **A primed, weakened or changed statement is NOT DONE and does not
   close the round.**
6. **Raised limits.** Your notes list EVERY `set_option` line of your files: file, line, option, value, reason.
   A line that is not in the notes is a defect of the notes; the auditor greps. Expected only in A2, A1, S2, S5
   (design 6.5); anywhere else, say why first.
7. **Kill criteria (design 6.4).** A frozen statement found false or unprovable as frozen: stop that leg, write
   the smallest instance and a test that shows it first in your notes and first in your hand-back; do not go on
   with a primed statement as if it were the leg. A kernel-run theorem that fails, or a run module killed by
   the cap: builder 4 creates `~/research/design13/runs2/STOP` and reports the module and its log. If at
   milestone M2 neither M5 nor R2 is DONE, say so at once in your hand-back.
8. **Tests and models exist.** The design's Part 4 lists what was tested; the scripts of `F12S/design13-work/`
   may be re-run on ivory only if they take under a few seconds and under the wrapper of
   `TOOLS/IVORY-RULES.md`, otherwise read their outputs. The phase-1 audit tested every statement again at
   degenerate parameters (`F12S/audit19-work/p1/`). Test your own statement at its smallest instance before an
   hour of proof all the same.

## Notes for particular legs

- **Builder 4, the kernel runs.** They were STARTED BY THE DIRECTOR at 14:28 UTC on 2026-12-24: two batches
  (`batchP.txt`, `batchQ.txt`) in `~/research/design13/runs2/`, Mathlib-free, outside the lock. You do NOT start
  batches. First action: check the sha256 of `R13Chk.lean` and `R13Defs.lean` in `~/research/f12s-r6/src/`
  against the design's 3.1; read `runs2/krun.log` ONCE (count the `END … exit 0` lines, look for any other
  `END` line and for the two `BATCH_DONE` lines) and say what you found. The runner does NOT copy its results:
  when both `BATCH_DONE` lines are there and every `END` line reads `exit 0`, YOU copy the 169 `R13Run*.olean`
  from `runs2/` to `~/research/f12s-r6/build/` (24 are there already from the design; `cp -p`, then compare the
  count and the sha256 of both sides); never copy a module whose `END` line is missing. The checker's compiled
  file in `build/` stays as it is. The logs are read when you need them, never polled. Then S0. After the runs
  and S5: generate the glue with `mkruns.py gen13.out R13Chk.lean OUT R13S5Fin` (design Part 5, "After the
  runs"), copy the generated sources into `F12S/r13-work/src/` as well, and compile the 38 modules one per call
  in the order `R13Glue_21` … `R13Glue_57`, `R13Fin`.
- **S0** (builder 4, due first): one `rfl` lemma per definition of `R13Chk`, in ordinary notation, proved by
  `rfl`; the soundness legs rewrite with them and never unfold a raw definition by `simp`.
- **A1** (builder 2): the margin of `ubound_r` is 1.74·10⁻⁵. Bound (1 + 4^k/(4T²))² against u_k²·2^k in exact
  rationals, with both sides squared; no decimal bound of a square root; no slack given away in an
  intermediate estimate.
- **Layer M** (builder 1) is the weakest point of the round (new analysis on round 10's Poisson formula; A4
  waits for M5). M5a is frozen separately so that the Fourier part and the counting part can be checked apart.
- **R2, R3** (builder 3) are new real-phase arguments with no model proof in Lean; `R12R1Int` is what exists.
- **N2 and A4**: start from the bodies in `R13Skel.lean` and close their scalar conditions.
- **F** (builder 4): the four proofs of `R13Final.lean` verbatim in `R13F1Field`; `R13Check` holds an `example`
  of every frozen statement of the round with its verbatim type; `#print axioms F12S.R13.c12_40_R13` shows no
  `sorryAx`.

## Hand back (under 300 words, full sentences)

Every primed or failed statement first, with its instance; then, leg by leg, what is DONE (file, lines, compile
time, axioms); what is left, with the exact goal; what you need from another builder; your `set_option` list
(or "none"); any slip against the rules; anything of yours still running on eventeo (there should be nothing)
and that your hold file is removed.
