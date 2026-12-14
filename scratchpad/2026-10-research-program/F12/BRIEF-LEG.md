# Brief for a proving leg of `conj12p` (line F12)

You are one runner of a relay that formalises a proved theorem in Lean 4 with Mathlib. Work alone: do NOT spawn
subagents. **The message that gives you this brief names your runner name R and your leg.** Everything is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory.

**First read and obey `TOOLS/IVORY-RULES.md`** (ivory is shared: no Lean, no builds, no computation there; nothing
under `/tmp` or `/dev/shm`). **Then read `F5/BRIEF-LEG.md`** (the brief of the last finished formalisation) with
`LEAN610/BRIEF-T.md` and `LEANC/BRIEF-C.md`, which it builds on: everything in them applies (the rules about
statements, how to work on eventeo, clones, commits, hand-ins under the lock, the mirror, what "done" means, the
advice, the hand-over, the rules on `sorry`/axioms, numerals, building one thing at a time, `pkill`, declined tool
calls), with these substitutions:

- the blueprint is **`F12/BLUEPRINT-F12.md`** (with `F12/BLUEPRINT-F12-NOTES.md`): the authority for every
  definition and statement (the final theorem `F12.conj12_prime`, B = 2²⁴; the departures from the written proofs,
  each proved there; every lemma, module by module, with its route in §8 and its paper proof in §4–§5; the
  pitfalls in Appendix A; patterns that compile in `F12/scratch-12-snapshot/F12/Probe*.lean`). The written proofs
  it formalises are `PUSH24/XII7/PROOF.md` (Theorem P, analytic part) and `PUSH24/XII5/PROOF.md`, with the
  reduction in `DAN12/C12/`. **If a statement of the blueprint is false or unprovable as written, do not alter it
  silently:** the blueprint's rule (§10.1 (1)) is that a leg may ADD a hypothesis to a statement if it proves that
  hypothesis at every use site (every use has b ≥ 2²⁴, m prime, 2 ≤ x ≤ m − 2) and records the change in NOTES.md
  "For the director" with the exact counterexample; a conclusion is never weakened; anything else is reported
  first in your hand-back and left as it is.
- the package is the integration repository `~/research/leanc/conj12p/` on eventeo (`ssh claude@eventeo`; library
  `F12`, ten modules); its mirror and hand-over notes are `F12/conj12p/` and `F12/conj12p/NOTES.md` on ivory.
  **Read NOTES.md first**: layout, how to build one module, how to make a clone, **the table of legs with their
  statements (that table, not the launch message, says what is yours)**.
- your clone (r = R in lower case): `cd ~/research/leanc && git clone -q conj12p c12-r && mkdir -p c12-r/.lake
  && ln -s ../../conj12p/.lake/packages c12-r/.lake/packages`.
- the hand-in: first take in the others' work in your clone
  (`git -c user.name="R" -c user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" pull -q
  --no-rebase --no-edit ../conj12p master`, rebuild your modules), then
  `flock ~/research/leanc/integration.lock sh -c 'cd ~/research/leanc/conj12p && git -c user.name="R" -c
  user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" pull -q --no-rebase --no-edit
  ../c12-r master && ./build.sh handin-r'` (export `PATH=$HOME/.elan/bin:$PATH` in the outer shell; `build.sh`
  builds the modules in order, one Lean process at a time; read the tail of `logs/handin-r.log`: every module
  must show exit 0). Then update the mirror on ivory (the files you changed), the leg table in NOTES.md (status
  of your statements) and add a short hand-over section "R" there.
- the milestone log is the "State" section of `PLAN-2026-12-13.md` (program directory): add one line at its top
  (newest first) when you finish, with the time read from `date -u` immediately before.
- the hold file is `~/research/keep-up.w51`; opportunities go to `LEAN610/IDEAS.md`.
- do not touch `scratch-12`, `conj5f`, other runners' clones (`c12-*`), or anything else under `~/research`;
  another agent runs numerical work on the machine (three processes): **one Lean build at a time in your clone**.

**Hand back (under 200 words):** which of your statements are proved (axioms shown; through which unproved
statements `sorryAx` still enters), which are not and why; any hypothesis added (statement, counterexample, where
it is discharged); lines added; the last lines of the integration build after your hand-in; the commit.
