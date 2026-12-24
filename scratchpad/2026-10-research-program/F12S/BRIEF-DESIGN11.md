# Brief for the designers of Lean rounds 11 and 12 (2026-12-24)

Written by the director. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on ivory.
You are the designer of ONE round (your prompt says which). You work alone (no subagents). Read first, in this
order: `TOOLS/IVORY-RULES.md` (it binds), `F12S/DESIGN-ROUND10.md` (the PATTERN of a design, with its Amendment 1:
read why it was needed), `F12S/BRIEF-LEG10.md` (the pattern of a builders' brief), `F12S/r10-work/AUDIT-R10.md`
(phase 1: the defects D1 to D3 a reading audit found in the round-10 design nine minutes into the build; phase 2:
the verdict), `F12S/r10-work/MANIFEST-R10.txt` (what round 10 built: the XII5 window layer, modules `R10*`),
`F12S/conj12s/README.md` (what the package is).

## What the package is, and what must stay true

`F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named hypotheses. It is
NOT a Lean proof of conjecture 12, and no text of yours may say or suggest that it is. Five hypotheses are proved
in Lean as stand-alone theorems and audited (`c12_69`, `c12_63i`, `c12_55s`, `c12_62`, `c12_32`); their integration
runs. A round removes one more hypothesis by proving it from its written text.

## The two rounds

- **Round 11: `c12_34`** (no nice two-run number in base 8P + 1 for primes P ≥ 2·10⁶; texts
  `contrib/lumen/eight-bridge/PROOF.md` and `contrib/lumen/cofactor-eight/PROOF.md` in the public repository's
  working copy `~/projects/niceness-conjectures`, read only; the round-10 design's table §1.2 estimates about 20
  legs on the layer of round 10, from word counts: the texts were NOT read then). Files: `F12S/DESIGN-ROUND11.md`,
  `F12S/BRIEF-LEG11.md`, sketch `F12S/sketch/round11/`, scratch `F12S/design11-work/`, module prefix `R11`.
- **Round 12: `c12_39`** (base 9·2^i + 1, i ≥ 58; text nine-dyadic; about 25 legs, kernel minutes) **or `c12_40`**
  (9·2^i, 21 ≤ i ≤ 57; text nine-bridge; about 12 legs plus about 20 hours of Mathlib-free kernel work for 2.7
  million digit certificates) **or `c12_41`** (3·2^i, i ≥ 23): the designer of round 12 reads the three texts and
  CHOOSES, by the measured rates of §1.1 of the round-10 design and by what rounds 10 and 11 leave in Lean, and
  says why. Files: `F12S/DESIGN-ROUND12.md`, `F12S/BRIEF-LEG12.md`, sketch `F12S/sketch/round12/`, scratch
  `F12S/design12-work/`, module prefix `R12`. Round 12 is built AFTER round 11: you may assume round 10's modules
  and whatever of round 11's frozen statements the other designer has published in `F12S/sketch/round11/` by the
  time you freeze (read it then; if you depend on it, say so and name the statements).

## The deliverable (as the round-10 design, with its lessons)

1. **The text read IN FULL** (every lemma the field's proof rests on, down to what is already in Lean). A table:
   each step of the text, what it needs, what exists in Lean (module and name; check by grep and by `#check` in the
   sketch, not from memory), what is new.
2. **Frozen statements as a compiled sketch**: every statement that crosses from one builder to another, in Lean,
   with `sorry` bodies, compiled on eventeo (the rules below), the final theorem proved in the sketch from the
   frozen statements, and a probe that the final type is the package field (Expr equality, as `R10Probe`).
3. **The consumer check (the lesson of round 10):** for EVERY consumer leg, list the numbers and structural facts
   it needs and name the frozen statement that supplies each one; recompute every chain of constants end to end
   from the frozen statements alone (a script in your scratch folder; say what it assumes); a statement that is
   only existential, only one-sided, or lacks a factor its consumer needs is a defect: find them before the build.
4. **Tests before freezing**: every side condition of the text against the Lean hypotheses, on exact or
   floating-point instances (computations of more than a few seconds on eventeo, one process, at most 1.5 GB,
   `nice -n 19`, in `~/research/design11/` or `~/research/design12/`).
5. **Legs**: a table (leg, owner A to G, statement(s), imports, estimated lines and time from the measured rates
   of rounds 8 to 10), the hand-over chain, the milestones (M1 layer, M2 cases, M3 the field with no hypothesis),
   the kill criterion of the round, the risks, the weakest point named plainly.
6. **The builders' brief** (`BRIEF-LEG11.md` / `BRIEF-LEG12.md`) on the pattern of `BRIEF-LEG10.md`: rules,
   compile procedure, what DONE means (frozen text verbatim, exit 0, standard axioms, no `sorry`, no
   `native_decide`, no new axiom, no primed statement), the notes file per builder.

## Rules

- `TOOLS/IVORY-RULES.md` binds: on ivory only editing and computations of a few seconds; nothing under `/tmp` or
  `/dev/shm` on ivory, drafts included; every tool call under ten minutes with an explicit timeout; no foreground
  sleep, no wait loops (also not inside ssh), no status polling; no cargo, lake, npm or lean on ivory.
- Lean on eventeo (`ssh claude@eventeo`, only under `/home/claude`): sources go to `~/research/f12s-r6/src/`
  (your own new files only, prefix `R11` or `R12`; never change an existing file there), compiled ONE at a time
  with `~/research/f12s-r6/compile.sh <Module>` (it takes the lock `~/research/pr-lean.lock`). The lock is shared
  with the full build of the integration round until about 07:00 UTC (it takes the lock in batches): a compile of
  yours may wait several minutes; call timeouts of at least 400 s; never end your turn on a queued compile. Never
  `lake update`, never `lake exe cache get`, never `lake build` of Mathlib. Never touch `~/research/f12s-int11/`,
  `~/research/f12s-r10-audit/` or a process that is not yours. The machine lost power once tonight (02:15 UTC): a
  file written at a cut may be truncated; compare hashes after a reboot. Kill only PIDs you recorded; never
  `pkill`, never `pgrep -f`. Do not run the off script; the hold file `~/research/keep-up.f12s-r6` exists.
- **Keep your design file current**: the session may be cut at any moment by a usage limit. Create the design
  file in the first half hour with a section "State and next step" at its top, and write every finished part into
  it before you go on.
- No AI model name in any file. Nothing is pushed, posted or sent. Other agents' files are read, not edited. The
  working copy `~/projects/niceness-conjectures` is read only. A clock time in a file comes from `date -u` in the
  same call.
- If the text has a gap or an error (a step that does not follow, a constant that does not close): stop that part,
  write the exact place and a test that shows it, and hand back; no repair of the mathematics without saying so.

## Hand back

One message: the field and why; the count of frozen statements and legs; the compile results of the sketch; the
tests and their tightest margins; the consumer check's result; the weakest point; what you did not read; any slip
against the rules; whether anything of yours still runs.
