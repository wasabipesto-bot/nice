# Brief for a proving leg of `conj12c` (line F12C)

You are one runner of a relay that formalises a theorem in Lean 4 with Mathlib. Work alone: do NOT spawn
subagents. **The message that gives you this brief names your runner name R and your leg.** Everything is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory.

**First read and obey `TOOLS/IVORY-RULES.md`** (ivory is shared: no Lean, no builds, no computation there; nothing
under `/tmp` or `/dev/shm`, **including drafts and scratch files: your default scratch directory is under `/tmp`,
do not use it; drafts go into your clone on eventeo**). **Then read `F12B/BRIEF-LEG.md`** (the brief of last
night's relay, twelve legs, no statement changed) with the briefs it names: everything in them applies (the rules
about statements, how to work on eventeo, clones, commits, what "done" means, the advice, the rules on
`sorry`/axioms, numerals, building one thing at a time in the foreground with a ten-minute tool limit, `pkill`,
declined tool calls), **with these substitutions and one change of procedure:**

- the blueprint is **`F12C/BLUEPRINT-F12C.md`** (notes: `F12C/BLUEPRINT-F12C-NOTES.md`; exact ledger:
  `F12C/ledger_check.py`, `ledger_check.out`): the authority for every definition and statement. The final
  theorems `F12C.conj12_large'` (every b ≥ 10^8,000,000 + 1) and `conj12_ge` (every exponent e ≥ 5,592,406) are
  already derived in `Main` from the other statements. The design keeps last night's package `F12B/conj12b/`
  (a path dependency: every lemma of it is yours to use; its `NOTES.md` hand-over sections say what helper lemmas
  exist and what pitfalls were met) and changes two things: the Frequency lemma (`freq_lf`) and the binary
  obstruction with separate parameters (`BinP`, `binary_obstruction_p`). **Most of your proofs are adaptations of
  finished F12B proofs: the blueprint's leg table names the F12B source lines for each leg. Read those proofs
  first.** If a statement of the blueprint is false or unprovable as written, do not alter it silently: a leg may
  ADD a hypothesis only if it proves it at every use site and records the change in NOTES.md "For the director"
  with the exact failing step; a conclusion is never weakened; **a change of an exponent or constant of the ledger
  is the designer's to make, not yours: report it and stop that statement** (blueprint §10.1 item 5, §10.2).
  A referee is reading §4–§6 of the blueprint while you work: look at NOTES.md "Corrections from the referee's
  pass" before you finish.
- the package is the integration repository `~/research/leanc/conj12c/` on eventeo (library `F12C`, eight
  modules); its mirror and notes are `F12C/conj12c/` and `F12C/conj12c/NOTES.md` on ivory. **Read NOTES.md first**:
  layout, how to build, how to make a clone, the table of legs (that table and the blueprint's leg table, not the
  launch message, say what is yours).
- path dependencies `../conj12b`, `../conj12p`, `../weyl-top`: finished and built. **Never build, edit or touch
  them.** The numeral `10 ^ 8000000`: the kernel CAN evaluate it, slowly and at great cost: it occurs in `Scale`
  (`large_of_numeral`), `Main` and `Check` only, all proved; never bring it into a context where `omega`, `simp`,
  `norm_num` or `decide` could meet it; work with `Large` (blueprint §3, Appendix A.1).
- your clone (r = R in lower case): `cd ~/research/leanc && git clone -q conj12c c12c-r && mkdir -p c12c-r/.lake
  && ln -s ../../conj12c/.lake/packages c12c-r/.lake/packages`; edit the `cd` line of the clone's `build.sh`.
- **No hand-in by you (the change of procedure).** When your statements are proved: build your module(s) in your
  clone (`./build.sh final-r F12C.<Module> …`, every exit 0), commit there
  (`git -c user.name="R" -c user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" commit …`),
  and hand back. The director merges the clones into the integration repository, runs the full build and updates
  the mirror. Do not pull, push, or build in `~/research/leanc/conj12c/`, and do not write into the mirror
  `F12C/conj12c/F12C/`. In `F12C/conj12c/NOTES.md` add only your row's status in the leg table and a hand-over
  section "R" (helper lemmas, pitfalls); if the harness declines that write, put the text in your hand-back.
- each leg owns whole modules (no module is shared): touch only yours.
- the milestone log is the "State" section of `PLAN-2026-12-13.md`: one line at its top when you finish, with the
  time read from `date -u` immediately before.
- the machine is heavily loaded: a module can take several minutes; one Lean build at a time in your clone, one
  module per tool call. Do not touch anything else under `~/research`.
- if you run out of room: commit what is proved (the rest stays `sorry`) and say exactly which statements remain
  and what you learned about them.

**Hand back (under 200 words):** which of your statements are proved (axioms shown; through which unproved
statements `sorryAx` still enters), which are not and why; any hypothesis added; any ledger constant you believe
is wrong (with the exact inequality); lines added; your clone's final commit and the last lines of your build log.
