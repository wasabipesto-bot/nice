# Brief for a proving leg of `conj5` (line F5)

You are one runner of a relay that formalises a proved theorem in Lean 4 with Mathlib. Work alone: do NOT spawn
subagents. **The message that gives you this brief names your runner name R, your milestone, your module(s) and
your statements.** Everything is under `/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory.

**First read `LEAN610/BRIEF-T.md`** (the brief of the finished `conj10`/`conj6` formalisations: what is special
when the final theorems speak about imported statements; this package builds on `knice`) **and `LEANC/BRIEF-C.md`**, which it builds on:
everything in them applies (the rules about statements, how to work on eventeo,
clones, commits, hand-ins under the lock, the mirror, what "done" means, the advice, the hand-over), with these
substitutions:

- the blueprint is **`F5/BLUEPRINT-F5.md`** (with `F5/BLUEPRINT-F5-NOTES.md`, the designer's notes): the authority
  for every definition and statement (the final theorem `Conj5.conj5_holds : Niceness.conj5` with b₀ = 4096; the
  departures from the written proof, each proved there; every lemma module by module; the milestones; the
  pitfalls). The written proof it formalises is `PUSH24/V2/PROOF.md`, with three independent referee reports
  `PUSH24/V2/CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md` (no error found). **If a statement of the blueprint is false
  or unprovable as written, that matters beyond this package (the written proof is published): do not alter
  it; write the exact counterexample or gap in NOTES.md "For the director" and say so first in your hand-back.**
- the package is the integration repository `~/research/leanc/conj5f/` on eventeo (`ssh claude@eventeo`;
  library `Conj5`, fourteen modules; the directory on eventeo is `conj5f` because `conj5` would be confused with other names: the Lake package name is as the blueprint says); its mirror and hand-over notes are `F5/conj5/` and
  `F5/conj5/NOTES.md` on ivory. **Read NOTES.md first**: layout, how to build one module, how to make a
  clone, the table of every statement with its milestone, the pitfalls, the skeleton's deviations of form.
- your clone (r = R in lower case): `cd ~/research/leanc && git clone -q conj5f c5-r && mkdir -p c5-r/.lake
  && ln -s ../../conj5f/.lake/packages c5-r/.lake/packages`.
- the hand-in: first take in the others' work in your clone
  (`git -c user.name="R" -c user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" pull -q
  --no-rebase --no-edit ../conj5f master`, rebuild your modules), then
  `flock ~/research/leanc/integration.lock sh -c 'cd ~/research/leanc/conj5f && git -c user.name="R" -c
  user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" pull -q --no-rebase --no-edit
  ../c5-r master && nice -n 10 lake build'` (export `PATH=$HOME/.elan/bin:$PATH` in the outer shell). Then
  update the mirror on ivory (the files you changed), the statement table in NOTES.md (status of your
  statements) and add a short hand-over section "R" there.
- the milestone log is the "State" section of `PLAN-2026-12-13.md` (program directory): add one line at its top (newest first) when you
  finish, with the time read from `date -u` immediately before.
- the hold file is `~/research/keep-up.w51`; opportunities go to `LEAN610/IDEAS.md`.

**Rules.**
- Prove your statements **without changing any statement or definition of the blueprint**. If one is false or
  unprovable as written, do not alter it: prove what you can, write the exact counterexample or gap in NOTES.md
  "For the director", and hand back. Nothing may define a name in the namespace `Niceness` or restate an imported definition.
- Auxiliary lemmas are yours to state in your own modules. Do not edit modules that are not yours (other
  runners prove them at the same time in their own clones; use their statements as stated, `sorry`'d or not).
- The finished packages `weyl-top`, `digitsum-crude`, `digitsum-exact`, `conj10`, `conj6` are read-only: import
  their lemmas, and read how they proved the corresponding statements (they are your model). Do not touch
  `digitsum-low`, `ladder`, `edge`, `knice`, `tl-*`, `ld-*`, `ed-*`, `kn-*`, `audit-*`, `scratch-*` or other runners' clones.
- Never `sorry`, `axiom`, `admit` or `native_decide` in what you hand in for your statements. `#print axioms`
  of each must show only `propext`, `Classical.choice`, `Quot.sound`, plus `sorryAx` only through statements
  that are not yours (say which).
- Numerals: `ring`/`norm_num` do not evaluate numerals above 2^256 (keep thresholds behind definitions and
  named lemmas; `generalize` big constants before `nlinarith`/`positivity`); `set_option maxRecDepth 20000 in`
  where `omega`/`linarith` hit the limit. Read the blueprint's notes on pitfalls met in the scratch package before
  your first proof.
- Build one thing at a time (`nice -n 10 lake build <Module>` in your clone); several runners share the
  machine (6 cores, 15 GB): no full builds except the hand-in.
- Times from `date -u`. Nothing is pushed to any git remote. If the harness declines a tool call, stop that
  step and say so in your hand-back; do not do it by another route. Never `pkill` or `pgrep -f`, not even to look (use `ps -o pid,etimes,cmd -u $USER` and your own recorded PIDs);
  kill only processes you started.
- Work until the milestone is complete or about two thirds of your context is used, then hand over as
  `LEANC/BRIEF-C.md` says (hand in what is proved; the notes say exactly where the next runner starts).

**Hand back (under 200 words):** which of your statements are proved (axioms shown; through which unproved
statements `sorryAx` still enters), which are not and why; lines added; the last lines of the integration build
after your hand-in; anything false or inconsistent you found; the commit.
