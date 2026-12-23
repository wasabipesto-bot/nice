# Brief for the legs of round 8 of the Lean package `conj12s` (`F12S`): the field `c12_55s`, from its written proof

Written by the director, 2026-12-23 18:35 UTC. You are one of the builders of round 8 (A, E, F at the start;
builders B, C, D join when their legs for rounds 6 and 7 are in), or the auditor at its end. Work alone; do not
spawn subagents. Everything of ours is under `/home/claude/projects/nice/scratchpad/2026-10-research-program/` on
ivory (paths below are relative to it). **The message that gives you this brief names your role, your leg
number(s), your files and the statements you prove.**

## What it is

`F12S/conj12s/` derives Dan Stoyell's `Niceness.conj12` from the 20 hypotheses of the structure `Remaining11`. It
is a Lean check of the assembly, not a Lean proof of conjecture 12, and stays described so while any hypothesis
remains. Rounds 6 and 7 (both at their milestone M2, waiting for the soundness of two checks of the row checker
and for the kernel run of the rows) turn `c12_69` into a numeric ledger and derive `c12_63i`. Round 8 proves the
field **`c12_55s`** from its written text (divisor-ranks §5.3 with heavy-seven §§1–5 and divisor-ranks §1 (1)) and
a numeric ledger of 7 rows. It is a proof from the text, not a derivation from other fields.

**The specification is `F12S/DESIGN-ROUND8.md`: read it in full first** (Part 2 for the statements, the degenerate
values already tested and the hand-over chain of `Ledger55`; Part 3 for the numeric interface; Part 4 for the
legs; Part 5 for the risks). The statements you prove are in the sketch files `F12S/sketch/round8/R8SDefs.lean`
and `R8S.lean` (namespace `F12S.R8.S`; every `sorry` in `R8S.lean` is a statement for a builder). **Only track S
is built now.** Track N (`R8Defs`, `R8Layer`, `R8NB`) is NOT started without the director's word.

## Rules

**The rules 1, 2, 5, 6, 7, 8, 9, 10 of `F12S/BRIEF-LEG6.md` bind you exactly as written there (read its section
"Rules" again if you do not have it in front of you)**, with these changes for round 8:

- **Files.** Flat modules with the prefix `R8S`. Source of record on ivory: `F12S/r8-work/src/` (Lean),
  `F12S/r8-work/gen/` (our generators and their outputs); notes `F12S/r8-work/NOTES-<role>.md`, newest leg first.
  You write only the files your message gives you, and nothing outside `F12S/r8-work/`.
