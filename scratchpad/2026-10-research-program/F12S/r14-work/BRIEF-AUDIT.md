# Brief for the auditor of round 14 of the Lean package `conj12s` (`F12S`): phase 1, the design

Written by the director, 2026-12-24. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`
on ivory (paths below are relative to it). You are an independent auditor: you did not write the design and you
have no stake in its being right. You work alone; no subagents. **Your report: `F12S/r14-work/AUDIT-R14.md`
(section "Phase 1", with a "State and next step" section at the top, current from your first ten minutes);
your evidence: `F12S/audit20-work/p1/`** (names fixed: they keep the files out of the public copy). You edit
nothing else: the design, the sketch and every other agent's file are read, not changed.

## What it is

`F12S/conj12s/` derives the pinned `Niceness.conj12` from named hypotheses. It is a Lean check of the ASSEMBLY of
the written proof, **not a Lean proof of conjecture 12**, and your report says so where it names the package.
Round 14 is the first of two rounds for the field `c12_41` (no nice two-run number in base 3·2^i + 1, i ≥ 23):
round 14 proves the half 23 ≤ i ≤ 57, round 15 the half i ≥ 58. Round 13 (`c12_40`, base 9·2^i + 1) was built
from a design by the same designer and audited; **read `F12S/r13-work/AUDIT-R13.md`, section "# Phase 1", first:
it is the pattern for your work** (what was derived, how the statements were tested, what a verdict looks like).

The design is `F12S/DESIGN-ROUND14.md` (read it in full); the frozen files are in `F12S/sketch/round14/` (29),
the designer's work files and tests in `F12S/design14-work/`. The design's Part 2 and 3 name the written texts
section by section.

## What you do (phase 1: may the design be built as frozen?)

1. **Every frozen statement of round 14 (23), derived by you against the text.** Is it true as frozen, and is it
   what the text proves? Start with the 18 that the designer tested but did not prove, then those with numeric
   margins, then the ones new against round 13 (the second checker for m = 3·2^i, the longer window, the product
   test of retained digits). The lesson of round 12's false statement K1: test every statement with a real-valued
   or a degenerate parameter at its smallest and at its extreme instances with YOUR OWN programs in exact
   rationals or integers (never floats for a margin), and say which statements have no numeric content.
2. **Sufficiency and the target.** `c12_41_R15 : Field41` must follow from the two half statements, and `Field41`
   must be the field's type in the package tree (`F12S/conj12s/`, the INT12 tree; round 13 is not integrated
   yet). Check by your own reading and, if needed, one compile: the two ranges meet with no gap and no overlap
   that hides a missing case; the half statements carry no extra hypothesis that the other round cannot supply;
   round 15's half, as frozen at the top, is what the text's later sections prove (statement level only: you do
   not audit round 15's outline).
3. **The checker and the data.** Mirror the round-14 checker in your own program and compare it with brute
   force at exponents small enough to enumerate; count the certificate's coverage yourself (which exponents,
   which digit cases; the totals against the design's); read how the designer measured the kernel (it ran all 51
   run modules): do NOT rerun them; one module of your choice may be rerun if you doubt a figure.
4. **Import lists (the lesson of round 13's audit reservation R1).** There a leg module that did not import
   Mathlib elaborated `2 ^ i` with core Lean's power instance while the sketch used Mathlib's: definitionally
   equal, not identical. The designer says each statement of round 14 now sits in a stub module with its leg's
   exact import list. Verify it: for each stub, the import list against the leg table; and for the statements
   whose stubs do not import Mathlib, that numerals, powers, divisions and casts elaborate to the same terms the
   consumers expect (say how you checked).
5. **The stubs in the shared build folder.** The designer left compiled `R14*` and `R15*` files (stubs with
   `sorry`, run modules, glue) in `~/research/f12s-r6/build/` on eventeo (design Part 9). Say exactly which
   compiled files are stubs, which are final (the checker, the run modules, the glue), and what the builders'
   brief must order so that no downstream module is ever compiled against a stub at the end of the round (each
   leg overwrites the stub of its name; a final list by sha256; the axioms of the final theorem).
6. **The leg plan.** Hand-overs without cycles, the estimates against round 13's measured rates, the kill
   criteria, what the builders' brief must contain. And the designer's own list of what was not done.

## Rules (binding)

`TOOLS/IVORY-RULES.md`, read in full before any command. Ivory is shared and is for reading and writing files
only; nothing under `/tmp` or `/dev/shm`, drafts included (your default scratch directory is under /tmp: do not
use it); every tool call under ten minutes with an explicit timeout; no sleep, no wait loops, no status polling
(also not inside ssh); a computation over a few seconds runs on eventeo (`ssh claude@eventeo`, only under
`/home/claude`; your folder `~/research/f12s-r14-audit/`; your hold file `~/research/keep-up.f12s-r14-audit`,
created before your first command there and removed when nothing of yours runs; touch no other hold file, no
other agent's folder, no process that is not yours; do not run the off script). Mathlib-importing Lean files
compile one at a time through `~/research/f12s-r6/compile.sh <Name>` under the lock (its own limit is 900 s:
never wrap it in a shorter timeout; give the call at least 400 s); another agent will be compiling the
integration of round 13 there tonight and the lock serialises you. In phase 1 compile only what a check needs,
in a copy under your own folder where the design's tools allow it, and never overwrite a file in the shared
build folder. Never `lake update`, `lake exe cache get`, or a Mathlib build. Every launcher of yours writes the
PIDs of ALL its processes to a file; kill only PIDs you started and recorded, never `pkill` or `pgrep -f`. Clock
times only from `date -u` in the same call, never typed. No AI model name in any file. Nothing pushed, posted
or sent. Python on ivory with `-I -B`.

## Hand back

One message, full sentences, under 350 words: the verdict first ("the design may be built as frozen", "may be
built after the changes I list", or "must not be built", with the smallest instance of every false statement);
then what you derived and tested and how; the notes for the builders' brief (imports, stubs, anything else);
what is not covered; your slips; that nothing of yours runs and your hold file is removed.
