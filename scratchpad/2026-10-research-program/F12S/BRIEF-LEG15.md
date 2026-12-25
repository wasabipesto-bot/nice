# Brief for the legs of round 15 of the Lean package `conj12s` (`F12S`): the second half of the field `c12_41` (base 3·2^i + 1, i ≥ 58)

Written by the director on 2026-12-25 from `F12S/DESIGN-ROUND15.md` Part 7 and the phase-1 audit
(`F12S/r15-work/AUDIT-R15.md`, "Phase 1": "the design may be built as frozen"). You are one of the THREE
builders (1 to 3) of round 15. Work alone; do not spawn subagents. Everything of ours is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory (paths below are relative to it). **The
message that gives you this brief names your builder number, the clock times of the milestones and anything that
changed since this was written.**

## What it is

`F12S/conj12s/` derives Dan Stoyell's `Niceness.conj12` from its remaining hypotheses. It is a Lean check of the
assembly, **not a Lean proof of conjecture 12**, and every file and note you write says so where it names the
package. Round 15 proves `c12_41b_R15 : Half41b`: no nice two-run number in base 3·2^i + 1 for i ≥ 58 (written
text TD §§5–8, `~/projects/niceness-conjectures/contrib/lumen/three-dyadic/PROOF.md`, read only). Round 14
proved the other half (built, under audit); with both, `c12_41_R15 : Field41` has no placeholder left. The
nearest built round is round 12 (`c12_39`, base 9·2^i + 1): 16 of the 20 legs adapt an audited module of round
12 (`F12S/r12-work/src/`), 4 are new.

**The specification is `F12S/DESIGN-ROUND15.md`. Read it in full first** (Parts 2 to 8; 3.3 the statements, 3.4
the route, 4.1 the consumer check with its note on `omega`, 4.4 the test proofs that may be copied, Part 5 the
new parts step by step, 6.1 the leg table, 6.2 the order, 6.4 the kill criteria, 6.5 the raised limits, 6.6 the
risks, Part 8 the final chain), then the section "Phase 1" of `F12S/r15-work/AUDIT-R15.md` (its derivations of
the new statements, its thinnest margins, its notes N1 to N6), then the text sections and the model modules of
your legs.

## Your legs (the design's table 6.1; it wins where this table differs)

| builder | adapted legs first, in this order | then the new leg(s) |
|---|---|---|
| 1 | R2 `R15R2Half`, C4 `R15C4Even`, C4b `R15C4bGrid`, C5 `R15C5Odd`, N1a `R15N1aW`, C6 `R15C6Seven`, C7 `R15C7Pairs` | **W2** `R15W2MThree` (new mathematics, design 5.2; 60 minutes by the design, kill at 120) |
| 2 | first action: K5a's scalar module for the third row (design 6.4); K3 `R15K3Mass`, K4 `R15K4Sep`, K5 `R15K5End`, V3 `R15V3Hit` (the largest adaptation) | **K5a** `R15K5aSetup` (new logic, design 5.4; 40 minutes by the design, which the audit calls optimistic: kill at 90) |
| 3 | the copies first (below); S1 `R15S1Seg`, S2 `R15S2Seg`, F1b `R15F1Tested`, V1 `R15V1Shape`, V2 `R15V2Arc` | **W0** `R15W0Digits` (10, kill at 20), **W1** `R15W1Three` (25, kill at 50); then the final chain |