- **Compiling** happens on eventeo in the SAME shared directory as rounds 6 and 7, `~/research/f12s-r6/`: copy
  YOUR files to `~/research/f12s-r6/src/` (one `scp`), compile one at a time with
  `~/research/f12s-r6/compile.sh <Name>` (lock `~/research/pr-lean.lock`; it prints exit code, wall time, peak
  memory). The files of rounds 6 and 7 and of the earlier layers are there as `build/*.olean`; you import them,
  you never edit or recompile them. **Rounds 6 and 7 have priority on the lock**: their builders (B, C, D) are on
  the critical path and a batch of row checks (199 rows of about 30 s) will run through the same lock: keep each
  of your compiles under two minutes, split a file that takes longer; a kernel evaluation longer than that runs
  in pieces of at most 90 seconds. Never `lake update`, never `lake exe cache get`, never `lake build` of Mathlib;
  never touch `~/research/keep-up.*`; never `pkill` or `pgrep -f`. Do not use `~/research/f12s-design8/` or
  `~/research/f12s-design8-probe/` (the designer's copies; they are stale).
- **Shared definitions:** `R8SDefs.lean` only: the sketch `R8SDefs.lean` copied verbatim (no theorem, no
  `sorry`), created and compiled by builder A as its very first action (leg S0). NO leg file defines a declaration
  of a sketch file. A definition a leg adds of its own gets a name that is in no sketch and is listed under
  "exported" in the notes. A leg or a shared file is handed in when `build/<Name>.olean` exists AND its builder's
  notes say DONE; before importing another builder's file, look with a new call (never a waiting loop).
- **Frozen statements, rule 5:** a statement that is false or unprovable as frozen is proved under the same name
  with the suffix `'`, the change and its reason first in the notes and first in the hand-back. The design names
  the statements most likely to need this (T1 `test_sep`: the placement through `harc` and `CrossWin` only; W1:
  it may need `u + v = ⌈b/5⌉` from C12.0; W2: the conditions of XII8 Lemma 3). Rounds 6 and 7 needed eight
  corrections (missing non-negativity or non-zero hypotheses, ledger fields that link two lists, a guard for
  cap-0 survivors): test degenerate values of every hypothesis before you spend an hour on a proof. A ledger
  must stay a list of facts the kernel can decide: a primed statement may add a decidable field, never a
  mathematical hypothesis that restates part of the conclusion.
- **Middle legs start against explicit hypotheses** (rule 3): a leg that needs another leg's statement takes it
  as an explicit hypothesis with the frozen (or primed) type and drops the hypothesis when the producing leg is
  DONE. Say in the notes which hypotheses are still open and who discharges each.
- **The checker (leg S6) must be Mathlib-free** (a row check with Mathlib peaked at 12.6 GB): data and Boolean
  checks in files that import no Mathlib module (as `R6Check69` imports `R6Enc` only); soundness in separate
  files. No `native_decide`; `decide +kernel` for the rows; standard axioms only (`propext`, `Classical.choice`,
  `Quot.sound`), never `Lean.ofReduceBool` or `Lean.trustCompiler`. Round 6's lesson: three checker bugs were
  found only while proving soundness: do not run the 7 rows before the soundness of each piece compiles, or
  state the per-row fact per piece so that a change reruns one piece.
- **Measured costs:** a file that imports Mathlib through a round-6 module costs about 6.5 GB and 4 to 5 seconds
  before its first line; a row check of layer I's kind cost 73.5 s.
- The package `F12S/conj12s/` is not touched before round 8's integration leg (S13), and that leg waits for the
  audits of rounds 6 and 7. Every sentence drafted for a README says "`c12_55s` is replaced by its numeric
  ledger" (after S12) or "built, not audited" (after S13), never "proved" before the audit; the package remains a
  Lean check of the assembly, not a Lean proof of conjecture 12.

## Legs (the design's table, Part 4, with the builders as assigned by the director for the start)

| leg | builder | file(s) | proves | can start |
|---|---|---|---|---|
| S0 | A | `R8SDefs` (copy, first action) | — | at once |
| S2 | A | `R8SVanish` | T1 part 1: the product vanishes on the progression | after S0 |
| S7 | A | `R8STest` | T1 `test_sep` (S3 as a hypothesis until it is DONE) | after S2 |
| S5 | E | `R8SMiddle` | W2 `middle_runs` | after `build/R8SDefs.olean` |
| S1 | E | `R8SCross` | W1 `cross_runs` | after S5 |
| S6 | F | `R8SCheck`, `R8SCheckSound`, `gen/gen55.py`, `R8SRows_k` | the checker, its soundness `rowErr_of_check`, 7 rows, `complete` | after `build/R8SDefs.olean` |
| S3 | (C when free) | `R8SRanks` | rank four, the block and central estimates of (1) | after S0 |
| S4 | (D or B when free) | `R8SFcut` | Lemma F (i), (ii) | after S0 |
| S8 to S12 | (assigned later) | `R8SExtract`, `R8SPass`, `R8SCrossStage`, `R8SPair`, `R8SFinal` | T2, S5 to S9 | as in the design |
| S13 | (assigned later) | integration drafts in `F12S/r8-work/pkg/` only | `Remaining14` | after S12 and the audits of rounds 6, 7 |
| S14 | auditor | rebuild from empty | | after S13 |

The critical path is S0 → S2 → S7 → S9 → S12: builder A starts on it.

**Hand back (under 250 words):** the leg(s); what compiles without `sorry` (files, lines, exit codes, wall time,
axioms); what is left, with the exact goal; every deviation and every proposed change to a frozen statement
(first, if any); whether you can continue with your next leg in the same session; anything of yours still running
on eventeo (there should be nothing).
