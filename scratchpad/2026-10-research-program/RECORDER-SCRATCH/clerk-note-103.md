# Clerk note for recorder round 103 (2026-12-24, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first (the entries after round 102, from 22:54 UTC on 2026-12-23). Source reports are
the authority for every number and wording. Record only the items whose line under "Ready" says READY. No status of
the twelve conjectures changes. Nothing below is in Lean unless an item says so. A power interruption at the
machines' site (2026-12-24 02:14–02:15 UTC) restarted three runs; it changes no result (plan, 02:4x entries).

## Entries for `EXPERIMENTS.md` (newest first), with suggested labels

1. **(the Lean line of conjecture 12: where the rounds INT7 to INT10 are recorded; a dated entry) Four more
   hypotheses of the assembly are proved in Lean as stand-alone theorems, each audited from an auditor's own
   rebuild from empty.** Sources (the authority): `F12S/r6-work/AUDIT-R6.md` section "Phase 2";
   `F12S/r7-work/AUDIT-R7.md` "Phase 2"; `F12S/r8-work/AUDIT-R8.md` "Phase 2: result"; `F12S/r9-work/AUDIT-R9.md`
   "Phase 2". Record, in the auditors' wording, per round: the theorem with its type (`F12S.R6.c12_69_M3 : Field69`;
   `F12S.R7.c12_63i_M3 : Field67 → Field68 → Field63`, i.e. derived FROM the two fields `c12_67`, `c12_68`, which
   remain hypotheses; `F12S.R8.S.c12_55s_M3 : Field55s`; `F12S.R9.c12_62_M3 : Field62`), the verdict ("yes" each),
   the size of the rebuild (modules, all exit 0, the end times), the axioms (standard only; the two results that
   depend on fewer axioms as the reports name them), and, for every round, the auditor's own list of what was NOT
   covered (copy the lists; do not shorten them to "details"). Round 7's verdict is conditional on round 6's,
   which holds. **Wording that must appear:** "`c12_69`, `c12_63i`, `c12_55s`, `c12_62`: proved in Lean as
   stand-alone theorems, each audited from a rebuild from empty; not yet integrated into the package" (or, if item
   6 below is READY, the wording of item 6). The package remains a Lean check of the ASSEMBLY of the written proof
   from named hypotheses; it is NOT a Lean proof of conjecture 12, and no sentence may suggest it. COPY list: the
   four audit reports (they are complete: remove them from the exclusions). The provers' folders `F12S/r6-work/`
   to `r9-work/` (other than these four reports), `F12S/audit11-work/` to `audit14-work/`, the briefs and designs
   stay excluded.

