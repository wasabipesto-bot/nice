# Brief for the provers of `c12_43L0` (roles L0-A, L0-B, L0-C, L0-D, L0-E)

Read `TOOLS/IVORY-RULES.md` and `F12S/BRIEF-LEG.md` first (the common rules for work on the package
`F12S/conj12s/`: compile only on eventeo under the shared lock; nothing under `/tmp` or `/dev/shm` on ivory,
drafts included; no lean or lake on ivory; never `lake update` or `lake exe cache get`; never touch
`~/research/keep-up.*`; no `sorry`, `axiom`, `native_decide` in anything handed in as proved; no model name in
any file; never state a time without `date -u`; notes kept current). Paths are relative to
`/home/claude/projects/nice/scratchpad/2026-10-research-program/`. Work alone; do not spawn subagents.

## The job

The package `F12S/conj12s/` derives Dan Stoyell's `Niceness.conj12` from named hypotheses, one per recorded
result (`conj12_of_remaining4`, 29 fields; an integrator is adding `Remaining5` with 28; do not edit any
existing file). This job discharges the field `c12_43L0`: Theorem L₀ with Proposition L′ of our own
`PUSH24/XII16/PROOF.md` §6 (for m ≥ 1.02·10¹⁰: a digit of one of the eleven classes with a long end forces the
base into the table `TabL` of shapes). The blueprint is **`F12S/DESIGN-ROUND4.md` Part 2** (read §§2.0–2.4 in
full: it is the specification) with its compiled sketch `F12S/sketch/C43.lean`: `c12_43L0_holds` is assembled
there, with the field's exact type, from 18 open lemmas (table in §2.2). Sources for the mathematics:
`PUSH24/XII16/PROOF.md` (Proposition 6, Proposition 7, Lemma 8, Theorem B′, §6 Steps 0–5), and the Lean engines
that exist in the package: `Lumen/*.lean` (contributed, byte-identical copies), `F12S/C70/Bridge.lean`
(`not_long_of_window`, `lab`, `Window`), `F12S/C57/Engines.lean` (`zero_half`, `center_half`, `placed_half`,
`placed_both`), `F12S/C70/Shapes.lean`, `F12S/C57/Cases48.lean` (`four16_odd`): look at how the finished
discharges use them (`NOTES-C70.md`, `NOTES-C57.md`): numeric side conditions are closed from exact integers
with an `nlinarith` hint of the form (D − D₀)(H − H₀) ≥ 0.

## Files and owners (new files under `F12S/conj12s/F12S/C43/`)

| file | lemmas | owner |
|---|---|---|
| `Engines.lean` | E1 `scaled_q`, E2 `zero_half_q` | L0-A |
| `ExclH.lean` | X2 `excl_H`, X5 `excl_IV_even` | L0-E |
| `ExclI.lean` | X1 `excl_I`, X3 `excl_both`, X4 `excl_IV_odd` | L0-B |
| `StepsS1.lean` | S1 `steps12` (and `piPart` facts) | L0-C |
| `ClassesA.lean` | C1 `c391`, C2 `c418`, C3 `c4116`, C4 `c4216`, C5 `c7` | L0-C |
| `ClassesB.lean` | C6 `c8`, C7 `c9odd`, C8 `c9154`, C9 `c9227`, C10 `c9254` | L0-D |
| `Final.lean`, `ProbeC43.lean`, `F12S/Remaining6.lean`, `build-c43.sh`, `CheckC43.lean` | assembly | L0-A |

**L0-A makes the skeleton first** (leg 0, about fifteen minutes): it splits `F12S/sketch/C43.lean` into these
files (this split is finer than the blueprint's §2.3, so that no two provers share a file; imports: `ExclH` and
`ExclI` import `Engines`; `StepsS1` imports what it needs; `ClassesA` and `ClassesB` import `ExclH`, `ExclI`,
`StepsS1`; `Final` imports the two class files), compiles all with their `sorry`s, and writes the line
"C43 skeleton compiled" with the time into `F12S/conj12s/NOTES-C43.md`. **From that line on each file belongs to
its owner alone.** Until that line appears the other roles work in their own directory on eventeo on a copy of
their lemmas from the sketch (which is compiled in `~/research/f12s-design/`).

Directories on eventeo (make yours like `~/research/f12s-c55a/`, whose `build/` holds the compiled package you
import; copy the `build/` contents rather than adding a second path entry, which does not work):
`~/research/f12s-l0a/`, `…-l0b/`, `…-l0c/`, `…-l0d/`, `…-l0e/`.

## Statements

Every lemma's statement is FROZEN as in the skeleton. Lemmas of other roles are used BY STATEMENT, with their
`sorry`, until they land. Two exceptions, each announced at the top of `F12S/conj12s/NOTES-C43.md` under
"STATEMENT CHANGE" with the time, the old and the new statement and the reason, BEFORE the change is made:

- the owner of an engine or exclusion lemma (E1, E2, X1–X5) may strengthen a size hypothesis within the
  blueprint's margins (every engine threshold is at least 2.1 times below the table bound of its class; §2.0)
  if the proof needs it; the class provers then adapt their calls;
- a lemma that is false or unprovable as stated (a missing hypothesis that XII16 does supply; a shape that
  does not match the table) is reported with the exact obstacle, and the corrected lemma is proved beside the
  original; `Final.lean` then uses the corrected one only if `c12_43L0_holds` keeps the field's exact type.

The field's statement never changes. If the mathematics of XII16 §6 does not give a case of the table as
formalised (the blueprint's route is a re-derivation with the engines' constants and the bar 49m/500 instead
of XII16's r₀ and m/10), that is a finding about the design or about the paper: stop on it and report it with
the numbers.

## Kill criteria

As in blueprint §2.3: keep every proved lemma; report an open one with its exact statement and what was
tried; nothing is assembled with `sorry`. If X4 (the new centre lemma for Lemma 8(c)) resists, say exactly
which class lemmas depend on it.

## Hand-back (under 250 words)

Which of your lemmas are proved (file, lines, exit code, any `sorry` of your own left); which are open, with
the exact statement and the obstacle; every statement change you announced; the printed axioms of your main
lemmas (the standard three; `sorryAx` only if inherited from another role's open lemma, which you name);
anything still running.
