# Brief N5 legs: the Lean port of the outside existence proof to odd admissible prime powers, one leg per agent

Written by the director, 2026-12-26 07:30 UTC. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the
machine ivory. You work alone; no subagents. **Your leg number is in your prompt.** You append one section to
`Z12/N5-PORT-LOG.md` (at most 40 lines) and keep its first line of state current from the first quarter of an
hour on; your own scripts and logs go to `Z12/n5/`. You edit nothing else in P. One leg: 45 to 75 minutes.

## What this is

A design exists and is binding: `Z12/N5-PORT-DESIGN.md` (146 lines; read it whole). It generalises the outside
package IN PLACE: each consuming declaration is restated with the weakest hypothesis its proof needs, callers
that still hold `b ∈ powTwoFamily` reach it through interface lemmas, and after every leg the whole tree
compiles and still proves the theorems for 2^k. Only the last leg (14) switches the family. The fork lives on
the build machine: `~/research/nice1-port/` on eventeo (tree, `build/`, the driver `port.sh`, `STALE.txt`,
`port.log`). Leg 1 (the pilot) is done. Your leg's modules, consumers, replacements and estimated lines are your
rows of `Z12/n5/legs.tsv` and `Z12/n5/port-table.tsv`.

## Stop rules (written before the legs)

Hand back at once, with the tree restored to the last compiling state and the reason in your first sentence, if:

- (i) a consumer needs an argument that is neither one of the lemmas 2.1 to 2.10 of `Z12/N2-ODD-PRIME-POWERS.md` §2
  nor a restatement of a size, and you have no written proof of it: write the exact statement that is missing;
- (ii) seventy-five minutes into your leg the tree does not compile: restore the last commit (below), record what
  failed and why;
- (iii) a change would alter the statement of `every_large_base`, `many_nice`, `eventual_bounds`, `finite_bounds`
  or `conjecture_one` (before leg 14 these stay word for word; in leg 14 only as the design's §1 item 4 and §3.1
  say), or anything in the pinned statement files (the definitions of a nice number, of the counts and of the
  conjecture), or a DEFINITION in a way that is not a pure generalisation.
  **Amended by the director on 2026-12-26 at 07:34 UTC, after leg 2 stopped here:** a definition, structure or
  structure field that has the prime 2 built in (for example `Mid.BoxAC.powers`, `Mid.BaseAG.dy`) MAY be changed
  when the change is a pure generalisation: the 2 becomes a prime p bound in the same place (an existential
  `∃ p, p.Prime ∧ …` or a parameter), every existing builder still supplies it with p = 2, and every reader is
  re-proved for general p in the same leg. List each such change in your section of the log (name, old form,
  new form). If a reader cannot be re-proved for general p with N2's lemmas, rule (i) applies.

## What to do

1. Read `TOOLS/IVORY-RULES.md` (whole), the design, `Z12/N5-PORT-LOG.md` (what earlier legs did: interface lemmas,
   deviations, what later legs must know), your rows of the two tables, and for each replacement its statement
   AND proof in N2 §2.
2. eventeo (`ssh claude@eventeo`; normally off: wake it from ivory with `~/.local/bin/wake-eventeo`, one call):
   create your hold file `~/research/keep-up.n5leg<K>`. If `~/research/nice1-port/tree` is not yet a git
   repository, make it one (`git init`, commit everything as "after leg 1"); it is LOCAL ONLY: no remote is ever
   added and nothing is pushed. Check first that `STALE.txt` is empty and the working tree is clean; if not, stop
   and say so.
3. Port your leg's consumers as the design says. Sources are read and edited on eventeo. You may keep working
   copies of the files you edit under `~/projects/nice/scratchpad/2026-12-nice1-port/work/` on ivory (not synced):
   fetch each fresh from eventeo before editing and compare sha256 after copying it back. Never under P.
   - No `sorry`, no new `axiom`, no `native_decide`, no `unsafe`, no `implemented_by`; no proof replaced by a
     weaker statement; no theorem that others use deleted. A raised `maxHeartbeats` only where the package
     already raises it or with a line in your section saying where and why.
   - New lemmas (N2's replacements) go into the module of the consumer they serve, or a new module only if the
     design or an import cycle requires it (then add it to `order.txt` and say so).
   - For P = 2 the old proof may stay as a case; do not delete what the 2^k theorems need.
4. Compile with the driver only: `bash port.sh <your modules>`, then `bash port.sh --stale` again and again until
   `STALE.txt` is empty and `Audit` and `Corollaries` have compiled after your last edit. EACH driver call is a
   tool call of its own, in the FOREGROUND, with an explicit timeout of 600000 ms (the driver ends within ten
   minutes by itself). Never in the background, never in a loop, no sleep, no polling. A failing module
   downstream is a call site: fix it and go on. NEVER `lake update`, `lake exe cache get`, `lake build`.
5. Close: `git add -A && git commit -m "after leg <K>"` in the tree (local). The cumulative patch (`diff -ruN` of
   the fork's sources against the audit's sources, as leg 1 made `n5-pilot.patch`) goes to
   `~/projects/nice/scratchpad/2026-12-nice1-port/port-after-leg<K>.patch` on ivory; keep the earlier ones. Copy
   `port.log` to `Z12/n5/port.log`. Write your section of `Z12/N5-PORT-LOG.md`: declarations restated (by name,
   the new hypothesis in words), new lemmas (statement quoted, which N2 lemma), interface lemmas added,
   deviations from the design and why, modules compiled / seconds / failures, the commit's short hash, and what
   the next legs must know. Remove your hold file; run `bash -l ~/research/scripts/off_if_idle.sh`.

## Rules (binding)

- `TOOLS/IVORY-RULES.md`: ivory for reading and writing only; nothing under `/tmp` or `/dev/shm`, drafts
  included; every tool call under ten minutes with an explicit timeout; no sleep, no wait loop, no polling, no
  clock readings to pass time.
- **Licence.** The outside package states no licence of its own. Modified copies of its files exist ONLY on
  eventeo under `~/research/nice1-port/` and on ivory under `~/projects/nice/scratchpad/2026-12-nice1-port/` (not
  synced). NEVER under P (it is public): in `Z12/N5-PORT-LOG.md` and `Z12/n5/` only declaration names, single
  statements quoted with their names, descriptions of changes, your own scripts, and the driver's log.
- The audit's trees (`~/research/nice1-audit/`, `~/research/nice1-audit-cmp/`) are READ-ONLY. Nothing is pushed
  to any git remote from eventeo. Clock times only from `date -u` in the same call. No AI model name, login name
  or absolute home path in any file (write `~/research/...`). Never `pkill` or `pgrep -f`. An action the harness
  declines is not done by another route: say so.

## Hand back

One message, full sentences, under 220 words: whether the tree compiles with `STALE.txt` empty (first); what was
restated and which new lemmas were proved; modules compiled, seconds, failures; deviations from the design;
anything the next leg must know; the state of eventeo; your slips.