2. **SL.3 Single labels: one band digit jointly with the top digits; the two-sided bound up to about
   (ln b)³/ln ln b labels prescribed once (ours; written; refereed once, repairs 1 to 7 applied).** Sources:
   `W2/P4T2-BAND-JOINT.md` (first line says the repairs are applied), `W2/REFEREE-P4T2.md` (the authority; §6 "What
   to record", §7 "Not checked"), files `W2/p4t2/`, `W2/p4t2-ref/`. Record in the referee's wording: **Theorem U3**
   (conditional on line E's E1, M1 and Lemma 1.2, each checked once: say so in the first sentence; |J| ≤
   c₁(ln b)³/ln ln b with c₁ < 1/(6√3 ln 3) ≈ 0.0876; 1 − 2ε ≤ #E/(#I_b·P_b) ≤ 1 + 3ε, with the quantifiers of
   the report), Lemmas TOP-k and JT⁺, Proposition 1.2, Lemma 2.1, Proposition 2.2, Corollary 2.3: each "proved as
   stated" by the referee; U3 contains U2 for large b (say so if the referee does); the tests as the referee
   describes them; NOT checked: his list. The narrowest open statement after this, quoted with its quantifiers:
   (TBA) for c₁(ln b)³/ln ln b ≤ |J| ≤ b^(1/3−δ). Nothing moves for conjectures 1, 2, 4. `PUBLIC/OPEN.md` P4:
   current state only (one statement for the single-label line: the two-sided range now about (ln b)³/ln ln b).
   COPY list: `W2/P4T2-BAND-JOINT.md`, `W2/REFEREE-P4T2.md`, `W2/p4t2`, `W2/p4t2-ref` (binaries skipped: check; no
   login name or home path of the M4 in output files: check).

3. **TB.10 Conjecture T for b = 2q at level 5: the gap narrowed by exact counts (ours; COMPUTED by one program,
   one run per base; no proof; not refereed).** Sources: `W2/p1t-even/gap/out_<q>.txt`, `progress_A.txt`,
   `progress_B.txt` (and `progress_M.txt`, `out_67.txt` if item 3b is READY), `W2/p1t-even/RUNNING.md` (the batch
   and its last section), the program `W2/p1t5-ref/tree5.c` (the level-5 referee's counter of TB.6, mode F, K = 6).
   Record: for q = 41, 43, 47, 53, 59, 61 (b = 82 … 122) the exact counts T₁ … T₆ and exc5 = (b − 10)·T₅ − T₆ > 0
   at every one of them (quote the six lines), so level 5 holds there; this is a count by ONE program (the one
   that served as the independent recount in TB.6), one run each, on one machine: say so. The columns
   `failclassfam`, `failviol`, `min(Phi-…)` are the program's checks of the level-5 FAMILY bounds of TB.6: quote
   them as printed (non-zero `failclassfam` at q = 43 and 61 with `failviol` = 0) and explain them only in the
   words of the TB.6 report or of the program's own comments; do not interpret beyond that. OPEN after this at
   level 5: the primes 67 (unless 3b) and 71 ≤ q ≤ 139 (not started; the estimate in `RUNNING.md`: about 1,200
   M4 core-hours). Update the sentence "level 5 at 41 ≤ q ≤ 139" wherever TB.6/TB.8/`PUBLIC/OPEN.md` P1 carry it:
   current state only. COPY list: `W2/p1t-even/gap`, `W2/p1t-even/RUNNING.md`, `W2/p1t-even/run_gap.sh`,
   `run_gap_m4.sh` (no login name or home path of the M4: the last section of `RUNNING.md` has an scp line with
   the login name: the lint's transform must catch it; check).
   **3b (q = 67):** only if "Ready" says so.

4. **BX.10 No further congruence for every admissible base from 101 to 809 (Part B): certificates for all root
   classes, verified by an independent program in exact mode.** ONLY IF "Ready" says READY (the referee's verdict
   in `W2/REFEREE-P6B-AB.md`, section "Part B: verification"). Sources then: `W2/P6-TEMPLATES.md` §7c, that
   section, `W2/p6b/` (the Part B certificate files, summaries, `nocert_fix_1.txt`), `W2/p6b-ref/ab/` (the
   verifier, the cut logs of the first start, `rerun_done_cut1.txt`, the four logs of the second start, the
   tally). Record in the referee's wording: 425 bases, 2,145 classes, how many verified by which log (the first
   start was cut by a power interruption at 02:14 UTC: 1,645 classes carry their `ok` line in a cut log, 500 in the
   second start: say so plainly), failures/missing/extra/duplicates, what "exact mode" recomputes, what the two
   programs share, what was not checked. Then the state of P6 in one sentence (current state only): below 12 it
   fails (b = 2, 4, 8, 9, 10: quote the earlier entry), 12 to 100 BX.6, 101 to 809 this entry, 810 to 3,201 BX.9,
   3,202 to 7,021 BX.8, b ≥ 7,022 Theorem P6*: nothing left open from 12 on, IF the referee's section says so.
   `PUBLIC/OPEN.md` P6 and the README sentence accordingly. COPY list: the Part B files of `W2/p6b/`,
   `W2/REFEREE-P6B-AB.md`, `W2/p6b-ref/ab` (lift them).

5. **(the Lean line; with item 1) Round 10: `c12_32`.** Record ONE sentence in the Lean line's current state,
   exactly as "Ready" gives it (either "proved from its written proof: built, not audited" or the audited
   wording). Sources: `F12S/r10-work/MANIFEST-R10.txt`, the plan's entry "ROUND 10, MILESTONE M3", and, if
   READY as audited, `F12S/r10-work/AUDIT-R10.md` "Phase 2". Everything of round 10 stays excluded
   (`F12S/BRIEF-LEG10.md`, `F12S/DESIGN-ROUND10.md`, `F12S/design10-work/`, `F12S/r10-work/`, `F12S/audit15-work/`,
   `F12S/sketch/`), except the audit report if "Ready" lifts it.

6. **(the Lean line; with item 1) The integration of rounds 6 to 9 into the package (INT11).** ONLY IF "Ready"
   says so, and with exactly the wording given there. Sources then: `F12S/conj12s/NOTES-INT11.md`, the package's
   regenerated `README.md`, `build-all.log`.

(Further items are appended by the director below when their referees and repairs are in.)

## Other files

- **The package directory `F12S/conj12s/` is in the middle of the integration round** (new directories `R6/`,
  `R7/`, `R8S/`, `R9/`, `R8N/`, new stage files, a new `CheckAll.lean` and `build-all.sh`, `NOTES-INT11.md`,
  copies `AUDIT-R6.md` … `AUDIT-R9.md`). Unless item 6 is READY, the published copy of the package must stay
  exactly as round 102 published it: tell me in your hand-back how the dry run treats that directory (what would
  change in the working copy under `F12S/conj12s/`), and exclude the new files if anything would. Add to the
  exclusions: `F12S/BRIEF-INT11.md`, `F12S/BRIEF-LEG10.md`, `F12S/DESIGN-ROUND10.md`, `F12S/design10-work/`,
  `F12S/r10-work/`, `F12S/audit15-work/`.
- Exclusions still in force: the provers' folders of the Lean rounds 6 to 9 and the auditors' evidence folders;
  `EX/BRIEF-3.md`; track N of round 8 (unfinished); the Anvil folder and the Manifold folder as always.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: as usual; round 102 published and synced at 22:53 and 22:54 UTC
  (2026-12-23).
- Hand back the usual log, the dry-run lint result and the README counts. Do not push.

## Ready

- Item 1 (audits of rounds 6 to 9): READY (all four verdicts "yes"; plan entries 23:4x to 02:0x UTC).
- Item 2 (SL.3): READY (repairs 1 to 7 applied 01:13 UTC, none contested).
- Item 3 (TB.10, six bases): READY (collected 02:41 UTC, hashes equal on both sides). 3b (q = 67): NOT YET.
- Item 4 (BX.10, Part B): NOT YET (the verification's second start runs).
- Item 5 (round 10): READY AS AUDITED (verdict "yes, with notes", 03:40 UTC). The sentence: "`c12_32`: proved in
  Lean as a stand-alone theorem, audited from a rebuild from empty (verdict yes, with notes); not yet integrated
  into the package". Record it with item 1 as a fifth theorem (`F12S.R10.c12_32_R10 : Field32`), from
  `F12S/r10-work/AUDIT-R10.md` "Phase 2": the rebuild (38 compiles, the non-R10 imports taken from the round-8
  auditor's from-empty tree and NOT rebuilt), the 22 statements compared, what round 10 uses from rounds 6 and 8
  (four lemmas, no final theorem), the notes (the argument for x = 1 and x = m − 1 differs from the text; the
  constants that differ), and the auditor's "not covered" list in full. LIFT `F12S/r10-work/AUDIT-R10.md` only
  (copy it; the rest of `F12S/r10-work/` and `F12S/audit15-work/` stay excluded).
- Item 6 (integration INT11): NOT YET (the full build runs).
- The round is NOT started yet: the director starts it after the integration build's hand-back.
