# Referee report: `W3/P1T-SMALL-PRIMES.md` (Theorem 3, Lemma D, Proposition H; §3, §4)

*Independent referee, working alone. Evidence in `W3/pt2-ref/`. Labels [P], [C], [J], [L].*

## State and next step

State at Thu Dec 24 06:19:33 AM UTC 2026 (`date -u` in the same call). Started 06:15:02 UTC.
- Read: P1T §1, §2 (Lemmas 1, 2, 3′), §5 (Theorem C), W2/REFEREE-P1T D4, MID §1, the text in full.
- Lemma D, Proposition H: read line by line, no error found so far (details below to be written).
- Computed [C] with my own `W3/pt2-ref/rref.c` (exact tree, quotient method) and `beval.py` (exact B_k, B°_k):
  all 144 integers of the §2.3 table (16 primes) and the author's letter tallies at J = 4 agree; B°_k ≤ T_1P_k at
  every 5 ≤ k ≤ q for all 16 primes; largest ratios equal the author's to four places (`beval_J4.txt`).
- Parts of B_k vs true class sizes at b = 10, 14 (full), 22 (depth ≤ 7), J = 2, 3, 4: 186 comparisons, 0 below.
- Next: b = 22 to depth 11 and b = 26 to depth 13 on the M4 (own program); §3, §4 reading; write verdicts.
- **Runs on the M4** (`~/claude/w3-pt2-ref/`): PID 7608, started Thu Dec 24 06:20:23 UTC 2026 (`date -u` in the
  starting call; busy count 0 read in the call before): `nohup nice -n 19 sh run_m4.sh` = compile `rref.c`, then
  `rref 22 11 -1 check` (full tree b = 22), then `rref 26 13 r0` for r0 = 0..25 (resumable per residue). End
  marker `~/claude/w3-pt2-ref/ALLDONE`. (Entry written Thu Dec 24 06:21:06 AM UTC 2026.) Nothing of mine runs on ivory or eventeo.
