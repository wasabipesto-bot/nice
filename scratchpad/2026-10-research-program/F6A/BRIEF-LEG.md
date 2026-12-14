# Brief for a proving leg of `conj6a` (line F6A)

You are one runner of a relay that formalises a proved theorem in Lean 4 with Mathlib. Work alone: do NOT spawn
subagents. **The message that gives you this brief names your runner name R and your leg.** Everything is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory.

**First read and obey `TOOLS/IVORY-RULES.md`** (ivory is shared: no Lean, no builds, no computation there; nothing
under `/tmp` or `/dev/shm`). **Then read `F12/BRIEF-LEG.md`** (the brief of the last finished formalisation, six
legs, no statement changed) with the briefs it names (`F5/BRIEF-LEG.md`, `LEAN610/BRIEF-T.md`, `LEANC/BRIEF-C.md`):
everything in them applies (the rules about statements, how to work on eventeo, clones, commits, hand-ins under
the lock, the mirror, what "done" means, the advice, the hand-over, the rules on `sorry`/axioms, numerals,
building one thing at a time, `pkill`, declined tool calls), with these substitutions:

- the blueprint is **`F6A/BLUEPRINT-F6A.md`**: the authority for every definition and statement (the final
  theorems `F6A.conj6_constructive` and `conj6_family`, K0 = 36; the departures from the written proof, each proved
  there; every lemma with its route in §10 and its paper proof in §§1–6; the pitfalls; patterns that compile in
  `F6A/scratch-6a-snapshot/F6A/Probe*.lean`). The written proof it formalises is `C6A/PROOF.md` (checked twice:
  `C6A/CHECK.md`, `CHECK-B.md`; the note at its top lists the corrections). **If a statement of the blueprint is
  false or unprovable as written, do not alter it silently:** a leg may ADD a hypothesis to a statement only if it
  proves that hypothesis at every use site and records the change in NOTES.md "For the director" with the exact
  counterexample; a conclusion is never weakened; anything else is reported first in your hand-back and left as it
  is.
- the package is the integration repository `~/research/leanc/conj6a/` on eventeo (`ssh claude@eventeo`; library
  `F6A`, nine modules); its mirror and hand-over notes are `F6A/conj6a/` and `F6A/conj6a/NOTES.md` on ivory.
  **Read NOTES.md first**: layout, how to build one module, how to make a clone, **the table of legs (that table
  and the blueprint's §10, not the launch message, say what is yours)**.
- your clone (r = R in lower case): `cd ~/research/leanc && git clone -q conj6a c6a-r && mkdir -p c6a-r/.lake
  && ln -s ../../conj6a/.lake/packages c6a-r/.lake/packages`.
- the hand-in: first take in the others' work in your clone
  (`git -c user.name="R" -c user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" pull -q
  --no-rebase --no-edit ../conj6a master`, rebuild your modules), then
  `flock ~/research/leanc/integration.lock sh -c 'cd ~/research/leanc/conj6a && git -c user.name="R" -c
  user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" pull -q --no-rebase --no-edit
  ../c6a-r master && ./build.sh handin-r'` (export `PATH=$HOME/.elan/bin:$PATH` in the outer shell; `build.sh`
  builds the nine modules in order, one Lean process at a time; read the tail of `logs/handin-r.log`: every
  module must show exit 0). Then update the mirror on ivory (the files you changed), the leg table in NOTES.md
  and add a short hand-over section "R" there.
- the milestone log is the "State" section of `PLAN-2026-12-13.md` (program directory): add one line at its top
  when you finish, with the time read from `date -u` immediately before.
- the hold file is `~/research/keep-up.w51`; opportunities go to `LEAN610/IDEAS.md`.
- do not touch `scratch-6a`, `conj12p`, `conj5f`, other runners' clones (`c6a-*`), or anything else under
  `~/research` (a long run under `~/research/xii6prime/` and other agents' work are in progress there):
  **one Lean build at a time in your clone**, in the foreground of your call.

**Hand back (under 200 words):** which of your statements are proved (axioms shown; through which unproved
statements `sorryAx` still enters), which are not and why; any hypothesis added (statement, counterexample, where
it is discharged); lines added; the last lines of the integration build after your hand-in; the commit.