**Copied, not proved (builder 3, first):** from `F12S/design15-work/runs/`: `R15N1bCore`, `R15N1bTab`,
`R15V2T58`; from `F12S/sketch/round15/`: `R15Defs`, `R15Local`, `R15F3Short`, `R15F4Int`, `R15F8Half`, the new
`R15F9Half`, `R15F9Field` (round 14's, unchanged), `R15Check`, `R15Dump`, `R15Axioms`: hash check against
`F12S/design15-work/SHA256SUMS`, then into the source of record `F12S/r15-work/src/`. `R15Local.lean` is copied
byte for byte: its first line is the contributor's own attribution and stays.

## Rules

1. **Shared machines.** `TOOLS/IVORY-RULES.md`, read in full before any command. Ivory is for reading and
   writing files only; nothing under `/tmp` or `/dev/shm`, drafts included (your default scratch directory is
   under /tmp: do not use it); every tool call under ten minutes with an explicit timeout (also the compile
   calls: at most 590 s for the tool call); no sleep (not even `sleep 0`), no wait loops, no status polling
   (also not inside ssh); no lean, lake, cargo or npm on ivory; Python on ivory only for seconds, with `-I -B`,
   under the wrapper of the rules file after a load reading, in-place edits included. Clock times in any file
   only from `date -u` in the same call. Kill only PIDs you started and recorded, never `pkill` or `pgrep -f`.
   No AI model name in any file of yours. Nothing pushed, posted or sent. Other agents' files are read, not
   edited.
2. **The stub rule.** Your leg's module exists already: in `F12S/sketch/round15/`, in `~/research/f12s-r6/src/`
   on eventeo, and compiled with its placeholder in `~/research/f12s-r6/build/`. Copy the stub to
   `F12S/r15-work/src/` (the source of record; flat modules), replace the placeholder by the proof, add lemmas
   above the statement if you need them (names with your leg's prefix in lower case; two legs never define the
   same name). **You do not touch the statement, a definition, the namespace line or the `open` line, and you
   never remove an import line; an added import (of a proved module only) goes into your notes with its
   reason.** When your leg is DONE its header no longer says "placeholder" and the file does not contain the
   placeholder's keyword anywhere, comments included.
3. **Compiling.** On eventeo, one Mathlib-importing file at a time through `~/research/f12s-r6/compile.sh <Name>`
   (it takes the lock `~/research/pr-lean.lock` and has its own limit of 900 s: never wrap it in a shorter
   `timeout`; after a timed-out call look with a new call whether your `lean` still runs before you compile
   again; never end your turn on a queued compile). One compile per ssh call. Each compile under two minutes:
   split a proof that takes longer into lemmas. Compiling your module overwrites the stub's compiled file of
   the same name in `build/`: that is intended, and it is the ONLY kind of file you overwrite there. **No
   builder compiles `R15F9Half`, `R15F9Field`, `R15Check`, `R15Dump` or `R15Axioms` before the final chain**,
   and nobody touches an `R14*` file. After every compile the source on ivory and the file compiled on eventeo
   have the same sha256 (say so in the notes). Never `lake update`, `lake exe cache get`, a Mathlib build. Your
   hold file is `~/research/keep-up.f12s-r15-b<number>`: create it first, remove it at the end; touch no other
   hold file (`keep-up.f12s-r6` is the director's), no other agent's folder, no audit folder
   (`~/research/f12s-r14-audit/`, `~/research/f12s-r15-audit/`: never look at their markers or logs), no
   process that is not yours. Do not run the off script.
4. **DONE** for a leg: your module compiled with exit 0 and without the placeholder; the frozen statement under
   its frozen name with its type untouched; no `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`,
   `extern`, `unsafe`; the notes say DONE with the file, its line count by `wc -l`, the compile time and the
   sha256 (figures read from the files, never from memory). **A primed, weakened or changed statement is NOT
   DONE and does not close the round.**
5. **Raised limits (design 6.5).** An adapted leg may keep the `set_option maxHeartbeats … in` of its model at
   the same theorem. Your notes list EVERY `set_option` line of your files: file, line, option, value, reason
   (or "the model's"). Any other `set_option` is said in the notes before it is used.
6. **Kill criteria (design 6.4).** An adapted leg not DONE 20 minutes after its start (V3 and V2: 45 minutes):
   stop, write the exact obstacle (the line of the model that does not carry over, or the instance at which
   the statement fails) and go on with your next leg; say it first in your hand-back. New legs: K5a 90
   minutes, W0 20, W1 50, W2 120. A frozen statement found false stops its leg: the smallest instance and a
   test that shows it, first in your notes and first in your hand-back; nobody changes a statement.
7. **Background processes.** Every launcher of yours writes the PIDs of ALL its processes to a file before the
   work starts and stops only PIDs read from that file; your notes name the file. Nothing of yours is left
   running when you hand back, except builder 3's final chain (below).
8. **Notes.** `F12S/r15-work/NOTES-<builder number>.md`, newest leg first, created in your first ten minutes,
   current after every leg. You write only your modules and your notes, and nothing outside `F12S/r15-work/`.

## From the design and the phase-1 audit, for particular legs (binding)

- **`omega` (design 4.1).** An `omega` that fails with "Application type mismatch … `.choose`" has a hypothesis
  with an existential under an implication in its context: prove the arithmetic facts before that hypothesis
  is introduced, or clear it.
- **K3 (builder 2; audit note N3).** The model's general lemma `k3_mass_gen` has the constants 200/201 and
  161604 written in: the leg generalises them (3000/3001, 36024004), not only the scalar.
- **K5a (builder 2), the weakest point of the round.** The third row carries `w = 3` through the model's
  `k5a_sq`, `k5a_round`, `k5a_match`; the thinnest margins are .0005 (δ(0)), 10⁻⁵ (the drift) and .0006
  (audit note N4); four scalars are proved in `F12S/design15-work/tests/R15T1.lean` and may be copied; exact
  rationals only, no slack given away. The scalar module first.
- **V3 (builder 2):** every derived constant of the 1,042 model lines changes; the proof must hold for every
  certificate `ArcOK41` admits, not only the designer's 32.
- **N1a (builder 1; audit note N5):** the entries are round 12's at 3j; the model's `n1a_up`/`n1a_lo` need only
  72 → 24 and the 2/m₁ term; 47 kernel decisions (`decide +kernel` on naturals; round 12 ran 143 such in
  12.5 s). The margin is 2.9·10⁻⁹.
- **W1 (builder 3)** needs m ≥ 82 and E ≥ 11 exactly (audit note N4). **W0, W1, W2:** design 5.2, step by step.

## The final chain (builder 3, when every leg of all three builders is DONE)

Design Part 8, with the audit's note N2. When your own legs are DONE and others' are not, do not wait and do
not poll: look once at `NOTES-1.md` and `NOTES-2.md`, and if legs are missing hand back saying which; the
director resumes you. Then: (1) for every module of `F12S/design15-work/final-chain15.txt` the source in
`F12S/r15-work/src/` has the same sha256 as the copy in `~/research/f12s-r6/src/`, and none contains the
placeholder's keyword except line 7 of `R15F9Field.lean` (a comment of round 14's unchanged file);
`chk_chain15.py` run again on the sources of record (a leg may have added an import); (2) the chain with
`F12S/design15-work/skchain15.sh` as ONE detached script (every PID in its `.pids` file; lines
`DONE <Module> EXIT <n>` and `CHAIN_DONE` or `CHAIN_STOPPED <Module>` in its log); you hand back at once with
the log's path, and the director resumes you when it has ended; (3) the six checks of Part 8 and, in addition:
every `R15*` compiled file newer than its source and than the compiled file of each of its imports; the list of
all sources and compiled files with sha256 into your notes; the chain log and the dump copied into
`F12S/r15-work/`. The axioms of `c12_41b_R15` AND of `c12_41_R15` must be exactly
`[propext, Classical.choice, Quot.sound]`. `R14Probe` stays older than its imports and is no part of the round.

## Hand back (under 300 words, full sentences)

Every stopped, primed or failed statement first, with its instance or its exact obstacle; then, leg by leg,
what is DONE (file, lines by `wc -l`, compile time); what is left, with the exact goal; your `set_option` list
(or "none"); every added import; any slip against the rules; anything of yours still running on eventeo and
your hold file. Builder 3 adds, after the chain: the two axioms lines verbatim, the dump comparison, where the
evidence list is.
