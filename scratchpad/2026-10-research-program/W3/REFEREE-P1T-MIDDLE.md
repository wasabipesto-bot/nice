# Referee report on W3/P1T-MIDDLE.md (Theorem 1: the product bound of Conjecture T for b = 2q at every depth, q ≥ 47)

*An agent of this program, working alone, as independent referee. Started 2026-12-24 05:04:45 UTC (`date -u` in this
call; the assignment was received about 04:59 UTC). Working files `W3/pt-ref/`; M4 directory `~/claude/w3-ptref/`.
Nothing of `W3/P1T-MIDDLE.md` or `W3/pt/` is changed by me. Labels: **proved here** (I re-derived it line by line),
**exact** (my own program, exact integers or rigorous enclosures, range stated), **read**, **my judgement**.*

## State and next step

(Kept current; a resumed agent continues from here.)

- Reading done: IVORY-RULES, BRIEF rules, P1T-MIDDLE in full, P1T + its referee, ALL + its referee, the level-3
  referee's verdict (for "k ≤ 5"), TB.3 Lemma 3.
- First reading of §§2-5 by hand (before any computation): no error found yet in Lemma P, P′, A, S, U, (4.1)-(4.4),
  §4.3, Theorem 2; every constant chain of §4.3 recomputed by hand and agrees (details below as they are written).
- DONE 05:08:58 UTC: (4.1) evaluated by my own program `W3/pt-ref/acc.py encl 7 1000 nou` (rigorous enclosures, width
  below 1e-115; M4 PID 5575, started 05:06:03 UTC, ended before 05:08:08 UTC, output `W3/pt-ref/acc_encl_7_1000.txt`):
  **margin > 0 at every prime 47 ≤ q ≤ 997 and every 6 ≤ k ≤ q**; least margins 0.0319683346831759040050301162 (q = 61,
  k = 7), 0.1411895681437228681823569608 (q = 73, k = 6), 0.2598140499618909337364811857 (q = 71, k = 6); it fails
  at exactly q = 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43; without the Lemma U term it would fail at exactly
  61, 67, 71, 73, 97, 109, 113, 127. All of this equals the author's floating-point figures.
- DONE: my tree program `W3/pt-ref/rt.c` (direct 128-bit digits) at b = 10, 14 on ivory: T_k equal to the record,
  0 violations of every per-node and per-group check (details below when written).
- DONE 05:13:42 UTC: tree runs on the M4 (PID 5650, started 05:08:29 UTC): `rt 22 11 strict` (done 05:09:03 UTC), `rt 26 7`
  (done 05:09:46 UTC), `rt 34 5` (done 05:09:51 UTC); analysed with `W3/pt-ref/rta.py` (outputs `rta_10_14.txt`,
  `rta_22.txt`, `rta_26K7_34.txt`): **0 failures in every test at b = 10, 14, 22 (all depths), 26 (depth ≤ 7, T_8),
  34 (depth ≤ 5, T_6)**; T_k equal to the author's and to the record.
- DONE: constant C of §4.3 = 290.5737087989308710931386635074… (terms to m = 400, tail < 2.1e-112), so
  C ≤ 290.574 holds; every numerical step of §4.3 re-evaluated at q = 1000 as exact rationals (`misc.py H`,
  `misc_out.txt`): all hold; the weight inequalities of Lemma P (c), Claim 2, Claim 3 on every state, odd q ≤ 41.
- DONE: Theorem 2, criterion (5.1) decided rigorously for every prime 19 ≤ q ≤ 2000 and every level
  (`t2.py`, `t2_19_2000.txt`, 0 undecided): the author's ranges for q ≤ 2000 hold exactly as claimed.
- DONE: `rt 26 8` ended 05:14:56 UTC (PID 5650 gone at 05:15:00 UTC); output `W3/pt-ref/rt_26_K8.txt`.
- RUNNING on the M4: **PID 5868, started 05:15:23 UTC** (`date -u` in the same call; busy count 0 read in the call
  before): `nohup nice -n 19 bash ./run2.sh` in `~/claude/w3-ptref/` = in sequence `t2.py` at the large primes
  (4999-5011, 19997-20011, 24847-24859, 100003 → `t2_big.txt`), `acc.py encl 1000 1500`, `acc.py exact 7 1000`
  (each short, restartable by hand; the last a few minutes).
- NEXT: analyse `rt_26_K8.txt`; read the three outputs of run2; write the verdict sections (the reading is done).
- Slips against the rules: three single status looks at PID 5650 on the M4 within two minutes (05:13:05, 05:14:29,
  05:15:00 UTC; no loop, no sleep), which is close to the polling the brief forbids.

## Verdict per statement

(not yet written; see "State")
