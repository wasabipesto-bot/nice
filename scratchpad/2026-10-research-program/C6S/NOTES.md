# C6S notes (search for conjecture-6 constructive witnesses at k = 11, 14, 15)

Code: `C6S/src/` (copied to eventeo `~/research/c6s/`). Runs on eventeo, `nice -n 15`, at most two processes.

## Compute tally (core-seconds on eventeo, our processes only)

Counted as wall seconds of our single process (an overestimate when eventeo is contended).

| when (UTC) | what | core-s |
|---|---|---|
| 12-15 01:39–01:56 | anneal/coord/inc tests at k = 9, 10, 11 | 1,450 |
| 02:09–02:24 | seed scans k = 10 (201 s), k = 11 (642 s) | 843 |
| 02:25–02:55 | beams k = 11 (seed a 1,015 s; E seed 558 s; seed b 480 s) | 2,053 |
| 03:04–03:47 | k = 11: wide beam from plateau 520, W = 6 probe 480, m = 408 sample scan 93, small-u beams 600, seed c 510, wide-r scans 116 | 2,319 |
| 03:48–04:27 | k = 11 seed d beam 500; analyses 40; k = 13 beam 1,520 | 2,060 |
| 04:28–04:46 | k = 11 W = 40 sparse beam 1,020; verification 5 | 1,025 |
| **total** | | **9,750 (2.7 core-h)** |

## Rule breaches (own)

- 2026-12-15 01:42 UTC: one foreground call (`coord` k = 9 test, `timeout 200`) was issued without raising the tool
  timeout above 120 s; the harness moved it to the background and its stdout went to a file under `/tmp` on ivory
  (small: the command printed only `date` and a log tail). The remote process was bounded by `timeout 200`. From then
  on every call sets the tool timeout explicitly above the remote `timeout`.

## Log

- **Method.** Seeds from the rational family n0 = (a·b^m + r)/d (C6C.3 family, m = (b−2)/5, |r| ≤ 30d², d odd);
  moves n += u·d²·b^i (i ≤ L−3, |u| ≤ b/2), the move of Lumen's sparse corrections, but with the full u range at
  every column. Scoring is exact and incremental (`src/inc.c`: n², n³ updated by the sparse products n·M, n²·M,
  n·M²; digit table updated on changed limbs only; verified against full recomputation at every accepted move in
  the test runs). Search: beam of W states, top C moves per state, visited set (`inc beam`).
- **Failed variants (measured):** simulated annealing with random single moves (`src/anneal.c`) drifts down; the
  improving moves are needles (k = 9: 0 improvements in 200k random moves from the seed at T = 0). Tabu walk with
  forced downhill moves sinks to ≈ 0.68·b (k = 10: 692 after 240 s), because each move adds cross terms d⁴H², d⁶H³.
  Coordinate ascent (best move per column, sweeps) from the seed: k = 10 descents 740–755 (89 descents, 240 s),
  k = 9 descents 371–389 (80 in 30 s, 2 reached 384).
- **Calibration (beam W = 12, C = 4):** k = 9 from 6(b¹⁰³−1)/511 − 182 (D 367): 388 after round 2 (0.5 s), 396 at
  60 s. k = 10 from (1236·b²⁰⁴ − 13378)/23 (D 730): 770 at round 8 (77 s), 771 best. Both verified by
  `src/verify.py` (eventeo `~/research/c6s/wit/`): WITNESS=YES, D = 396 and 771.
- **Seed scan** (`src/scan.c`, exhaustive): k = 10: 20.4M members (d 15–33), max D 736 (C6C.3 sampled max 731);
  k = 11: 24.8M members (d 27–47 odd), max D 1,445 (d = 37, (a, r) = (753, −33325) and (1171, 12420)); the tail
  falls by a factor ≈ 1.3 per unit of D near 1,430.
- **k = 11 beams:** seed (37, 753, −33325), W = 12: 1,459, 1,473, 1,489, 1,501, 1,504, 1,508, 1,510, 1,515 after
  rounds 1–8, then a plateau 1,513–1,516 for 6 more rounds; best **1,516** (above the earlier 1,500, below 1,536).
  The best state's H has 10 monomials in 4 clusters (positions 33–36, 262–265, 287, 348). E seed
  14(b⁴¹⁰−1)/2047 − 267 (D 1,431): plateau 1,489. Seed (37, 1171, 12420), W = 8: 1,513 after 7 rounds.
