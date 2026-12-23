# Clerk note for recorder round 98 (2026-12-23, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first (the entries after round 97, from 18:34 UTC on). Source reports are the
authority for every number and wording. Record only the items whose line under "Ready" says READY. No status of
the twelve conjectures changes. Nothing below is in Lean.

## Exclusions to add to `PUBLIC/publish.py` before the next dry run (EXCLUDE_PREFIXES)

- `F12S/BRIEF-LEG8.md`, `F12S/r8-work/` (round 8 of the Lean line: nothing of it is published before its audit).
- `EX/REFEREE-P16-SECOND.md`, `EX/p16-ref2` until an item below says the second reading is in.
- Still excluded (check they are): `EX/BRIEF-3.md`, `EX/Q-CT.md`, `EX/q11`, `EX/Q-CT-ADVERSARY.md`, `EX/q12`,
  `W2/P1T-LEVEL5.md`, `W2/p1t/level5`, `W2/P1T-EVEN.md`, `W2/p1t-even` (ADD these two; item 2 lifts the exclusion of the level-5 files and of the level-5 referee's files), the P6 parts A/B
  run files and `W2/REFEREE-P6B-AB.md`, `W2/p6b-ref/ab`, everything of the Lean rounds 6 and 7.

## Entries for `EXPERIMENTS.md` (newest first)

1. **(no new label: a dated update inside C1.5) Theorem P16 has had a second, independent referee.** Sources:
   `EX/REFEREE-P16-SECOND.md`, files `EX/p16-ref2/`, the report `EX/P16-EXT.md` as repaired after it (its first
   line says so). In C1.5: "checked once" becomes "checked by two referees at the depth of a step-by-step
   correspondence with the paper" (the second referee's wording); the hypothesis list of Theorem P16 as the
   repaired report now states it (R9 completes H3^int′ with lines 50/248, 224–232, 627/638/640: not new
   assumptions); **a dated CORRECTION of round 97's sentence on the paper's line 182**: the line is false as
   written (confirmed by direct count), AND the paper itself states and proves the right rate at its line 751
   (§9.1, the report's Lemma Θ) and uses the low start at line 749: the earlier wording that this case was read
   by nobody is withdrawn (keep the old sentence, marked superseded, as the current-state rule for dated entries
   asks); R10, R11 as the repaired report words them. Use the second referee's two sentences for
   `PUBLIC/OPEN.md` P15 and the README sentence of conjecture 1. Conjecture 1 stays OPEN (H1 is open). Not
   checked by either referee: the H3^int′ displays beyond scope and wording (read once by this program), H1, H2,
   b = 64 at depth 5, the outside Lean development. COPY list: `EX/REFEREE-P16-SECOND.md`, `EX/p16-ref2` (remove
   them from the exclusions; compiled programs are skipped by the binary filter: check).

2. **TB.6 Conjecture T for b = 2q at the odd levels 3 to 17, and level 5 up to a finite gap (ours; written;
   refereed once with independent recounts; the referee's repair checked by the author).** Sources:
   `W2/P1T-LEVEL5.md` (as repaired, first line says so), `W2/REFEREE-P1T5.md`, files `W2/p1t/level5/`,
   `W2/p1t5-ref/`. Record: Theorem F as it NOW stands (every odd i with 3 ≤ i ≤ 17, every prime
   q ≥ 12i² − 10i + 1, no congruence condition: T_{i+1}(2q) ≤ (2q − 2i)·T_i(2q)); its two parts and their
   standing: the author's proof (Lemma 6′, Steps 1 to 5, a finite exact computation per i; refereed once, the
   threshold re-derived by hand and by the referee's own script for every odd i ≤ 17) and the classes where
   ord_q(3s) divides i − 2, covered by THE REFEREE'S two-cap argument (his §3), checked line by line by the author
   and on 88,942 families; at i = 3 it is Theorem E of TB.5 with the same 79. Level 5: proved for q ≥ 251;
   holds for 149 ≤ q < 251 by the referee's exact four-cap linear program (thresholds 49, 143, 285 for i = 3, 5,
   7; the referee's computation, confirmed at the three thresholds by an exact script of the author; NOT
   refereed as a proof: say exactly this); exact counts for 7 ≤ q ≤ 37 (the author's to 31, the referee's
   independent counter throughout and at 37); OPEN at the primes 41 ≤ q ≤ 139 (a count is running: record no
   outcome). OPEN: every even level i ≥ 6 for 2q (with the corrected description of where the method fails:
   R4), every level ≥ 5 for 2q², every level for other composite bases that are not prime powers. Conjecture M
   (ratios) as a conjecture resting on about 270 pairs (R5). Use the referee's two sentences for
   `PUBLIC/OPEN.md` P1 (adapted to the gap as it stands) and his README sentence. Not checked by the referee:
   the author's code, i ≥ 19, the even-level LP, 2q². COPY list: `W2/P1T-LEVEL5.md`, `W2/REFEREE-P1T5.md`,
   `W2/p1t/level5`, `W2/p1t5-ref` (remove them from the exclusions; binaries skipped by the filter: check).
   NOT `W2/P1T-EVEN.md`, `W2/p1t-even` (a new assignment, running).

## Other files

- `PUBLIC/README.md` (12 table rows, 12 sections, current state only), `PUBLIC/OPEN.md` (P1, P15), `JOURNAL.md`,
  `LEDGER.md`, the Claude doc: as usual. Journal, outside the results: round 97 published 18:32 UTC and synced
  18:33 UTC; the Lean line as the plan's log has it at the time you write (rounds 6 and 7 at their milestone M2,
  waiting for two soundness proofs of the row checker and the kernel run of the rows; round 8, field `c12_55s`,
  started 18:35 UTC with three builders; no hypothesis discharged; the package remains a Lean check of the
  assembly from 20 hypotheses, not a Lean proof of conjecture 12); the third round of line EX started 18:21 UTC
  (a prover and a numerical adversary on the open comparison (CT_K): no outcome); the P6 gap: the pre-check of
  parts A and B (`W2/REFEREE-P6B-AB.md`, not published yet), the runs in progress, no outcome.
- Hand back the usual log, the dry-run lint result and the README counts. Do not push.

## Ready

- Item 1 (the second referee of P16): READY (R8 to R11 applied 18:42 UTC, none contested; the author checked the
  paper's lines 749 and 751 himself; take the hypothesis list of Theorem P16 from the repaired report).
- Item 2 (TB.6, odd levels and level 5): READY (repairs applied 18:42 UTC, none contested).
