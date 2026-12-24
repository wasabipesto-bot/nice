# Design round 10: working notes
- eventeo `~/research/f12s-design10/` (wrapper as round 9: lock, nice -n 19, inner timeout 120; LEAN_PATH read-only
  on f12s-r6/build and f12s-layeri/build). Compiles 00:57–00:59 UTC: R10Defs, R10Layer, R10Four, R10Probe, exit 0.
- Probes: `fb_numbers.py` (floating, 00:51 UTC; FB's scalar inequalities at P = 4,000,037, 10⁷, 10⁹: all hold,
  tightest the odd median .3556 < .357); `probe10.py` (exact, 01:00 UTC): X0 0 failures in 360,000 instances;
  X6 worst ratio .458 over 400 instances; F3 length count least slack 11 over P ∈ [4·10⁶, 4.2·10⁶).
- c12_64's DP cost (unit-list §2): heights from S − b₀ ≈ .005 to t with Mt⁴ > 2J ≈ .063 at 1.03 steps: ≈ 86;
  ≤ 128 distinct suffixes per height; a DP of ≈ 257² = 6.6·10⁴ steps each: ≈ 7·10⁸ steps for one shared table,
  ≈ 3·10⁴ kernel h at 160 µs (r6 NOTES-D). Rank-three alternative at M = 16·10⁶ (probe `ul16.py`, eventeo design9
  probe dir): W5 = 23,418 ppm against an origin of 11,667: impossible, so the DP is essential.
