# Clerk note for recorder round 95 (2026-12-23, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first (the entries after round 94, from 16:37 UTC on). Source reports are the authority
for every number and wording. Each report below was refereed once today and repaired by its author afterwards (its
first line says so). Nothing below is in Lean unless an item says so. No status of the twelve conjectures changes
unless an item says so.

**Record only the items whose line in the list "Ready" at the end of this file says READY.**

## Entries for `EXPERIMENTS.md` (newest first), with suggested labels

1. **(the next label of the series in which MB.1, the moment barrier, was recorded) The moment barrier: exact values
   at degrees 4 and 5, and a better constant at the full degree (ours; written; refereed once with independent exact
   recomputation, repairs applied).** Sources: `W2/P12-MOMENT.md`, `W2/REFEREE-P12.md`, files `W2/p12/`,
   `W2/p12-ref/`. Record, in the report's and the referee's wording: the quantity M(b, D) and the direction (a
   larger M is a stronger barrier: these statistics rule out less); Theorem A (M(b, 4) exactly, per residue of b
   mod 3, with the small cases; M(b, 4) ≥ 3/8 for every b ≥ 4 and → 1/2: this ANSWERS the question of item P12
   whether M(b, 4) stays above a constant); Theorem C (the upper bound for every D ≥ 5; equality at D = 5 for
   b = 10, 12, 14 and every b ≥ 16: proof from b = 30, exact LP below, the three bases 27 to 29 by the referee's and
   the author's exact LPs; smaller at the small bases listed); Theorem B (−ln M(b, D) ≤ 0.74722·b + 2 ln b + 2.89
   for b ≥ 8 and D ≤ D*: the constant 0.85 of MB.1 becomes 0.747; the record already had about 0.744 as a
   MEASURED value, so the theorem proves a number known numerically: say so); the referee's independent exact
   simplex (M(b, 4) for 2 ≤ b ≤ 30, M(b, 5) for 5 ≤ b ≤ 30, five values at D ≥ 6: all equal); OPEN: the true
   exponent at D* (proofs place it between 0.312 and 0.747; float LPs give 0.19 to 0.22 at b = 30 and 40; the
   author's extrapolation to about 0.33 is a judgement and is to be recorded as one), and the problem with the real
   constraints. Use the referee's two sentences (his §7) for README and OPEN wording. Not checked by the referee:
   one program not rerun, one float value, MB's inputs beyond reading, M(30, 10).

2. **(no new label: an update of EX.13) The rerun of the small-base test of H1 has now been refereed.** Sources:
   `EX/REFEREE-Q5-RERUN.md`, files `EX/q5-ref/rerun/`, the report `EX/Q-ADVERSARY.md` as repaired after this second
   pass. In EX.13's entry: replace the statement that the rerun has had no referee by what the second pass found
   (the rule fair and fixed before the runs, by file times; Φ reproduced in all 28 cells; the best values
   reproduced at b = 29 and on the referee's own sample at b = 37; no cell reached the ceiling; four adversary
   families the author had not used added nothing; the statistic is generous: it could not show an excess of up to
   about 5 % at b = 29 or 2 % at b = 37 over the twist, and the sharper comparison is also null; "exactly the
   (R)-twists" corrected to "the (R)-twists to within the null gain, checked per position in the cells named");
   not checked: b = 53, the control, the |S| = 3 maximisation, |S| = 4. This is a correction of a dated entry: add
   it as a dated update line inside EX.13 (keep the old sentence, marked superseded), and use the referee's
   sentence "for the record" in `PUBLIC/OPEN.md` P13 in place of round 94's sentence. COPY list: add
   `EX/REFEREE-Q5-RERUN.md` (`EX/q5-ref` is already copied: check that `rerun/` comes with it).

3. **TB.4 Conjecture T on the digit tree: proved at levels 1, 2 and 4 for the bases 2q and 2q² (ours; written;
   refereed once with independent recounts, repairs applied).** Sources: `W2/P1-CONJECTURE-T.md`,
   `W2/REFEREE-P1T.md`, files `W2/p1t/` (with `m4out/`), `W2/p1t-ref/`. Record: Conjecture T as stated in TB.3 and
   the product bound it gives; PROVED for b = 2q and b = 2q², q ≥ 5 prime, at levels i = 1, 2 and 4 (Theorems A, A′,
   B; for level 1 of 2q² say exactly which q rest on proof, which on the referee's exact count of N and which on
   the earlier exact counts, as the repaired report states it), hence T₃(b) ≤ T₁(b)(b − 2)(b − 4) there; the method
   (a translation that keeps every letter and flips a parity class; what averages to exactly 2i is a lower bound,
   not the loss); Theorem C (ONE direction: level i follows from R_i being good) and Proposition D (on R_i the
   parities are fixed by the letters: proved; "any proof must compare different letters" is a judgement); level 3
   for 2q: the sufficient open statement in the referee's wording (quote it), sufficient and not necessary;
   VERIFIED: Conjecture T at i ≤ 3 for every b ≤ 200 and at i ≤ 2 for every b ≤ 600 (the author's counts and the
   referee's own programs: identical for all 598 bases); NOT proved: any level for any other composite base that is
   not a prime power (the shared-odd-prime nodes are an obstruction to this method only), level 3 and levels ≥ 5
   for 2q and 2q²; Conjecture T stays open in general. Use the referee's two sentences for `PUBLIC/OPEN.md` P1 and
   for the README sentence where the tree bound is described. Not checked by the referee: the step from nice
   numbers to the tree, family goodness for q ≥ 43, the report's programs as code. COPY list:
   `W2/P1-CONJECTURE-T.md`, `W2/REFEREE-P1T.md`, `W2/p1t`, `W2/p1t-ref` (compiled programs are skipped by the binary
   filter: check).

(Further items are appended by the director below when their referees and repairs are in.)

## Other files

- `PUBLIC/OPEN.md` P12: what is now proved (Theorems A, B, C) and what stays open (the exponent at D*, the real
  constraints); the sub-question "does M(b, 4) stay above a constant" is answered: remove it from the open part
  and say where the answer is. `PUBLIC/README.md`: one sentence where the moment barrier is described, if anywhere.
  `PUBLIC/DEAD-ENDS.md`: the report's dead-end paragraph in the referee's wording (float-LP optima and exact
  certificates; asymptotic exponent open), with its nearest earlier item. Table: 12 rows; sections: 12; current
  state only.
- `PUBLIC/publish.py` COPY list: `W2/P12-MOMENT.md`, `W2/REFEREE-P12.md`, `W2/p12`, `W2/p12-ref` (LP outputs may be
  large: keep what the size filter keeps and say what was skipped). NEVER `EX/q1/`, `EX/q9/src`, `EX/q9/txt`, no
  BRIEF file, nothing of `F12S/r6-work/`, `F12S/e0-work/`, `F12S/design6-work/`, `F12S/DESIGN-ROUND6.md`,
  `F12S/BRIEF-LEG6.md` (unless an item below says the Lean round is audited), nothing of assignments still running
  or unrefereed (`TL/`, `W2/p6b`, `EX/p15`, `EX/q10`, `EX/Q-CUBES-TWOSIDED.md`).
- `JOURNAL.md`, `LEDGER.md`: as usual. Journal, outside the results: round 94 published at 16:34 UTC and synced at
  16:35 UTC; the pacing decision of 15:55 UTC changed at 16:28 UTC (research lines reopened: the Lean legs take 6
  to 15 minutes, not 10 to 40); the Lean line of round 6 as the plan's log has it at the time you write (legs
  handed in, the corrected statements under primed names with the defect of each, the measured kernel costs; no
  hypothesis discharged; the package remains a Lean check of the assembly from 20 hypotheses, not a Lean proof of
  conjecture 12).
- Journal and `LEDGER.md` (item of its own, always to be recorded in this round): the outside-model dialogue of
  16:24 to about 17:00 UTC on the two-sided lemma for cubes (`ADVISOR/2026-12-23-cubes.md`: three turns, $2.632;
  December's total about $39.54 of the $40 ceiling: no further dialogue this month). Record it as a LEAD, in the
  log's own words for what was tested and what was not, and that an assignment is writing it out (no outcome). The
  log, the prompt, the three answers and the tests folder are published as the earlier dialogues were (COPY list:
  whatever pattern covers `ADVISOR/2026-12-23-exist*` must cover `ADVISOR/2026-12-23-cubes*`; the raw JSON replies
  as before; run the lint: the advisor's model identifier appears in these files as in the earlier logs: follow the
  existing exception, do not widen it).
- The Claude doc: one status update in the usual place.

## Hand back

The usual log, whether the dry run of `python3 PUBLIC/publish.py` (no push) passes its lint, and the README counts.
Do not push: the director publishes and syncs.

## Ready

- Item 1 (the moment barrier): READY.
- Item 2 (the update of EX.13): READY (repairs applied 16:56 UTC).
- Item 3 (TB.4): READY (repairs applied 17:11 UTC).
