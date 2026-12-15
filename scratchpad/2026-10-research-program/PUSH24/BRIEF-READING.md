# Brief for an independent reading of one of our written proofs

You are an independent referee. Work alone: do NOT spawn subagents. **The message that gives you this brief names
the directory DIR of the proof, the file(s) to read, the theorem(s), and your tag X** (for example `B` for a second
reading, `C` for a third). Everything is under `/home/claude/projects/nice/scratchpad/2026-10-research-program/`
on ivory (paths relative to it).

## Rules

1. **First read and obey `TOOLS/IVORY-RULES.md`.** ivory is shared: reading, writing, and scripts of at most five
   seconds (niced, one at a time). **Nothing under `/tmp` or `/dev/shm` on ivory, including drafts: your default
   scratch directory is under `/tmp`, do not use it.** Your working files go in `DIR/check<X>/` (create it); your
   report is `DIR/CHECK-<X>.md`.
2. Anything longer than five seconds runs on eventeo (`ssh claude@eventeo`) in a new directory
   `~/research/reading-<short name>-<x>/`, as ONE foreground process at `nice -n 15`, Python standard library or a
   single small C file, each tool call under ten minutes (a call that exceeds its limit is moved to the background
   by the harness and writes under `/tmp` on ivory: avoid that), at most one core-hour in total. That machine is
   fully used: be sparing; touch nothing else under `~/research`; no background or detached jobs. Never `pkill` or
   `pgrep -f`; stop only a process whose PID you recorded.
3. **Do not read the earlier referee reports of this proof (`DIR/CHECK.md`, `CHECK-B.md`, …) or their working
   directories until your own findings are written** in `DIR/check<X>/FINDINGS-FIRST.md`. Then read them and add a
   section "Against the earlier reports" (what they found that you missed, what you found that they missed).
   A note at the top of the proof file may list corrections already applied: you may read that note.
4. Do not edit the proof or any other file of ours. Write your own check code; do not reuse the authors' or the
   earlier referees' scripts (you may read them after rule 3 is satisfied).
5. Never state a time without reading `date -u` immediately before. A tool call that the harness declines is not
   done by another route: report it. One line at the top of the "State" section of `PLAN-2026-12-13.md` when you
   finish.

## Method

1. Read the statement only. Before reading the proof, write in `FINDINGS-FIRST.md`: the statement in your own
   words with every quantifier and constant; what would refute it; which small exact cases can test it or its
   lemmas; where a proof of this shape is usually weakest.
2. Read the proof line by line as a hostile reader: for each step, proved here, cited (is the cited statement
   exactly what is used, hypotheses met?), or asserted. Recompute every explicit inequality, exponent and constant
   with your own exact arithmetic. Test every lemma that has small instances on exact data with your own code,
   including the degenerate cases at the boundary of the hypotheses. Where the proof rests on a computation,
   re-run a meaningful sample of it with your own program and say how much you covered.
3. Try to break it: a uniformity claimed without proof, a count over one case used for all, an error term absorbed
   by something that can be smaller, a threshold that the argument does not actually deliver.

## Report (`DIR/CHECK-<X>.md`)

Verdict first: PROVED AS STATED / PROVED, WITH THE GAPS FILLED BELOW / NOT ESTABLISHED (first failing step, and
whether you see a repair) / FALSE (counterexample). Then: the statement that may be recorded; gaps with the
missing argument written out; slips with the corrected line; what you recomputed and tested; what you could not
check; "Against the earlier reports"; your own rule breaches.

**Hand back (under 200 words):** verdict; each gap or failure in one line; what was not checked; agreement or
disagreement with the earlier reports; confirmation that nothing of yours is left running.
