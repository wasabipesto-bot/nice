# Brief for the legs of round 6 of the Lean package `conj12s` (`F12S`): the field `c12_69`

You are one of two builders (roles A and B) working at the same time on one Lean 4 development, or the auditor at
its end. Work alone; do not spawn subagents. Everything of ours is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory (paths below are relative to it). **The
message that gives you this brief names your role, your leg number(s), your files and the statements you prove.**

## What it is

`F12S/conj12s/` derives Dan Stoyell's `Niceness.conj12` from the 20 hypotheses of the structure `Remaining11`
(`F12S/conj12s/README.md`). It is a Lean check of the assembly, not a Lean proof of conjecture 12, and stays
described so while any hypothesis remains. Round 6 turns ONE written hypothesis, the field `c12_69` (record C12.69,
the contributor's `contrib/lumen/progression-grid/PROOF.md`, "PG"), into Lean: first into a purely numeric ledger
(milestone M2: `c12_69_of_ledger : Ledger69 rows lines leaves → Field69` without `sorry`), then the ledger itself by
kernel evaluation (M3).

**The specification is `F12S/DESIGN-ROUND6.md`: read it in full first** (Part 2 for the statements, Part 3 for the
numeric interface, Part 4 for the legs and what each imports). The statements you prove are in the sketch files
`F12S/sketch/round6/R6Defs.lean`, `R6Layer.lean`, `R6Ledger.lean` (namespace `F12S.R6`; every `sorry` there is a
statement for a builder). The written mathematics is in PG and in the texts the design names per statement
(`PUSH24/XII15/`, the contributor's `NB`, `SL` folders as the design cites them): read the part your leg formalises
in full before you write Lean.

## Rules

1. First read and obey `TOOLS/IVORY-RULES.md`. ivory is shared: reading and writing files only; **nothing under
   `/tmp` or `/dev/shm` on ivory, including drafts (your default scratch directory is under /tmp: do not use it)**;
   no `lake`, no `lean`, no cargo, no npm on ivory; no computation longer than a few seconds on ivory; every tool
   call under ten minutes with an explicit timeout; no foreground sleep and no background wait loops.
2. Compiling happens on eventeo (`ssh claude@eventeo`) in the SHARED directory `~/research/f12s-r6/` (`src/`,
   `build/` with the 140 compiled files of the package, `logs/`, `compile.sh`): one file at a time with
   `~/research/f12s-r6/compile.sh <Name>` (it compiles `src/<Name>.lean` to `build/<Name>.olean` under the lock
   `~/research/pr-lean.lock`, `nice -n 10`, `timeout 900`, and prints exit code, wall time and peak memory).
   **Never `lake update`, never `lake exe cache get`, never `lake build` of Mathlib; never touch
   `~/research/keep-up.*`; never `pkill` or `pgrep -f`.** The lock serialises compiles across all agents on that
   machine (the other builder, the evaluator's pilot): keep each compile short (split a file that takes more than
   three minutes), and import the smallest thing that works: a file that imports `F12S.Remaining11` costs 6.5 GB
   and five seconds before its first line, so import the package's individual modules you need instead. The
   machine has 15 GiB of memory: kernel evaluations (`decide +kernel`) of generated data are split so that no
   single file passes 6 GB or five minutes.
3. **File names.** All files of round 6 are flat modules with the prefix `R6` in `src/`: `R6Base` (the shared
   definitions, see 4), then per leg `R6Trap`, `R6Arith`, `R6Zero`, `R6Enc`, `R6EncSound`, `R6Master`, `R6Costs`,
   `R6Joint`, `R6Split`, `R6Row`, `R6Check69`, `R6Line`, `R6Diag`, `R6Final`, and generated data `R6Tables69`,
   `R6Rows69_<n>`, `R6Lines69`, `R6Leaves69_<n>` (the design's names `F12S/R6/Trap.lean` etc. are the names after
   integration, leg 16). The source of record is on ivory: `F12S/r6-work/src/` (Lean), `F12S/r6-work/gen/`
   (our generator scripts and their outputs). Edit there, copy YOUR files to eventeo `~/research/f12s-r6/src/`
   (one `scp`), compile, repeat. **You write only the files your message gives you.** You may import the other
   builder's finished files (their `.olean` is in `build/` once a leg is handed in); you never edit them. If you
   need a lemma that belongs to the other builder's unfinished leg, state it as an explicit hypothesis of your
   theorem or prove a private copy in your own file, and say so in your notes: do not wait and do not `sorry`.
4. **The shared definitions `R6Base.lean`** are the definitions of the sketch `R6Defs.lean` (every declaration that
   is not a theorem), copied verbatim, with no theorem and no `sorry`. Builder A creates and compiles it as the
   very first action of leg 1. Builder B begins leg 2 by reading, and checks that `build/R6Base.olean` exists
   before its first compile (look with a new call; never a waiting loop). After that nobody changes it without
   the procedure of rule 5. Definitions that the sketches `R6Layer.lean` and `R6Ledger.lean` introduce belong to
   the file of the leg that first needs them, verbatim.
5. **The statements are FROZEN** as in the sketch files: same names, same namespace, same types. If you find that
   one must change (it is false as stated against the written proof; it does not typecheck in your setting; a
   hypothesis is missing or superfluous), do not change it silently: write the proposed change and the reason at
   the top of your notes file, prove the corrected statement under the same name with the suffix `'`, and say so
   first in your hand-back. A wrong statement found is a result, not a failure.
6. No `sorry`, no `admit`, no `axiom`, no `native_decide`, no `opaque`, no `implemented_by`, no `unsafe` in
   anything you hand in. `decide` and `decide +kernel` are fine. At the end of each leg compile a small check
   file `R6Check<Leg>.lean` that prints the axioms of the leg's main results: exactly `propext`,
   `Classical.choice`, `Quot.sound` (fewer is fine); for kernel-evaluated data `Lean.ofReduceBool` and
   `Lean.trustCompiler` must NOT appear.
7. Our generator scripts are OURS: written by us (the referee's `contrib-checks/pr102/A/ledger.py` may be used as
   the base, as the design says); the contributor's scripts are read, never run. A generator runs on eventeo
   (seconds to minutes, `nice -n 10`, one process), not on ivory.
8. No model name in any file. Never state a clock time without `date -u` in the same call. An action the harness
   declines is not done by another route: report it (if it declines a write, return the content as text in your
   hand-back). Nothing is pushed to any git remote. Write nothing outside `F12S/r6-work/` (and
   `~/research/f12s-r6/` on eventeo). The package `F12S/conj12s/` is not touched before leg 16.
9. Keep notes as you go in `F12S/r6-work/NOTES-<role>.md`, newest leg first: what compiles (file, lines, sha256,
   exit code, wall time, peak memory), what is left, every deviation from the design, every private copy or
   added hypothesis. If you are cut off, the next agent continues from that file: write it so.
10. A leg is measured at 10 to 40 minutes. If a statement resists for more than about an hour of work, stop
    polishing: hand in what compiles, with the exact remaining goal (the Lean goal state as text) in your notes,
    and say what you tried. Do not weaken a statement to make it compile.

**Hand back (under 250 words):** the leg(s); what compiles without `sorry` (files, lines, exit codes, axioms); what
is left, with the exact goal; every deviation and every proposed change to a frozen statement (first, if any);
whether you can continue with your next leg in the same session (say which, and what it needs from the other
builder); anything of yours still running on eventeo (there should be nothing).

## Addendum of 2026-12-23 16:17 UTC: four builders, two more shared definition files (overrides the text above where they differ)

There are now four builders, A to D, each with its own notes file `F12S/r6-work/NOTES-<role>.md`. The legs of the
design's table §4.1 are assigned so:

| builder | legs (in this order) |
|---|---|
| A | 1 (done), 3 (done), 5 `R6Master`, 8 `R6Split`, 9 `R6Row`, 11 `R6Line`, 15 `R6Final` |
| B | 2 (done), 4 (done), 6 `R6Costs`, 7 `R6Joint`, 14 generated lines and leaves, 16 integration |
| C | `R6LedgerDefs` (below), 13 `R6Diag` |
| D | 10 `gen/gen69.py` and `R6Check69`, 12 generated tables and rows |

**Shared definitions, so that no declaration exists twice** (two files that both define `F12S.R6.Par` cannot be
imported together, and leg 9 imports nearly everything):

- `R6LayerDefs.lean` (builder B creates it at once, from what `R6Costs` already holds): EVERY declaration of the
  sketch `R6Layer.lean` that is not a theorem (`Par`, `SideOK`, `wt`, `alpha`, `clip`, `axisEx`, `boxEx`, `outEx`,
  `lineEx`, `fP`, `boxDirs`, `blockMaxSum` and any notation or instance), verbatim, importing `R6Base` (and
  `R6Trap` only if a definition needs it). No theorem, no `sorry`.
- `R6LedgerDefs.lean` (builder C creates it as its first action, after `build/R6LayerDefs.olean` exists): every
  declaration of the sketch `R6Ledger.lean` that is not a theorem, verbatim, EXCEPT `Leaf.check` and `Cover` (their
  bodies are leg 13's: they go into `R6Diag`) and `Ledger69` (it mentions `Cover`: it goes into `R6Final`, leg 15).
  So: `I₀`, `Qmax`, `Row` and all `Row.*`, `Line4`, `Line4.OK`, the structure `Leaf`, `Complete`. No theorem, no
  `sorry`.
- After that, NO leg file defines a declaration of a sketch file: it imports `R6Base`, `R6LayerDefs` or
  `R6LedgerDefs`. A definition a leg adds of its own gets a name that is not in any sketch, and is listed under
  "exported" in the notes. If you find a duplicate, the copy in the shared file wins: delete yours, re-compile, note
  it.
- A sign that a leg or a shared file is handed in: `build/<Name>.olean` exists AND the notes of its builder say
  DONE. Before importing another builder's file, look with a new call (never a waiting loop).

**Corrected statements so far** (rule 5; consumers use the primed name): A5 `det_dvd'` (leg 2, see `NOTES-B.md`);
D4 `axis_le'` (leg 6: `axis_le` is false for negative `P.w` or `P.p`; the primed form adds `0 ≤ P.w`, `0 ≤ P.p`, both
consequences of `SideOK`).

**The lock with four builders:** every compile still goes through `compile.sh` (one at a time). Keep each compile
under two minutes; a kernel evaluation that takes longer (leg 12's batches) is run only when the builder has
looked at `~/research/f12s-r6/logs/` and sees no compile of another builder in the last minute, in pieces of at most
five minutes each. Generator runs (Python) do not take the lock: `nice -n 10`, one process per builder.

(Table corrected 16:25 UTC: leg 8 `R6Split` is builder A's again, as in the design, so that it runs beside
builder B's leg 7; it needs leg 6 built.)

**Update of 16:37 UTC.** Corrected statements so far (rule 5; consumers use the primed names): A5 `det_dvd'`, D4
`axis_le'` (adds `0 ≤ P.w`, `0 ≤ P.p`), E3 `joint'` and E4 `box_le'` (both add `0 ≤ θ`: the frozen forms are false
for negative θ at I = 0). Built: legs 1 to 7 and both shared definition files. Leg 14 is split: builder B takes the
LINES (`R6CheckLine`: a `Nat`-only checker for `Line4.OK` on `R6Enc`, `R6CheckLineSound`: its soundness,
`gen/genlines.py`: our generator of the 22 retests, `R6Lines69`: the 22 by `decide +kernel`); builder C takes the
LEAVES after leg 13 (`gen/genleaves.py`, `R6Leaves69_<n>`, the discharge of `Cover`). Leg 16 stays with builder B.

**Update of 16:58 UTC.** One more corrected statement: D3 `split'` (leg 8; adds `0 ≤ P.w`, `0 ≤ P.p`, the defect of
D4). Built: legs 1 to 8, `R6LayerDefs`, `R6LedgerDefs`, `R6Diag` (without `leaf_sound`, which goes into
`R6DiagSound`). Builder A is on legs 9, 11, 15.

**Update of 17:39 UTC: the ledger gets a fifth field (decision of the director on builder A's finding).** The frozen
`Ledger69` does not link `lines` to the rows' survivors (with `lines = []` it can hold while a survivor with r ≤ cap
stays unexcluded), so J3 is not provable from it. Accepted under rule 5: `Ledger69'` = the four frozen fields plus

    lines_cover : ∀ e ∈ rows, ∀ D ∈ e.2, ∃ N : ℕ, 1 ≤ N ∧ D = (1, -(N : ℤ)) ∧ ∀ r, 1 ≤ r → r ≤ e.1.cap D →
      (∃ l ∈ lines, l.g = e.1.g ∧ l.d = e.1.d ∧ l.Q = e.1.Q ∧ l.t = e.1.t ∧ l.N = N ∧ l.r = r) ∨
      (e.1.g = 4 ∧ (e.1.Q = 3 ∨ e.1.Q = 4) ∧ e.1.t = 2 * e.1.Q ∧ N = 1 ∧ r ≤ 2)

(the exact text is the one in `R6Final` and at the top of `NOTES-A.md` under "FOR BUILDER B"; the second disjunct
follows builder C's hand-over). J3 is proved as `c12_69_of_ledger' : Ledger69' rows lines leaves → Field69`; the
frozen `Ledger69` is not defined. Milestone M2 is this primed theorem. The Boolean checker for `lines_cover` on
the encoded rows and lines, its soundness and the kernel run are builder B's. More corrected statements (rule 5):
J1 `row_sound'` (adds `u ≠ 0`), H1 `fixed_line'` (adds `u ≠ 0`, `1 ≤ l.N`, `l.b₀ < l.S`). Built: legs 1 to 9, 11,
`R6DiagSound`, `R6CheckLine` with its soundness, `R6Lines69_0` to `_4`. The auditor (leg 17) checks the five-field
ledger against PG §§4, 5 and the count 22 = 28 − 6.
