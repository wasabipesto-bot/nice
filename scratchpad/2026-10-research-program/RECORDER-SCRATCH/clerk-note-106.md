# Clerk note for recorder round 106 (2026-12-24; plan `PLAN-2026-12-23.md`)

Written by the director at 05:22 UTC. Round 105 is published (`09b2028`) and synced. Read the plan's "State"
entries from 04:58 UTC on. Source reports are the authority for every number and wording. No status of the twelve
conjectures changes in this round. Nothing below is in Lean. The Z12 items (the outside proof: R1's and R2's
reports) are NOT in this round: they wait for the audit's verdict.

## Entries for `EXPERIMENTS.md` (newest first)

1. **TB.11 The product bound of Conjecture T for bases b = 2q at EVERY depth, for every prime q ≥ 47 (ours; a
   written proof with two computed parts; refereed once, the referee's own rigorous computation included; not in
   Lean).** Sources: `W3/P1T-MIDDLE.md` (the author's text AFTER the repairs the referee asked for: its header
   says when they were applied; READY only then, see below), `W3/REFEREE-P1T-MIDDLE.md` (the authority for the
   verdict, for what kind of evidence each part rests on, and for what was not covered), files `W3/pt/` (the
   author's programs and outputs) and `W3/pt-ref/` (the referee's own programs `rt.c`, `acc.py`, `t2.py` and
   outputs). Record in the referee's wording:
   - the statement: T_k(2q) ≤ T_1(2q)·∏_(1≤i<k)(2q − 2i) for every prime q ≥ 47 and every k ≥ 1;
   - the parts: q ≥ 1000 by hand (§4.3; the constant C = 290.5737… redone by the referee with a rigorous tail);
     the 154 primes 47 ≤ q ≤ 997, every 6 ≤ k ≤ q: the inequality (4.1) evaluated by the referee in rigorous
     arithmetic two ways (least margin 0.0319683… at q = 61, k = 7; next 0.1411… at q = 73); k ≤ 5 from the
     record, and for the seven primes 47 to 73 the depths 4 and 5 rest on the record's exact count for level 3:
     so two computed parts; k > q trivial;
   - the supporting statements and the referee's verdict per statement (the table of its report);
   - the one defect found and repaired (Theorem 2's computed ranges were quoted with rounded ratios: the exact
     last levels are in the referee's table) and that it does not touch Theorem 1;
   - the independent exact trees (b = 10, 14, 22 full; 26 to depth 8, T₉(26) new; 34 to T₆) and the tests on them;
   - NOT covered (the referee's list): the step from nice numbers to the tree; the record's own proofs of level 3
     and of ALL Theorem H; no exhaustive tree at q ≥ 47 (lemmas tested exhaustively at q = 5 to 17, by sampling
     above);
   - what stays open: the product bound at q = 13, 17, 19, 23, 29, 31, 37, 41, 43 for depths 6 to q (q = 5, 7, 11
     hold at every depth by exact count); the per-level form above the computed ranges; composite bases other
     than 2q.
   How it sits in the record: say exactly which earlier entries it supersedes or completes (the TB line: the cap
   method's levels, TB.10's level 5 by computation at q = 41 to 67, the "middle levels" item of `PUBLIC/OPEN.md`
   P1/P2): dated "[Superseded …]" notes in those entries where their "open" wording is no longer true for q ≥ 47;
   `PUBLIC/OPEN.md`: current state only. `RESULTS.md`: one line if the TB line has one. The README: only if a
   sentence there says the product bound is open beyond level 5 for b = 2q.
2. **TB.10, update (level 5 at q = 67).** The M4 run ended 04:50:52 UTC (`W2/p1t-even/gap/out_67.txt`,
   `progress_M.txt`, collected by the director, hashes equal on both sides; `W2/p1t-even/RUNNING.md` last
   section): exc5 = 304950671155 > 0, failviol = 0, twocapviol = 0, failclassfam = 184342; one program, one run.
   TB.10 now covers q = 41, 43, 47, 53, 59, 61, 67: rewrite the entry to the current state (not an appended
   note). With TB.11 the level-5 statement for q ≥ 47 is also a consequence of a proof: say which evidence is
   which.

## Other files

- Lift from the exclusions (the rest of `W3/` and all of `Z12/` stay excluded): `W3/P1T-MIDDLE.md`,
  `W3/REFEREE-P1T-MIDDLE.md`, `W3/pt/`, `W3/pt-ref/` (binaries and caches skipped: check; the M4's login name
  and home paths in the two reports' "Remote processes"/"State" sections and in any log: transform as you did
  for the scp line; no AI model name: check), `W2/p1t-even/gap/out_67.txt`, `progress_M.txt`.
- The package pin (`_PIN`, the prefix `F12S/conj12s/`) STAYS: the integration is built but round 10 is being
  added and the independent integration audit has not started.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line each. Hand back the log, the staged lint, the dry-run
  result, the README counts (12 and 12) and the package check. Do not push.

## Ready

- Item 2: READY now.
- Item 1: see the director's message that starts this round (READY once the author's repairs are in).
