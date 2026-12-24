# Clerk note for recorder round 112 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 111 is published (`c06bf492`) and synced. Read the plan's "State" entries from 10:29 UTC on (round 12). The
audit report is the authority for every number and wording; where this note and the report differ, the report
wins and you say so in the hand-back. One item.

## Entry for `EXPERIMENTS.md` (newest first; the record's numbering; the ID is a suggestion)

1. **F12S.18 Conjecture-12 Lean package, round 12: the hypothesis `c12_39` (no nice two-run number in base
   9·2^i + 1 for i ≥ 58) is proved in Lean from its written proof, as a stand-alone theorem, and audited
   (independent rebuild from empty, own statement comparison at the level of kernel terms, second kernel):
   VERIFIED WITH RESERVATIONS. Not in the integrated tree. Not a Lean proof of conjecture 12.** Source:
   `F12S/r12-work/AUDIT-R12.md` (phase 1: the reading audit of the design; "Phase 2": the authority for the
   verdict, the rebuild, axioms, statements, the five judged points, the second kernel's line, the four
   reservations, what it rests on, the not-covered list), evidence `F12S/audit17-work/`. Record as F12S.17 (round
   11) was recorded, same form and care:
   - the theorem `F12S.R12.c12_39_R12 : Field39`, no hypothesis, the three standard axioms; `Field39` equal as a
     kernel term to the type of the package's field `c12_39`; 89 modules, 11,532 lines, built by four builders on
     2026-12-24 09:14 to 10:36 UTC; the auditor's rebuild (90 modules from empty, each exit 0, 10:40:53 to 10:54:22
     UTC; none of the builders' compiled files used); the second kernel's line verbatim;
   - **the reservations in full**, the first one plainly: one inner statement of the frozen design, K1 `count2`,
     is FALSE as frozen (at P = 1) and is not proved as frozen; the builder proved its negation
     (`k1_count2_false`) and the corrected `count2'` (one added hypothesis `0 ≤ Bq`), which is what the written
     text's step states and needs; its only user calls it with P ≥ 2^55; the written text is not false; the
     auditor's own slip of phase 1 (it had judged K1 true) as the report states it. Then: the 12 raised-limit
     `set_option` lines (the table; all finite resource limits); the route deviations (one sentence each, as the
     report judges them: none changes what is proved); bodies sampled, rounds 8, 10, 11 taken from their audited
     trees;
   - what it rests on: rounds 8 and 10 (audited, integrated), four modules of round 11 as lemmas (audited as part
     of round 11's stand-alone theorem, NOT integrated), the package's `LayerSin`, Mathlib and the conjectures'
     author's package (trusted, not audited here); the not-covered list.
   **The wording from now on:** six hypotheses proved (`c12_69`, `c12_55s`, `c12_62`, `c12_32`, `c12_34`,
   `c12_39`) and one DERIVED (`c12_63i`, from `c12_67`, `c12_68`, which remain hypotheses; never "proved"), each
   audited as a stand-alone theorem. The integrated and audited tree (INT11, F12S.16) is the tree BEFORE rounds 11
   and 12: 15 hypotheses, `c12_34` and `c12_39` among them. Integrating both rounds would leave 13; that
   integration is NOT done and nothing public says it is, or that it is under way (current state only).

## Status files (current state only; short table lines)

- README, section of conjecture 12 ("In Lean", "Where it stands", "Open") and wherever the package is described:
  the wording above; one sentence for the audited tree (15 hypotheses), one for rounds 11 and 12 (stand-alone,
  audited, not integrated). Row 12 of the table unchanged in status. Every mention keeps "not a Lean proof of
  conjecture 12".
- `PUBLIC/OPEN.md`, `RESULTS.md`: the package's line where they have one (five → six proved; which hypotheses
  remain).
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line.

## `PUBLIC/publish.py`

- `F12S/r12-work/AUDIT-R12.md` joins the lifted audit reports by name (as `F12S/r11-work/AUDIT-R11.md` did in
  round 110); the folder `F12S/r12-work/` stays excluded otherwise (sources and notes come with the integration);
  `F12S/DESIGN-ROUND12.md`, `F12S/BRIEF-LEG12.md`, `F12S/audit17-work/`, `F12S/sketch/` stay out. The report names
  builders' notes and paths on eventeo: no absolute home path, no login name, no AI model name in the staged
  copy (lint).
- The package pin STAYS at the snapshot `RECORDER-SCRATCH/conj12s-int11/`. `F12S/conj12s/` itself is being
  changed from now on by the next integration leg: do not read the package's state from it; check that the staged
  package is the snapshot (1,135 files, `git status --short F12S/conj12s` empty in the working copy).

## Hand back

The log, the staged lint, the dry-run result, the README counts (12 and 12), the package check, what is staged
under `F12S/r12-work/` (exactly one file), and whether the item was recorded. Do not push.
