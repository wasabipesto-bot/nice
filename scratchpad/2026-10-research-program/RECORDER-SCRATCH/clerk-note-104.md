# Clerk note for recorder round 104 (2026-12-24; plan `PLAN-2026-12-23.md`)

A short round on top of round 103 (which is built in the working copy and NOT yet pushed: this round is pushed
together with it). Read the plan's "State" entries from 04:05 UTC on. Source reports are the authority for every
number and wording. No status of the twelve conjectures changes. Nothing below is in Lean.

## Entry for `EXPERIMENTS.md` (newest first)

1. **BX.10 No further congruence for every admissible base from 101 to 809 (Part B): certificates for all root
   classes, verified by an independent program in exact mode; with it problem P6 has nothing open from base 12 on
   (ours; computed; the certificates verified by the referee's own program; the range from 7,022 rests on a written
   proof refereed once, not in Lean).** Sources: `W2/REFEREE-P6B-AB.md`, section "Part B: verification" (the
   authority: what is established, by which computation, what the two programs share, what was not checked, and
   the sentence on the state of P6); `W2/P6-TEMPLATES.md` §§7b, 7c, 7c′ (the author's counts; its status wording
   was updated after the verification: line 3 of the file says when); files `W2/p6b/` (the Part B certificates
   `cert_101_809_a.txt`, `cert_101_809_b.txt`, their summaries, `nocert_fix_1.txt`, `RUNNING.md`),
   `W2/p6b-ref/ab/` (the verifier `verify_b.py`, the cut logs `verB_101_704.log.cut1`, `verB_705_809.log.cut1`,
   `rerun_done_cut1.txt`, `split_b.py`, the four logs `verB2_g1.log` … `verB2_g4.log`, `tally_b.py`,
   `tally_b_out.txt`, `RUNNING.md`). Record in the referee's wording: 425 admissible bases 101 ≤ b ≤ 809, 2,145
   root classes (the referee's own enumeration); exact mode: members regenerated from the stated rule, membership
   and histograms rebuilt, all 7,526 stored determinants recomputed exactly, each gcd = b − 1; the class
   (364, 264) by the fix file; 0 failures, missing, extra, duplicates; **the first start of the verification was
   cut by a power interruption (2026-12-24 02:14 UTC); every class has exactly one complete pass line: 1,645 in
   the cut logs, 500 in the second start (194 + 144 + 88 + 74): say so plainly**; shared: the certificate format
   and the member rule, no code; NOT checked: the referee's list. Then the state of P6, in the referee's sentence
   (current state only): for every admissible b ≥ 12 and every root class: 12–100 BX.6, 101–809 this entry,
   810–3,201 BX.9, 3,202–7,021 BX.8, b ≥ 7,022 Theorem P6* (BX.7: a written proof, refereed once, not in Lean);
   below 12 it fails (quote the earlier entry for which bases and why). Say what kind of evidence the whole rests
   on: exact computation and certificates checked by a second program up to 7,021, a written proof above; nothing
   machine-checked in Lean.
   `PUBLIC/OPEN.md` P6: current state only ("done from base 12 on, in the sense above"), and wherever BX.9 or the
   README say "101 to 809 open": replace by the current state (a dated "[Superseded …]" note in BX.9 as you did
   for TB.6 to TB.8). The README sentence where the congruence gap is described: one short clause. COPY list:
   the Part B files of `W2/p6b/`, `W2/REFEREE-P6B-AB.md`, `W2/p6b-ref/ab` (lift them from the exclusions; binaries
   and caches skipped: check; no login name or home path of the M4 in the logs and `RUNNING.md` files: check and
   transform as you did for the scp line).

## Other files

- The package pin of round 103 (`_PIN`, the prefix `F12S/conj12s/`) stays.
- Round 7's wording stays as you wrote it in round 103: `c12_63i` is DERIVED in Lean from `c12_67`, `c12_68`
  (which remain hypotheses), never "proved".
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line each. Hand back the log, the dry-run lint result, the README
  counts (12 and 12) and the package check (`git status --short F12S/conj12s` empty). Do not push.

## Ready

- Item 1 (BX.10): see the director's message that starts this round (READY once the author's wording update of
  `W2/P6-TEMPLATES.md` is in).
