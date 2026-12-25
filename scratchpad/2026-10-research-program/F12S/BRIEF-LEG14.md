# Brief for the legs of round 14 of the Lean package `conj12s` (`F12S`): the first half of the field `c12_41` (base 3·2^i + 1, 23 ≤ i ≤ 57)

Written by the director on 2026-12-24 from `F12S/DESIGN-ROUND14.md` Part 7 and the phase-1 audit
(`F12S/r14-work/AUDIT-R14.md`, "Phase 1"). You are one of the THREE builders (1 to 3) of round 14. Work alone; do
not spawn subagents. Everything of ours is under `/home/claude/projects/nice/scratchpad/2026-10-research-program/`
on ivory (paths below are relative to it). **The message that gives you this brief names your builder number,
the clock times of the milestones and anything that changed since this was written.**

## What it is

`F12S/conj12s/` derives Dan Stoyell's `Niceness.conj12` from its remaining hypotheses. It is a Lean check of the
assembly, **not a Lean proof of conjecture 12**, and every file and note you write says so where it names the
package. Round 14 proves `c12_41a_R14`: no nice two-run number in base 3·2^i + 1 for 23 ≤ i ≤ 57, the first half
of the field `c12_41` (the half i ≥ 58 is round 15 and not yours). It is round 13's argument (base 9·2^i + 1)
with other constants: every leg but two has a model module in `F12S/r13-work/src/`.

**The specification is `F12S/DESIGN-ROUND14.md`. Read it in full first** (Parts 2 to 6; 3.3 the statements, 3.4
the route, 5 the checker and the runs, 6.1 the leg table, 6.2 the order and the final chain, 6.4 the first
actions and the kill criteria, 6.5 the raised limits, 6.6 the risks), then the section "Phase 1" of
`F12S/r14-work/AUDIT-R14.md` (the auditor's notes for the builders bind where they say "must"), then the text
sections your legs formalise and the model modules of round 13.

## Your legs (three builders: the design's table has four; the statements, modules and import lists are the design's, only the assignment differs)

| builder | legs, in this order | modules | minutes (design) |
|---|---|---|---|
| 1 | A0, A2, A1, A1c, A4, A5, A6a, A6, A7 | `R14A0T`, `R14A2Cost`, `R14A1U`, `R14A1Red`, `R14A4Claim`, `R14A5Freq`, `R14A6Theta`, `R14A6Odd`, `R14A7Even` | 175 |
| 2 | R1, R2, R3, N2, N1, S3 | `R14R1Int`, `R14R2Three`, `R14R3Two`, `R14N2Nec`, `R14N1Rows`, `R14S3Chk` | 170 |
| 3 | K, S0, S2, S4, S5, S6, F | the 51 run modules (check and copy), `R14S0Eq`, `R14S2Ends`, `R14S4Loops`, `R14S5Fin`, the generated `R14Glue_23` … `R14Glue_57` and `R14Fin`, `R14F1Field`, `R14Check`, `R14Dump` | 165 and the compiles |

Where the design says "builder 4" read builder 3 of this table (legs K, S0, S2, S6, F, the final chain); its
"builder 2" legs A6a, A6, A7 are builder 1's here, N1 is builder 2's, S4 is builder 3's; its "builder 3" legs R1
to N2 are builder 2's, S5 is builder 3's; S3 is builder 2's. Hand-overs (through the compiled stubs until the
final chain): S0 (3), due within 30 minutes of the start → S3 (2), S4 (3); S3 (2), S4 (3) → S5 (3); everything → F
(3). Builder 1's first 30 minutes: A0, A2, A1 from the designer's test proofs (design 6.4). Builder 2's first
action: the exact identity of R2 written down before any other leg (design 6.4).

## Rules

1. **Shared machines.** `TOOLS/IVORY-RULES.md`, read in full before any command. Ivory is for reading and
   writing files only; nothing under `/tmp` or `/dev/shm`, drafts included (your default scratch directory is
   under /tmp: do not use it); every tool call under ten minutes with an explicit timeout; no sleep, no wait
   loops, no status polling (also not inside ssh); no lean, lake, cargo or npm on ivory; Python on ivory only
   for seconds, with `-I -B`. Clock times in any file only from `date -u` in the same call. Kill only PIDs you
   started and recorded, never `pkill` or `pgrep -f`. No AI model name in any file. Nothing pushed, posted or
   sent. Other agents' files are read, not edited.
