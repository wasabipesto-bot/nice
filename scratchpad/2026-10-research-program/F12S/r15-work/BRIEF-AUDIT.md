# Brief for the auditor of round 15 of the Lean package `conj12s` (`F12S`): phase 1, the design

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`
on ivory (paths below are relative to it). You are an independent auditor: you did not write the design and you
have no stake in its being right. You work alone; no subagents. **Your report: `F12S/r15-work/AUDIT-R15.md`
(section "Phase 1", with a "State and next step" section at the top, current from your first ten minutes);
your evidence: `F12S/audit21-work/p1/`** (names fixed: they keep the files out of the public copy). You edit
nothing else: the design, the sketch and every other agent's file are read, not changed.

## What it is

`F12S/conj12s/` derives the pinned `Niceness.conj12` from named hypotheses. It is a Lean check of the ASSEMBLY of
the written proof, **not a Lean proof of conjecture 12**, and your report says so where it names the package.
The field `c12_41` (no nice two-run number in base 3·2^i + 1, i ≥ 23) is proved in two rounds: round 14 (the
half 23 ≤ i ≤ 57) is built and under audit; **round 15 proves the half i ≥ 58, `c12_41b_R15 : Half41b`**, from
the written text TD §§5–8 (`~/projects/niceness-conjectures/contrib/lumen/three-dyadic/PROOF.md`, read only).
Its nearest built relative is round 12 (`c12_39`, base 9·2^i + 1; sources `F12S/r12-work/src/`, audit
`F12S/r12-work/AUDIT-R12.md`). Round 12's design had ONE FALSE frozen statement (K1 `count2`, false at a
degenerate parameter), found only in the build: finding such a statement now is the purpose of this audit.

The design is `F12S/DESIGN-ROUND15.md` (read it in full); the frozen files are in `F12S/sketch/round15/` (30),
the designer's work files, tests and generated modules in `F12S/design15-work/`. Patterns for your work:
`F12S/r13-work/AUDIT-R13.md`, section "# Phase 1", and `F12S/r14-work/AUDIT-R14.md`, section "# Phase 1".

## What you do (phase 1: may the design be built as frozen?)

The designer's own list of what it did NOT do is your work list: 20 statements are tested, not proved; the 47
kernel decisions of N1a were not run; V3 was tested only on the designer's 32 certificates; K5a as a whole only
at the exponent 58; S1, S2 and F1b have no instance tests; nine statements were proved by the designer over the
stubs (the table, the assembly, `c12_41b_legs`).

1. **The eight NEW statements first (design Part 5: the two thresholds E and E′; TD §7.2, the digits 3 and
   m − 3 by explicit labels; TD §8, the equality of the run digits; the count with the third row's
   parameters, K5a).** Derive each step by step from the text, independently of the design's derivation, then
   compare. For each: is it true as frozen for EVERY i ≥ 58 (and at every degenerate parameter its binders
   allow: the smallest i, the smallest and largest digits, a = c, zero and maximal run lengths, q or t at the
   ends of their ranges, both signs of η), and is it what the text proves? Test each with YOUR OWN programs in
   exact integers or rationals (never floats for a margin) at several exponents, not one: at least i = 58, 59,
   60, 63, 64 and two large ones, and for periodic tables one full period.
2. **The 21 statements restated from round 12.** For each, `diff` the stub's statement against round 12's
   audited statement and check every changed constant against TD (the design's 4.2 chains them:
   recompute the chain yourself in exact rationals). Attend to round 12's K1 lesson: every statement with a
   real-valued or a degenerate parameter at its smallest and its extreme instances; say which statements have
   no numeric content. Instance tests of your own for S1, S2, F1b (none exist), for V3 beyond the designer's
   32 certificates (random and adversarial certificates that should be rejected), and for K5a at exponents
   other than 58.
3. **Sufficiency.** `c12_41b_R15 : Half41b` must follow from the frozen statements exactly as the designer's
   nine proved modules claim: read those nine proofs (they are part of the frozen design and nobody will
   re-prove them), check that they use no statement beyond the frozen ones and no extra hypothesis, and that
   with both halves `c12_41_R15 : Field41` has no placeholder left. The design REPLACES round 14's stub
   `R15F9Half`: say exactly what changes and that round 14's audited theorem `c12_41a_R14` and its sources are
   untouched.
4. **The tables and generated modules.** Reproduce the necessary table of TD §5 and the 16 shapes with their
   certificates with your own program and compare with the generated Lean; the 47 decisions of N1a: say
   whether they are feasible for the kernel (the designer did not run them; you may run ONE sample decision in
   your own folder on eventeo to measure, not all); the measured kernel time of the three generated modules is
   read, not rerun.
5. **Import lists and headers (the lessons of rounds 13 and 14).** For every stub: its import list against the
   leg table; every stub whose lemmas are consumed by a library-importing module imports the round's
   definitions module, so that `2 ^ i`, numerals, divisions and casts elaborate to the consumers' terms (say
   how you checked); no stub header contains the word `sorry`; the final chain's ordered list
   (`design15-work/final-chain15.txt`) against the import lines: every module once, every import earlier.
6. **The shared build folder and the leg plan.** Which compiled `R15*` files in `~/research/f12s-r6/build/`
   are stubs and which are final; what the builders' brief must order so that nothing compiled against a stub
   is left at the end; the leg table for three builders (16 adapted legs with their model modules, 4 new legs
   with 135 minutes): are the four new legs sized honestly, are hand-overs acyclic, are the kill criteria
   usable. `R15Local.lean` is a byte-identical copy of a contributed file whose first line names its
   contributor's model: check the byte identity against the contributed source and round 12's copy; that
   line is the one allowed attribution and stays.

## Rules (binding)

`TOOLS/IVORY-RULES.md`, read in full before any command. Ivory is shared and is for reading and writing files
only; nothing under `/tmp` or `/dev/shm`, drafts included (your default scratch directory is under /tmp: do not
use it); every tool call under ten minutes with an explicit timeout; no sleep, no wait loops, no status polling
(also not inside ssh); a computation over a few seconds runs on eventeo (`ssh claude@eventeo`, only under
`/home/claude`; your folder `~/research/f12s-r15-audit/`; your hold file `~/research/keep-up.f12s-r15-audit`,
created before your first command there and removed when nothing of yours runs; touch no other hold file, no
other agent's folder, no process that is not yours; do not run the off script; as single niced processes).
Another audit (round 14, its second kernel) runs there tonight in `~/research/f12s-r14-audit/`: never look at
its markers or logs. Mathlib-importing Lean files compile one at a time through
`~/research/f12s-r6/compile.sh <Name>` under the lock (its own limit is 900 s: never wrap it in a shorter
timeout); in phase 1 compile only what a check needs, in a copy under your own folder where the tools allow
it, and never overwrite a file in the shared build folder. Never `lake update`, `lake exe cache get`, or a
Mathlib build. Every launcher of yours writes the PIDs of ALL its processes to a file; kill only PIDs you
started and recorded, never `pkill` or `pgrep -f`. Clock times only from `date -u` in the same call, never
typed. No AI model name in any file of yours. Nothing pushed, posted or sent. Python on ivory with `-I -B`,
under the wrapper of the rules file, after a load reading; in-place edits of your own files likewise.

## Hand back

One message, full sentences, under 400 words: the verdict first ("the design may be built as frozen", "may be
built after the changes I list", or "must not be built", with the smallest instance of every false statement);
then the eight new statements one by one (derived? tested how? at which exponents?); the restated ones (what
you recomputed); sufficiency; the notes for the builders' brief; what is not covered; your slips; that nothing
of yours runs and your hold file is removed. Take the time the derivations need: there is no deadline, and a
complete check of the new statements is worth more than a quick pass over all thirty.

---

# Phase 2: the built round (added by the director after the build; read with the message that resumes you)

The three builders report all 20 legs DONE and builder 3 has run the final chain (its evidence is at the head
of `F12S/r15-work/NOTES-3.md`; the other notes are `NOTES-1.md`, `NOTES-2.md`; the sources of record are
`F12S/r15-work/src/`; the chain list actually run is `F12S/r15-work/final-chain15-b3.txt`: the design's 33
modules with three helper modules of builder 2 inserted). The builders' claims are claims: you verify them.
**Your report: a section "# Phase 2" in `F12S/r15-work/AUDIT-R15.md`, with its own "State and next step" at its
top; your evidence: `F12S/audit21-work/p2/`.** The patterns are the sections "# Phase 2" of
`F12S/r14-work/AUDIT-R14.md` (the nearest: same stub scheme, same tools) and `F12S/r13-work/AUDIT-R13.md`:
read the first in full and follow its items; what differs for this round is below.

1. **Rebuild from empty** in your own tree `~/research/f12s-r15-audit/` on eventeo, from the sources on ivory
   (hash list first). On your path only: the audited from-empty trees of the earlier rounds as the round-14
   audit used them, round 13 from `~/research/f12s-r13-audit/` and **round 14 from `~/research/f12s-r14-audit/`**
   (both read only), and your own folder; never the shared build folder `~/research/f12s-r6/`, never a
   builder's or the designer's compiled file. Every module of the chain list compiled by you in dependency
   order (the three generated modules included: the designer measured 20.9 s), each exit code, time and peak
   recorded; Mathlib-importing modules one at a time under the lock through your own copy of the compile
   script pointed at your tree; as ONE detached driver with a PID file and an end marker, after which you hand
   back and are resumed. Never poll (in phase 1 you looked at your own running jobs about twenty times: not
   again; read a log once when it is due).
2. **Generated and copied files:** the three generated modules regenerated with the designer's generator and
   compared byte for byte; `R15Check` and `R15Dump` regenerated; `R15Local` byte-identical with the
   contributed source; the 13 copied files against `design15-work/SHA256SUMS`; the chain list against the
   import lines (your own check, not only the designer's script).
3. **Statements at the level of kernel terms:** each of the 29 frozen statements against its frozen type
   (alpha-equal and strictly equal, or exactly what differs; the power instance of every `2 ^ i`); the 29
   lines of `R15Dump` against `F12S/design15-work/types15.txt`; `c12_41b_R15 : Half41b`; **the top:
   `c12_41_R15 : Field41` with axioms exactly `[propext, Classical.choice, Quot.sound]` (no placeholder left
   anywhere under it)**, and `Field41` term-equal to the field `c12_41` of `Remaining18` in the integrated
   tree. Your verdict is about `c12_41b_R15` and about `c12_41_R15` (the whole field, resting on round 14's
   audited half): say for each exactly what is verified.
4. **Read in FULL** (new mathematics, new logic, or deviations): `R15W0Digits`, `R15W1Three`, `R15W2MThree`
   (builder 1 left the design's route: j = ⌊√n⌋ with n = ⌊(8h − 3)m/108⌋ instead of the least index; the
   statement is the frozen one: check the proof is one), `R15K5aScal`, `R15K5aLem`, `R15K5aSetup` (the weakest
   point by the design; the thinnest margins), `R15K3Mass` (the model's general lemma restated with new
   constants), `R15V3Lem`, `R15V3Hit` (must hold for every certificate `ArcOK41` admits), `R15C6Seven` (three
   failed compiles before explicit steps; a heartbeat limit its model does not have at that place),
   `R15N1aW` (47 kernel decisions), and the nine modules the designer proved over the stubs (the table, the
   assembly, `R15F3Short`, `R15F4Int`, `R15F8Half`, `R15F9Half`). For the other adapted legs: `diff` each
   against its round-12 model and read every line that differs; say for each "constants only" or what logic
   changed. Greps over all 36 sources: no placeholder keyword except the one comment line of `R15F9Field`; no
   `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`, `extern`, `unsafe`; EVERY `set_option` line
   with file, line and value against the builders' lists (reported: `R15C6Seven` l. 81; `R15K4Sep` l. 105;
   `R15K5End` l. 58; `R15V3Hit` l. 21; `R15K5aLem` l. 160; `R15K5aSetup` l. 24, 246; the contributor's two in
   `R15Local`) and against the model's limit at the corresponding theorem; every import against the stub's
   list (added: `Windows` in `R15W2MThree`; the three helpers).
5. **The second kernel** (nanoda, as in rounds 13 and 14) on the closure of `c12_41_R15` (it contains both
   halves), exactly the three standard axioms permitted; detached, with PID file and end marker; hand back
   with the marker and your estimate.
6. **The verdict** in the form of round 14's: VERIFIED / VERIFIED WITH RESERVATIONS (each named) / NOT
   VERIFIED, what is and is not covered, your rule log and slips, and the list with sha256 of the files an
   integration must carry (rounds 14 and 15 together discharge the field `c12_41`). The package sentence
   stays: a Lean check of the assembly from hypotheses, **not a Lean proof of conjecture 12**.

Rules: as in phase 1, word for word (hold file `~/research/keep-up.f12s-r15-audit` while anything of yours
runs; nothing under `/tmp` or `/dev/shm`; every tool call under ten minutes; no sleep, wait loop or polling;
never write into the shared build folder or another agent's tree; kill only recorded PIDs; clock times only
from `date -u`; no model name in any file of yours; in-place edits on ivory under the wrapper after a load
reading; nothing pushed, posted or sent).
