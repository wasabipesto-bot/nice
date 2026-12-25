# Brief for the design of round 15 of the Lean package `conj12s` (`F12S`): the second half of the field `c12_41` (base 3·2^i + 1, i ≥ 58)

Written by the director, 2026-12-24, for the designer of rounds 14 and 15 (`F12S/DESIGN-ROUND14.md`, Part 8 is
your outline). Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on ivory. You work
alone; no subagents. **Your design: `F12S/DESIGN-ROUND15.md`; the frozen files: `F12S/sketch/round15/`; your work
files and tests: `F12S/design15-work/`** (names fixed: they keep the files out of the public copy). The files of
round 14 (design, sketch, sources, notes, audit) are read, not changed.

## What it is

`F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named hypotheses,
**not a Lean proof of conjecture 12**; every file of yours says so where it names the package. Round 15 proves
`c12_41b_R15 : Half41b` (no nice two-run number in base 3·2^i + 1 for i ≥ 58; TD §§5–8), the half that round 14
left; with it `c12_41_R15 : Field41` has no `sorry` left. The nearest built round is round 12 (`c12_39`).

## What round 14 showed (measured today; use it)

- **Round 14 was built as frozen.** The phase-1 audit found no false statement (`F12S/r14-work/AUDIT-R14.md`:
  read its notes N1 to N6 and its "Not covered"). All 19 hand-written legs were reported DONE within ten
  minutes of the builders' start (your estimate: 510 builder-minutes): **a leg that adapts an audited module
  of an earlier round with other constants costs about one minute, not 25.** Estimate round 15 from that:
  separate the adapted legs from the legs with NEW mathematics or new logic (your Part 8: §7.2, §8, the two
  thresholds), give minutes only for the new ones, and name the model module of every adapted leg.
- **The stub scheme worked** (one stub module per leg with its import list; legs compile against stubs; a
  final chain closes the round). Keep it, with these changes:
  1. **Imports (audit note N1).** A stub without the library's import elaborates `2 ^ i` with core Lean's
     power; its consumers use the library's. Every stub whose statements or lemmas are consumed by a
     library-importing module imports the round's definitions module. Check it for every stub and say so.
  2. **The header comment of a stub must not contain the word `sorry`** (round 14's headers do, so the final
     grep had to be special-cased): write "placeholder".
  3. **Supply the final chain as data:** an ordered list of every module of the round (one name per line, in
     dependency order, checked by you against the import lines) that builder 3 runs as one detached script
     through `compile.sh`, and the generator of the check file.
  4. **Three builders, not four** (the director's pace rule): the leg table assigns every leg to builder 1, 2
     or 3, with the generated and kernel-heavy modules and the final chain on builder 3.
- **Your kernel runs became the round's run files** (leg K was a check and a copy): do the same. Run the table
  and certificate modules yourself, in your own runs folder, with a PID file and end lines, and leave the
  sources and the hash list in `F12S/design15-work/` so that the builder copies them to the source of record.
  One compiled checker throughout.
- **Tests before freezing.** As in round 14: every frozen statement tested by your own exact programs at its
  smallest and its extreme instances (the lesson of round 12's false K1); the statements with the smallest
  margins proved in Lean as tests; the constants of TD's (7) and §6 recomputed exactly; the necessary table
  reproduced by your own script. Say for every statement whether it is used verbatim from round 12, restated,
  or new.

## The task

The complete design of round 15 in the form of `F12S/DESIGN-ROUND14.md` Parts 2 to 7 and 9: the frozen top
(exists: check it still holds), every inner statement frozen in a stub module with its leg's import list, the
text against the Lean that exists, where the round leaves the text's route, the consumer check, the tests, the
checker and certificate data with the measured kernel time, the leg table for three builders with hand-overs,
milestones, kill criteria, raised limits, risks, and what the builders' brief must contain. The part that is
NEW against round 12 (two thresholds E and E′; TD §7.2, the digits 3 and m − 3 by explicit labels; TD §8, the
equality of the run digits from the two interior segments) gets the most care: each of its statements is
derived step by step from the text before it is frozen, and its legs are sized honestly. If a part of TD §§5–8
cannot be frozen with confidence in this session, freeze the rest, mark that part as an open hypothesis of the
round with its exact statement, and say what it would take: a smaller round that is certain is worth more than
a full one with a doubtful statement.

## Rules (binding)

Those of your first design session, word for word (`TOOLS/IVORY-RULES.md`; ivory for reading and writing only;
nothing under `/tmp` or `/dev/shm`, drafts included; every tool call under ten minutes with an explicit
timeout; no sleep, wait loops or status polling, also not inside ssh; computation on eventeo under
`/home/claude` only, your hold file `~/research/keep-up.f12s-design15` while anything of yours runs; compiles
of library-importing files one at a time through `~/research/f12s-r6/compile.sh` under its lock (the audit of
round 14 rebuilds in its own tree tonight and shares the lock: never look at its markers or logs, never touch
its folder `~/research/f12s-r14-audit/`); your stubs may be compiled into the shared build folder
`~/research/f12s-r6/build/` (new `R15*` names only; **do not overwrite any `R14*` file or the existing
`R15F9Half`/`R15F9Field` unless the design changes them, and say so**); every launcher writes the PIDs of ALL
its processes to a file; kill only recorded PIDs, never `pkill` or `pgrep -f`; never `lake update`,
`lake exe cache get` or a Mathlib build; clock times only from `date -u` in the same call; no AI model name in
any file; nothing pushed, posted or sent). The slips of your first session are not repeated: no look at
another agent's marker; tests on eventeo only as single niced processes; load read before edits on ivory.
Create the design file in your first ten minutes with a "State and next step" section and keep it current.

## Hand back

One message, full sentences, under 400 words: what is frozen (counts, the top), what is used verbatim from
rounds 12 to 14, what is restated, what is new; what was tested and how, what was proved as a test, the
measured kernel time; the leg table's totals for three builders (adapted legs, new legs with minutes); every
part NOT frozen with its exact statement; what was not done; your slips; what of yours stays on eventeo and
that your hold file is removed.