- eventeo became heavily loaded by other jobs at about 02:50 UTC (load 19; other agents' python3/lake/ends at nice
  10–15); our evaluations slowed from 4 µs to about 20 µs.
- **Later k = 11 runs (all measured):** beam from the plateau with W = 20, FRAC = 0.4: no gain (1,516). Small-u beam
  (|u| ≤ 8, W = 50) from the seed: slow climb to 1,507 in 74 rounds; from the plateau states: random walk 1,512–1,519,
  best **1,521** (round 22; `results/k11_best1521.hex`, `verify.py`: in I_b, D = 1,521, WITNESS=NO). Seed c
  (45, 1969, 48268; D 1,435): 1,502 (+67). Seed d (37, 753, r = 8583218831, wide r; D 1,445): 1,508 (+63) after 7
  rounds. W = 6, FRAC = 0.5 from (37, 1420, −19247; D 1,441): 1,502 (+61). W = 40, C = 2, FRAC = 0.3 (same cost per
  round as W = 12): 1,510, plateau ≈ 1,500, i.e. a wider sparser beam is worse.
- **Seed supply:** m = 408 (two-digit a), 1.97M sampled: same distribution as m = 409 (mean 1,244 vs 1,253, P(D ≥ 1,430)
  3.6e-6 vs 5.9e-6). Fixed best (d, a) = (37, 753) with r uniform in ±2³³: mean 1,318, P(≥ 1,440) = 1e-4, but the
  maximum over 4.3M samples is 1,445, the same as the exhaustive narrow-r maximum: the seed value is capped near 1,445
  by the square (816–818 distinct, essentially perfect) and the cube (954–966 distinct, overlap 325–349).
- **Where the loss is** (best plateau state, D 1,516): square 787 distinct (31 lost to the corrections), cube 997,
  overlap 268; cube new values 729. Seeds: square 816–818, cube new 614–629. A witness needs cube-new ≈ 736+ with the
  square intact. Mechanism of the plateau: a move at column i rewrites about 17 digits in its five linear windows
  (i, i+m in n²; i, i+m, i+2m in n³) but also about 7 digits per existing H-cluster per region through the cross
  terms 2d⁴uH, 3d³QuH, d⁶(…): with four clusters of 4-digit coefficients, ~100 digits per move, which no choice of u
  repays.
- **k = 13 trend measurement** (C6C.3 seed (71, 1274, −110970), D 5,611; beam W = 8, C = 4, |u| ≤ 128 only, 1,520 s):
  5,628, 5,649, 5,667, 5,689, 5,710, 5,735, 5,749, 5,771, 5,785, 5,798, 5,809, …, plateau 5,801–5,814 after 16
  rounds; best 5,814 = 0.710·b (target 6,144).
- **Trend (plateau/b of this method):** k = 9: 0.773 (396), k = 10: 0.753 (771), k = 11: 0.743 (1,521), k = 13: 0.710
  (restricted u). Gain over the seed per b: 0.057, 0.039, 0.037, 0.025. The plateau falls with k; at k = 14, 15 (need
  0.75, earlier best 0.687, 0.678) the method would end near 0.70–0.71, far short; not run there.
- **Compute assessment (why no `SCALE.md`):** the data do not show a compute path. Plateau ≈ seed + 65–75 for W = 12
  (≈ seed + 60 for W = 6; W = 40 sparse no better; long plateau walks add ≤ 5). A witness would need a seed near
  1,461–1,466, but the seed value is capped near 1,445 in this family (25M exhaustive, 4.3M wide-r, 2M two-digit-a);
  the family-wide tail, extrapolated quadratically in log P, would put 1,461 at P ≈ 1e-10.5, but the per-(d, a) samples
  show a cap rather than that tail. More cluster hours on this method are not expected to produce a witness; a new
  construction is needed (a cube with structured, square-avoiding digits at composite 2¹¹ − 1).
- Nothing of ours runs on eventeo or ivory (checked 04:46 UTC; the c6t process seen on eventeo is another agent's).
