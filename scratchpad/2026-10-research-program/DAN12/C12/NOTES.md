# C12 fast check: results (2026-12-04 06:58 UTC)

**SKETCH.md is wrong in two places; the reduction is correct** (re-derived: low end = b-adic digits of c²/m², −c³/m³; high end needs 3m² < b³, 4m³ < b⁴).

1. Lemmas A and B are false through 10⁵. Where c³ mod m is tiny (±8, ±16; e.g. c = b−3), J(c) ≈ b/8 = 0.625 L; K likewise. About 5% of bases have max J ≥ L/2; in 30000–100000, 1388 bases have an a ≠ c pair with J + K ≥ L.
2. The major arcs come from c² and c³ mod m being near p/q, not from c/m. No top c/m is within 1/m of a fraction with denominator ≤ 30.

Median max J/√(b ln b) ≈ 0.9; the maximum grows linearly.

**Built:**
`halfblock.c` (bounded recurrences, fast division diffed against hardware division, overflow proof for b ≤ 10⁶), `exact.py`, `run.sh` (restartable chunks), `validate.py`, `analyze*.py`, `bigcheck.py`.

**Validation (all passed):**
- J: all 64,320 J(c) values match probe.py for b ≤ 400.
- Survivors: the probe's 456 survivors are inside my 30,013 CAND lines in every base ≤ 400 (a lost root would break the inclusion).
- Nice roots ≤ 400: only (10, 6, 9, 1, 1).
- Forced digits: 200 random words (u ≥ 8) plus 79 with a = m match big-integer n², n³ (a bad bound would mismatch).
- Large bases: J and K match __int128/big-integer versions at 8 bases ≤ 99998; extremes 12495, 12504, 2179, 1604 rechecked on real n.

**Coverage:** every base ≤ 100,000 has no nice two-run root except 69. 30,157 CAND lines, the last at b = 99532. Run: 20 min 52 s, M4, 8 threads.

| b | max J/L | max K/L | max (maxJ+maxK)/L | max maxJ/√(b ln b) |
|---|---|---|---|---|
| 10–99 | 0.950 | 0.950 | 1.900 | 0.90 |
| 100–999 | 0.967 | 0.970 | 1.913 | 1.45 |
| 1000–9999 | 0.719 | 0.657 | 1.294 | 4.11 |
| 10⁴–10⁵ | 0.625 | 0.628 | 1.253 | 11.65 |

**Top ten at b ≥ 10⁴:** in both lists every entry is c = b−3 (or a = b−3) at b ≥ 99813, with J/√b ≈ K/√b ≈ 39.5, c²/m ≡ 4/m and c³/m ≡ −8/m. Lists: `analyze.out`.

**Not verified:**
- No second implementation of the pair enumeration above b = 400.
- I briefly wrote two scratch files outside C12/, then deleted them.
