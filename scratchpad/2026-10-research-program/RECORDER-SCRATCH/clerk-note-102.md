# Clerk note for recorder round 102 (2026-12-23, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first (the entries after round 101, from 21:00 UTC on). Source reports are the authority
for every number and wording. Record only the items whose line under "Ready" says READY. No status of the twelve
conjectures changes unless an item says so. Nothing below is in Lean unless an item says so.

## Entries for `EXPERIMENTS.md` (newest first), with suggested labels

1. **(next free BX label) The congruence gap P6 for every admissible base from 810 to 3,201: certificates for all
   root classes, verified by an independent program (ours; computed for 810 to 1,321, proved template part plus
   computed part for 1,322 to 3,201; refereed).** Sources: `W2/P6-TEMPLATES.md` §7b (the author's counts and the
   meaning of "certified"), `W2/REFEREE-P6B-AB.md` section "Part A: verification" (the authority for what is
   established and what is not), files `W2/p6b/` (certificates `cert_810_3201_a.txt`, `cert_810_3201_b.txt`, their
   `.summary` files, `RUNNING.md`), `W2/p6b-ref/ab/` (the referee's program and logs `verA_a.log`, `verA_b.log`).
   Record, in the referee's wording: 1,435 admissible bases, 9,452 root classes (the referee's own enumeration),
   0 failures, missing, extra, duplicates; 810 to 1,321 (307 bases, 1,863 classes): computation alone, every τ_t
   rebuilt; 1,322 to 3,201 (1,128 bases, 7,589 classes): the template part rests on Proposition 5(a′) (refereed as
   proved), the Φ check of the stored members is the computed part; what the two programs share (the certificate
   format, the stated member and pair layout, the stored alternative H values, the record's definitions) and that
   they share no code; NOT checked: the referee's list. The state of P6 after this, in the referee's sentence:
   below 12 it fails (classes too small), 12 to 100 verified (BX.6), **101 to 809 open (Part B still running, not
   collected: say so and record nothing of it)**, 810 to 3,201 this entry, 3,202 to 7,021 BX.8, b ≥ 7,022 Theorem
   P6*. `PUBLIC/OPEN.md` (the P6 item) and the README sentence where the congruence gap is described: current state
   only, with the open range 101 to 809 named. COPY list: the Part A certificate files and summaries in `W2/p6b/`,
   the referee's section and logs (remove them from the exclusions; `W2/REFEREE-P6B-AB.md` is lifted only if it has
   no unfinished Part B section: check, and if it has one, quote the Part A section in the entry and keep the file
   excluded); the Part B run files stay excluded.

2. **SL.2 Single labels: the two-sided bound up to about (ln b)² prescribed labels, and the upper bound for
   |J| ≤ b^(1/3−δ) reduced to one averaged open statement (ours; written; refereed once with independent
   recomputation, repairs 1 to 5 applied).** Sources: `W2/P4T-TOP-BAND.md` (as repaired: its first line says
   so), `W2/REFEREE-P4T.md` (the authority for every verdict and wording), files `W2/p4t/` (with `PROTOCOL.md`),
   `W2/p4t-ref/`. Record, in the repaired report's and the referee's wording: **Theorem U2** with its corollary
   (for ε ∈ (0, 1/8], c₀ < 1/(2 ln 2 · ln 3), b ≥ b₃(ε, c₀), b mod 5 ≠ 1, |J| ≤ c₀(ln b)², every label
   prescribed once: 1 − 2ε ≤ #E/(#I_b·P_b) ≤ 1 + 3ε), **conditional on line E's E1, M1 and Lemma 1.2, each
   checked once** (say so in the entry's first sentence), on I_b as in SL.1; Lemma JT (joint hits of top digits
   at separated scales); how the range arises (the referee's three lines on the ladder); U2 contains U1 (a) for
   large b; the explicit figures as COMPUTED (q = 1,436 at b = 2^100 and the three larger ones, reproduced by
   the referee's own program; "7.9" is U1 (a)'s asymptotic range, not an evaluation); **Theorem S** ((TBA) gives
   the upper bound for |J| ≤ b^(1/3−δ), m ≡ 1) and **Proposition 5.2** ((TB*) ⇒ (TBA)); **"(TB) suffices" is
   proved only in the strengthened form (TB*): the report's own (TB) is not shown to suffice**; for
   multiplicities ≥ 2 a second open input (BM) remains; (TBA) and (TB*) are well posed and OPEN. Tests: the
   protocol fixed before the runs; exhaustive at 12 bases from 17 to 30 (the referee recounted b = 23: all 46
   per-position counts match), samples at b = 102, 128, 199, 200 with the two declared deviations from the
   protocol; the verdict by the protocol's rules: "no evidence either way" (quote it; no support claimed). NOT
   checked: the referee's list (b₃, b_S, run B's data, the block-level analysis, §6 (a), the C10.1 comparison).
   Nothing moves for conjectures 1, 2, 4 (say so). `PUBLIC/OPEN.md` P4: current state only, merging SL.1's
   sentences with the referee's two sentences for the public record (the two-sided range now about (ln b)²; the
   narrowest open statement (TBA) for c₀(ln b)² ≤ |J| ≤ b^(1/3−δ), quoted with its quantifiers from the report's
   §7). `PUBLIC/DEAD-ENDS.md`: one short paragraph only if the report's route stops (a), (c), (d) are not
   already there (E1 has no band positions; norm-based bounds lose e^(q/r′); nothing in the record implies
   (TB)), with the nearest earlier item. COPY list: `W2/P4T-TOP-BAND.md`, `W2/REFEREE-P4T.md`, `W2/p4t`,
   `W2/p4t-ref` (binaries skipped: check; no login name or home path of the M4 in the output files: check).

(Further items are appended by the director below when their referees and repairs are in.)

## Other files

- Exclusions still in force: everything of the Lean rounds 6, 7, 8, 9 and their audits (as in round 101, with
  `F12S/audit11-work/`, `audit12-work/`, `audit13-work/`; ADD `F12S/audit14-work/`, the round-9 auditor's folder); `EX/BRIEF-3.md`; (`W2/P4T-TOP-BAND.md`, `W2/p4t/`: lifted by item 2, do not exclude); the running level-5 batch files in `W2/p1t-even/`; the P6
  Part B run files.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: as usual; round 101 published and synced at 20:59 and 21:00 UTC; the
  Lean line as the plan's log has it at the time you write (no hypothesis discharged unless the log says an
  audit is in; the package remains a Lean check of the assembly from 20 hypotheses, not a Lean proof of
  conjecture 12).
- Hand back the usual log, the dry-run lint result and the README counts. Do not push.

## Ready

- Item 1 (P6 Part A): READY (verified 21:52 UTC by the referee's report; no repair asked).
- Item 2 (SL.2, the top band): READY (repairs 1 to 5 applied 22:41 UTC, none contested).
- The round is started by the director at 22:42 UTC with these two items.
- DONE: published `0e151ab` (22:53 UTC), synced `2d75adbf` (22:54 UTC); checks clean (dirty 0, README 12/12, no PDF, no excluded Lean or Part B file, lifted files present, no login name, home path, model name or allocation ID).
