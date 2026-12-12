# Brief for a proving leg of `digitsum-low` (PUSH24 line T)

You are one runner of a relay that formalises a proved theorem in Lean 4 with Mathlib. Work alone: do NOT spawn
subagents. **The message that gives you this brief names your runner name R, your milestone, your module(s) and
your statements.** Everything is under `/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory.

**First read `LEANC/BRIEF-C.md`**: everything in it applies (the rules about statements, how to work on eventeo,
clones, commits, hand-ins under the lock, the mirror, what "done" means, the advice, the hand-over), with these
substitutions:

- the blueprint is **`PUSH24/T/BLUEPRINT-T.md`** (with `PUSH24/T/NOTES.md`, the designer's notes, and
  **`PUSH24/T/CHECK.md`**, an independent reader's check of its new paper proofs: sound, with gaps whose
  arguments it supplies; read the parts on your statements). The blueprint is the authority for every
  definition and statement.
- the package is the integration repository `~/research/leanc/digitsum-low/` on eventeo (`ssh claude@eventeo`;
  libraries `WeylLow`, `DigitSumLow` with `DigitSumLow/Dyadic/*`); its mirror and hand-over notes are
  `PUSH24/T/digitsum-low/` and `PUSH24/T/digitsum-low/NOTES.md` on ivory. **Read NOTES.md first**: layout, how to
  build one module, how to make a clone, the table of every statement with its milestone and stage, the
  sub-lemmas left to the legs.
- your clone (r = R in lower case): `cd ~/research/leanc && git clone -q digitsum-low tl-r && mkdir -p tl-r/.lake
  && ln -s ../../digitsum-crude/.lake/packages tl-r/.lake/packages`.
- the hand-in: first take in the others' work in your clone
  (`git -c user.name="R" -c user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" pull -q
  --no-rebase --no-edit ../digitsum-low master`, rebuild your modules), then
  `flock ~/research/leanc/integration.lock sh -c 'cd ~/research/leanc/digitsum-low && git -c user.name="R" -c
  user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" pull -q --no-rebase --no-edit
  ../tl-r master && nice -n 10 lake build'` (export `PATH=$HOME/.elan/bin:$PATH` in the outer shell). Then
  update the mirror on ivory (the files you changed), the statement table in NOTES.md (status of your
  statements) and add a short hand-over section "R" there.
- the milestone log is the "State" section of `PUSH24/PLAN.md`: add one line at its top (newest first) when you
  finish, with the time read from `date -u` immediately before.
- the hold file is `~/research/keep-up.push24`; opportunities go to `LEANC/IDEAS.md`.

**Rules.**
- Prove your statements **without changing any statement or definition of the blueprint**. If one is false or
  unprovable as written, do not alter it: prove what you can, write the exact counterexample or gap in NOTES.md
  "For the director", and hand back. Statements marked † in the table, and statements the table calls "new at
  T0", are not the blueprint's: you may restate them if needed (say so), provided the blueprint's theorems
  that use them stay exactly as they are.
- Auxiliary lemmas are yours to state in your own modules. Do not edit modules that are not yours (other
  runners prove them at the same time in their own clones; use their statements as stated, `sorry`'d or not).
- The finished packages `weyl-top`, `digitsum-crude`, `digitsum-exact`, `conj10`, `conj6` are read-only: import
  their lemmas, and read how they proved the corresponding statements (they are your model). Do not touch
  `ladder`, `ld-*`, `scratch-*` or other runners' clones.
- Never `sorry`, `axiom`, `admit` or `native_decide` in what you hand in for your statements. `#print axioms`
  of each must show only `propext`, `Classical.choice`, `Quot.sound`, plus `sorryAx` only through statements
  that are not yours (say which).
- Numerals: `ring`/`norm_num` do not evaluate numerals above 2^256 (keep thresholds behind definitions and
  named lemmas; `generalize` big constants before `nlinarith`/`positivity`); `set_option maxRecDepth 20000 in`
  where `omega`/`linarith` hit the limit. **Never take a numeric entry of the blueprint's tables into Lean
  without rounding it in the safe direction** (the check found 19 of 36 table entries rounded to nearest).
- Build one thing at a time (`nice -n 10 lake build <Module>` in your clone); several runners share the
  machine (6 cores, 15 GB): no full builds except the hand-in.
- Times from `date -u`. Nothing is pushed to any git remote. If the harness declines a tool call, stop that
  step and say so in your hand-back; do not do it by another route. Never `pkill` or `pgrep -f`; kill only
  processes you started.
- Work until the milestone is complete or about two thirds of your context is used, then hand over as
  `LEANC/BRIEF-C.md` says (hand in what is proved; the notes say exactly where the next runner starts).

**Hand back (under 200 words):** which of your statements are proved (axioms shown; through which unproved
statements `sorryAx` still enters), which are not and why; lines added; the last lines of the integration build
after your hand-in; anything false or inconsistent you found; restated † statements; the commit.