2. **The stub rule (design Part 7, item 3).** Your leg's module exists already: in `F12S/sketch/round14/`, in
   `~/research/f12s-r6/src/` on eventeo, and compiled with `sorry` in `~/research/f12s-r6/build/`. Copy the
   stub to `F12S/r14-work/src/` (the source of record; flat modules), replace each `sorry` by the proof, add
   lemmas above the statement if you need them (names with your leg's prefix in lower case: `a1_…`, `r2_…`,
   `s3_…`; two legs never define the same name). **You do not touch the statement, the namespace line or the
   `open` line, and you never remove an import line; an added import goes into your notes with its reason.** A
   leg may not import less than its stub (the lesson of round 13's audit: a module without the library's
   import elaborated `2 ^ i` with another instance than the frozen statement).
3. **Compiling.** On eventeo, one Mathlib-importing file at a time through `~/research/f12s-r6/compile.sh <Name>`
   (it takes the lock `~/research/pr-lean.lock` and has its own limit of 900 s: never wrap it in a shorter
   `timeout`; give the call at least 400 s; after a timed-out call look with a new call whether your `lean`
   still runs before you compile again; never end your turn on a queued compile). One compile per ssh call.
   Each compile under two minutes: split a proof that takes longer into lemmas. Compiling your module
   overwrites the stub's compiled file of the same name in `build/`: that is intended, and it is the ONLY kind
   of file you overwrite there. After every compile the source on ivory and the file compiled on eventeo have
   the same sha256 (say so in the notes). Never `lake update`, `lake exe cache get`, a Mathlib build. Your hold
   file is `~/research/keep-up.f12s-r14-b<number>`: create it first, remove it at the end; touch no other hold
   file (`keep-up.f12s-r6` is the director's), no other agent's folder, no audit folder, no process that is
   not yours. Do not run the off script.
4. **DONE** for a leg (design Part 7, item 4): your module compiled with exit 0 and no `sorry` in it; the
   frozen statement under its frozen name with its type untouched; the frozen `R14Check.lean` (generated from
   the stubs; nobody writes or edits it) still compiles over it; no `admit`, `axiom`, `native_decide`,
   `opaque`, `implemented_by`, `extern`, `unsafe`; the notes say DONE with the file, its line count, the
   compile time and the sha256. Before the final chain `#print axioms` of a leg may show `sorryAx` from a
   supplier's stub: say which supplier. **A primed, weakened or changed statement is NOT DONE and does not
   close the round.**
5. **The round is closed only by the final chain** (design 6.2; builder 3, when every leg is DONE): every
   module of the round recompiled once in dependency order, then `#print axioms F12S.R14.c12_41a_R14` shows
   `propext`, `Classical.choice`, `Quot.sound` and no `sorryAx`, `R14Check` compiles, and the 27 lines of
   `R14Dump` equal `F12S/design14-work/types14.txt`. Builder 3 writes into its notes, after the chain: the list
   of every source of the round with its sha256 on ivory and on eventeo, and for every compiled file of the
   round in `build/` the time it was written, so that no file compiled before the chain against a stub is
   left; and a grep showing no `sorry` in any file of `F12S/r14-work/src/`.
6. **Frozen files.** `R14Chk.lean` and `R14Defs.lean` are never edited (one changed byte of a definition
   invalidates every kernel run): a defect in a definition is reported, not repaired. `R14Chk` is never
   compiled with `compile.sh`: its one compiled file is the runner's.
7. **Raised limits (design 6.5).** Your notes list EVERY `set_option` line of your files: file, line, option,
   value, reason. A line that is not in the notes is a defect of the notes; the auditor greps. Expected: none.
8. **Kill criteria (design 6.4).** A frozen statement found false or unprovable as frozen: stop that leg,
   write the smallest instance and a test that shows it first in your notes and first in your hand-back; do
   not go on with a primed statement as if it were the leg. A run module that is missing, failed or killed
   (builder 3, leg K): report the module and its log; nobody changes `R14Chk.lean`. If at milestone M2 neither
   A4 nor R2 is DONE, say so at once in your hand-back.
9. **Background processes.** Every launcher of yours writes the PIDs of ALL its processes to a file before the
   work starts and stops only PIDs read from that file; your notes name the file. Nothing of yours is left
   running when you hand back.
10. **Notes.** `F12S/r14-work/NOTES-<builder number>.md`, newest leg first, created in your first ten minutes,
    current after every leg, so that nothing is lost if you are interrupted. You write only your modules and
    your notes, and nothing outside `F12S/r14-work/`.

## From the phase-1 audit (`F12S/r14-work/AUDIT-R14.md`, "Phase 1": "the design may be built as frozen"); binding

- **N1, the power in S0 (builder 3).** The stub `R14S0Eq` imports only `R13S0Eq` and `R14Chk`, both without the
  library, so its `rfl` lemmas would write `3 * 2 ^ i` with core Lean's power while the statements of S3, S4 and
  S5 use the library's. **Add `import R14Defs` to `R14S0Eq`** (an allowed addition; record it in your notes) so
  that the lemmas match their consumers. Builders of S3, S4, S5: if a rewrite with an S0 lemma does not match,
  say so in your notes and close by `show` or `exact`; do not change a statement.
- **N2, the final list (builder 3, after the final chain).** Every `R14*` source in `~/research/f12s-r6/src/` has
  the sha256 of its file in `F12S/r14-work/src/`, and none contains `sorry`; every `R14*` `.olean` is newer than
  its source and than the `.olean` of each of its imports; the list of sources and `.olean` files with their
  sha256 goes into your notes; `#print axioms F12S.R14.c12_41a_R14` is exactly
  `[propext, Classical.choice, Quot.sound]`; `R14Dump` equals `types14.txt`; `R14Check` compiles.
- **N3, which theorem counts.** Round 14 closes on `c12_41a_R14 : Half41a` alone. `c12_41_R15` and the probe keep
  `sorryAx` through `R15F9Half` until round 15: **no note or file of yours calls `Field41` or `c12_41` proved.**
- **N4, the tight margins:** A1 7.8·10⁻⁶ relative, on the squares; A2 .0028; A6 82 against 83 and 30 against 31;
  A7 2306 against 2310. The designer's test proofs of A0, A1, A2 (and `ret_prod14`) are copied, not rewritten.
- **N5:** notes cite the tables' 70 two-cube entries and 18 retained ends, not the text's 71 and 20.
- **N6:** nobody compiles `R14Chk` or `R14Defs` again; one `R14Chk.olean` throughout.
- In the shared build folder there are now 19 stubs compiled with `sorry` and an empty `R14S0Eq`; the run
  modules, the glue and the generated `R14Fin` there are final files of the designer (the glue and `R14Fin` are
  recompiled in the final chain).

## Notes for particular legs

- **Leg K (builder 3): a check and a copy; nothing is run.** The 51 run modules were run by the designer
  (design Part 5 and Part 9 say where the sources, logs and compiled files are). First action: the sha256 of
  `R14Chk.lean` and `R14Defs.lean` in `~/research/f12s-r6/src/` against `F12S/design14-work/SHA256SUMS`; then
  the run log read ONCE (51 modules, every one ended with exit 0, none other); the run sources and the
  generated glue and `R14Fin` copied into `F12S/r14-work/src/` with their sha256 (the source of record holds
  the generated files too). Never copy or use a run module whose end line is missing.
- **S0** (builder 3, due first): one `rfl` lemma per definition of `R14Chk`, in ordinary notation; the
  soundness legs rewrite with them and with round 13's `s0_*` lemmas and never unfold a raw definition by `simp`.
- **S2** (builder 3) is the weakest point of the round: new logic (two window lengths, three tables, the
  disjunction for each end). Test the statement at its smallest instances before the proof.
- **A2, A1** (builder 1): the margins are .0028 and 7.8·10⁻⁶. The designer's test proofs compile
  (`F12S/design14-work/tests/R14T2.lean`, `R14T3.lean`); copy them into the stubs without giving away slack,
  and check them; exact rationals only.
- **R2, R3** (builder 2): the denominator is three where round 13 had nine, and P = m/24.
- **N2 and A4**: the bodies are in `R14Skel.lean` with their scalar conditions as hypotheses; close those
  (`F12S/design14-work/chain14.py` names each).
- **F** (builder 3): `R14F1Field`, `R14Check`, `R14Dump` are recompiled, not written.

## Hand back (under 300 words, full sentences)

Every primed or failed statement first, with its instance; then, leg by leg, what is DONE (file, lines, compile
time); what is left, with the exact goal; what you need from another builder; your `set_option` list (or
"none"); every added import; any slip against the rules; anything of yours still running on eventeo (there
should be nothing) and that your hold file is removed. Builder 3 adds the final chain's result: the axioms
line of `c12_41a_R14` verbatim, the `R14Dump` comparison, the list of 5.
