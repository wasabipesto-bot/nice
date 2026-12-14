# Brief for a proving leg of `conj12b` (line F12B)

You are one runner of a relay that formalises a written theorem in Lean 4 with Mathlib. Work alone: do NOT spawn
subagents. **The message that gives you this brief names your runner name R and your leg.** Everything is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory.

**First read and obey `TOOLS/IVORY-RULES.md`** (ivory is shared: no Lean, no builds, no computation there; nothing
under `/tmp` or `/dev/shm`, **including drafts and scratch files: your default scratch directory is under `/tmp`,
do not use it; drafts go into your clone on eventeo**). **Then read `F6A/BRIEF-LEG.md`** (the brief of the last
finished formalisation, seven legs, no statement changed) with the briefs it names (`F12/BRIEF-LEG.md`,
`F5/BRIEF-LEG.md`, `LEAN610/BRIEF-T.md`, `LEANC/BRIEF-C.md`): everything in them applies (the rules about
statements, how to work on eventeo, clones, commits, hand-ins under the lock, the mirror, what "done" means, the
advice, the hand-over, the rules on `sorry`/axioms, numerals, building one thing at a time, `pkill`, declined tool
calls), with these substitutions:

- the blueprint is **`F12B/BLUEPRINT-F12B.md`**: the authority for every definition and statement (the final
  theorem `F12B.conj12_large`, already derived in `Main` from the other statements; the departures from the
  written proof, §7, each proved on paper in §4–§6; every lemma with its marks and route in §9 and its paper proof
  in §4–§6; the pitfalls in Appendix A; every statement in Appendix C). The written proof it formalises is the
  contributed text `c12-effective` (read-only copy: `~/.cache/nc-steward/pr9/contrib/lumen/c12-effective/` on
  ivory, the revised text; the three referee reports `contrib-checks/pr4/CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md`
  are part of the proof). The blueprint, not the written text, fixes constants and exponents. **If a statement of
  the blueprint is false or unprovable as written, do not alter it silently:** a leg may ADD a hypothesis to a
  statement only if it proves that hypothesis at every use site and records the change in NOTES.md "For the
  director" with the exact counterexample or the exact step that fails; a conclusion is never weakened; anything
  else is reported first in your hand-back and left as it is. A referee is reading §5.5–§6 of the blueprint while
  the first legs run: if NOTES.md "For the director" gains a correction that touches your statements, follow it.
- the package is the integration repository `~/research/leanc/conj12b/` on eventeo (`ssh claude@eventeo`; library
  `F12B`, nineteen modules); its mirror and hand-over notes are `F12B/conj12b/` and `F12B/conj12b/NOTES.md` on
  ivory. **Read NOTES.md first**: layout, how to build one module, how to make a clone, **the table of legs (that
  table and the blueprint's §9, not the launch message, say what is yours)**.
- the package has two path dependencies, `../weyl-top` (library `WeylTop`) and `../conj12p` (library `F12`), both
  finished and built. **Never build, edit or touch them** (never `lake build WeylTop…` or `F12…`; if Lean says one
  of them must be rebuilt, stop and report). Their lemmas are yours to use (the blueprint's §8.3 says which).
- **the numeral `10 ^ (10 ^ 9)` must never be evaluated** (the kernel and `omega`, `norm_num`, `decide`, `simp`
  with arithmetic all try to): it occurs in `Scale` and `Main` only, behind `Big`; every other module works with
  the hypotheses that `Big` provides (blueprint §3, Appendix A.1).
- your clone (r = R in lower case): `cd ~/research/leanc && git clone -q conj12b c12b-r && mkdir -p c12b-r/.lake
  && ln -s ../../conj12b/.lake/packages c12b-r/.lake/packages` (the clone sits beside `conj12b`, so the two path
  dependencies resolve).
- the hand-in: first take in the others' work in your clone
  (`git -c user.name="R" -c user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" pull -q
  --no-rebase --no-edit ../conj12b master`, rebuild your modules), then
  `flock ~/research/leanc/integration.lock sh -c 'cd ~/research/leanc/conj12b && git -c user.name="R" -c
  user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" pull -q --no-rebase --no-edit
  ../c12b-r master && ./build.sh handin-r'` (export `PATH=$HOME/.elan/bin:$PATH` in the outer shell; `build.sh`
  builds the nineteen modules in order, one Lean process at a time, about nine minutes; read the tail of
  `logs/handin-r.log`: every module must show exit 0). Then update the mirror on ivory (the files you changed),
  the leg table in NOTES.md and add a short hand-over section "R" there.
- modules shared by two legs (`Binary`: BINARY-A and BINARY-B; `TwoRun`: DIGITS and XVALS; `Blocks`: XVALS and
  LINFORM): touch only your own lemmas and put each auxiliary lemma immediately above the lemma it serves, so that
  the two hand-ins merge. A lemma of another leg that you need is used as it stands (with its `sorry`).
- the milestone log is the "State" section of `PLAN-2026-12-13.md` (program directory): add one line at its top
  when you finish, with the time read from `date -u` immediately before.
- the hold file is `~/research/keep-up.w51`; opportunities go to `LEAN610/IDEAS.md`.
- do not touch `scratch-12b`, `conj12p`, `weyl-top`, `conj6a`, `conj5f`, other runners' clones (`c12b-*`), or
  anything else under `~/research` (a long run under `~/research/xii6prime/` uses most of the machine, and up to
  five other legs are building): **one Lean build at a time in your clone**, in the foreground of your call, with
  a tool time limit of ten minutes (a call that exceeds its limit is moved to the background by the harness and
  writes under `/tmp` on ivory: avoid that; keep each call short, e.g. build one module per call).
- if you run out of room before every statement of your leg is proved: hand in what is proved (the rest stays
  `sorry`), and say exactly which statements remain and what you learned about them (NOTES.md hand-over section).

**Hand back (under 200 words):** which of your statements are proved (axioms shown; through which unproved
statements `sorryAx` still enters), which are not and why; any hypothesis added (statement, counterexample, where
it is discharged); lines added; the last lines of the integration build after your hand-in; the commit.
