# Brief for a proving leg of `conj6r` (line F6R)

You are one runner of a relay that formalises a theorem in Lean 4 with Mathlib. Work alone: do NOT spawn
subagents. **The message that gives you this brief names your runner name R and your leg.** Everything is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory.

**First read and obey `TOOLS/IVORY-RULES.md`** (ivory is shared: no Lean, no builds, no computation there; nothing
under `/tmp` or `/dev/shm`, **including drafts and scratch files: your default scratch directory is under `/tmp`,
do not use it; drafts go into your clone on eventeo**). **Then read `F12C/BRIEF-LEG.md`** (the brief of the last
finished relay) with the briefs it names: everything in them applies (statements, working on eventeo, clones,
commits, what "done" means, `sorry`/axioms, building one thing at a time in the foreground with a ten-minute tool
limit, `pkill`, declined tool calls, **no hand-in by you: commit in your clone and hand back, the director merges**),
with these substitutions:

- the blueprint is **`F6R/BLUEPRINT-F6R.md`** (notes `F6R/BLUEPRINT-F6R-NOTES.md`): the authority for every
  definition and statement. The target `F6R.conj6constructive_from36` (the conjectures repository's pinned
  `conj6constructive` with the family cut at k ≥ 36) is already derived in `Main` from the other statements. Read
  §2 (his machine, read literally), the sections of your leg, §11 (legs: the order of work inside a leg, riskiest
  first), §12 (risks: symbolic-execution time, `omega` on large linear goals, the fall-back for `segOK_loop`) and
  Appendix A (pitfalls met in the scratch package). **`decide +kernel` is allowed and is the intended tool for the
  finite checks; `native_decide` is not.** If a statement is false or unprovable as written, do not alter it
  silently: a leg may ADD a hypothesis only if it proves it at every use site and records the change in NOTES.md
  "For the director" with the exact failing step; a conclusion is never weakened; **`Prog.lean`, the definitions
  of `Width.lean`, `facts` and every statement are fixed: if one of them looks wrong, report it and stop that
  statement.** A leg may add a private mirror lemma in the exact shape `simp` produces (blueprint §12.1 item 1).
  A referee is checking the design while you work (it runs its own interpreter of the machine): read NOTES.md
  "Corrections from the referee's pass" before you finish.
- the package is the integration repository `~/research/leanc/conj6r/` on eventeo (library `F6R`; modules
  `Machine`, `Prog`, `Width`, `Spec`, `Arith`, `Blocks`, `Run`, `Main`: the value statements were moved from
  `Spec` into `Run`, which imports `Blocks`, as the blueprint's §9 prescribes); its mirror and notes are
  `F6R/conj6r/` and `F6R/conj6r/NOTES.md` on ivory. **Read NOTES.md first**: layout, how to build, how to make a
  clone, the table of legs with the exact names of your statements and the module each sits in (that table, not
  the launch message, says what is yours).
- path dependency `../conj6a` (library `F6A`, finished, audited): **never build, edit or touch it** (lake may
  only replay it; if it wants to rebuild, stop and report). Import `F6A.Main`, never `F6A`.
- your clone (r = R in lower case): `cd ~/research/leanc && git clone -q conj6r c6r-r && mkdir -p c6r-r/.lake
  && ln -s ../../conj6r/.lake/packages c6r-r/.lake/packages`; edit the `cd` line of the clone's `build.sh` (do not
  commit that edit).
- **modules shared by several legs** (`Run`: A, C, D1, D2; `Spec`: A; `Blocks`: C): touch only your own
  statements; put each auxiliary lemma immediately above the statement it serves, with a name prefixed by your
  runner name in lower case, so that the director's merges are clean. A statement of another leg that you need
  is used as it stands (with its `sorry`).
- when your statements are proved: build your module(s) and everything downstream of them in your clone
  (`./build.sh final-r F6R.<Module> …`, every exit 0), commit only the files of `F6R/` that you changed, and hand
  back. Do not pull, push or build in `~/research/leanc/conj6r/`; do not write into the mirror `F6R/conj6r/F6R/`.
  In `F6R/conj6r/NOTES.md` add only your row's status and a hand-over section "R"; if the harness declines that
  write, put the text in your hand-back.
- the milestone log is the "State" section of `PLAN-2026-12-13.md`: one line at its top when you finish, with the
  time read from `date -u` immediately before.
- the machine is shared with other builders: one Lean build at a time in your clone, one module per tool call;
  a single `simp` that reads a cell through many operations can take a second or more: if a step exceeds a
  minute, split it (blueprint §12.1). Do not touch anything else under `~/research`.
- if you run out of room: commit what is proved (the rest stays `sorry`) and say exactly which statements remain
  and what you learned about them.

**Hand back (under 200 words):** which of your statements are proved (axioms shown; through which unproved
statements `sorryAx` still enters), which are not and why; any hypothesis added; anything in the fixed files you
believe is wrong (exactly what); lines added; your clone's final commit and the last lines of your build log.
