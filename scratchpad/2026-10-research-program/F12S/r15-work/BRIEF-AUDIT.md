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
