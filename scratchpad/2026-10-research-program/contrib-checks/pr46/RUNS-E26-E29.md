# Pull request 46 (`smooth-ends`): the exhaustive step at e = 26 … 29, re-run here

Recorded by the research coordinator from the outputs on the compute host (2026-12-15, read 15:41 and 16:46 UTC).
The program is the third reader's bitmap copy (`contrib-checks/pr46/C/`, `ends_bm.c`) of referee A's own program
(`contrib-checks/pr46/A/ends.c`: written from the definition, full windows, every square hit recomputed directly);
both were checked against exact brute force at small e (A: e = 5–10; C: e = 7–12, and the copy against the
original for e = 7–20, byte-identical output). It tests both ends at every digit 1 ≤ x < m with 4 ∤ x.

| e | m | ends | long ends |
|---|---|---|---|
| 24 | 16,777,216 | 25,165,824 | 0 (referee A) |
| 25 | 33,554,432 | 50,331,648 | 0 (referee A) |
| 26 | 67,108,864 | 100,663,296 | 0 |
| 27 | 134,217,728 | 201,326,592 | 0 |
| 28 | 268,435,456 | 402,653,184 | 0 |
| 29 | 536,870,912 | 805,306,368 | 0 |

The numbers of ends equal the contribution's table at every exponent. The probe counts and the split between
"square match" and "cube repeat" differ from the contribution's, because the two programs certify an end by
different searches; the statement checked is the same: no end of length ⌈m/10⌉ or more.

Outside the claim, the referees' exhaustive runs also found: the end bound holds for every digit at 9 ≤ e ≤ 22
(referee B: all digits; third reader: all digits to e = 21) and for the digits with 4 ∤ x at e = 23 (referee A,
third reader); it fails at e ≤ 8 (long ends exist at e = 7 and 8).
