# Design round 8: working notes

## Probes (ours, advisory; eventeo `~/research/f12s-design8-probe/`, `nice -n 10`, one process, timeout ≤ 290 s)

`ends.py` (this folder; copied there): first collision on each end of a digit by the window formulas of
nine-bridge §4 / XII5 Lemma 1 (cube label at k, square label at p), growing the window from length 6; positions
below 6 are skipped, so a reported length is an upper bound and "None" means no collision found up to the limit.
Advisory only: not a proof that an end is long.

| when (UTC) | base | digit | result |
|---|---|---|---|
| 18:07 | m = 9·2^21 = 18,874,368 | m−3 | high None, low None up to ⌈m/10⌉ = 1,887,437 (both ends possibly long) |
| 18:07 | same | 2, m−2, 3, m/3+3, 2m/3−3 | collisions at 7…545,293 (short) |
| 18:16 | m = 3·2^23, 3·2^24, 3·2^25 | the two g = 3 class digits 3w (3w³ ≡ ±1 mod 2^i), 2, m−2, m/2±2 | all short except at 3·2^25: x = 42,020,583, low end None up to ⌈m/10⌉ = 10,066,330 |

`unitprobe.py` (18:10–18:15): builder D's `gen69.row` at M = 10⁹ for units (g = d = 1, Q, t = Q|Z|³): μ > 0 with one
survivor (the true line (1, −Z²)) for |Z| = 1, Q ≤ 48 and |Z| = 2, Q ≤ 20; μ ≤ 0 or far test failing for |Z| = 1,
Q ≥ 64 and |Z| = 2, Q ≥ 32. So the unit ordinary shifts (h ≤ 100, resp. 64) above 10⁹ are NOT covered by PG-type
rows: no non-circular derivation of `c12_62` this way.

Count of `off` terms of `c12_67` (ivory, 1 s): from `contrib-checks/pr98/A/off16M.out` (2,666 triples):
Σ φ(r) = 144,945, × 8,192 = 1,187,389,440 terms (Σ r = 239,083).

## Compiles (`~/research/f12s-design8/`, fresh `cp -a` of `f12s-r6` under the lock 18:20:23–18:20:50 UTC)

| file | lines | exit | UTC (inside the lock) | wall | peak | sorry |
|---|---:|---:|---|---:|---:|---:|
| R8Defs | 165 | 0 | 18:23:08–18:23:13 | 4.9 s | 6,533 MB | 0 |
| R8Layer | 148 | 0 | 18:23:30–18:23:35 | 4.9 s | 6,522 MB | 12 |
| R8NB | 41 | 0 | 18:23:50–18:23:55 | 4.3 s | 6,512 MB | 2 |
| R8SDefs (1st) | — | 1 | 18:28:01 | — | — | `Nice` needs `open Niceness`; fixed |
| R8SDefs | 132 | 0 | 18:28:19–18:28:24 | 5.2 s | 6,538 MB | 0 |
| R8S | 131 | 0 | 18:29:42–18:29:47 | 4.7 s | 6,524 MB | 9 |
| R8Probe | 10 | 0 | 18:29:54–18:29:59 | 4.3 s | 6,576 MB | 0 |

(An earlier R8Defs compile at 18:21:09 exited 0 before two edits: the `lines` and the `loss` constraint.)

## Reading log

Full: PROOF.md of ternary-ends, nine-bridge, two-lifts, heavy-seven, unit-residuals; divisor-ranks §§1–2 and §5.3;
NOTES of dyadic-row, seven-row, unit-pairs; (round 7: phase-box, nonunit-box, box-descent, spaced-lifts, unit-list,
progression-grid). Part: DESIGN-LAYER-I §§3.1, 3.3, 4.1–4.3; `sketch/layerI/Row55s.lean` (all, 58 lines);
NOTES-D (measurements); r7 NOTES-B (retest time); pr144 CHECK-A (verdict); EXPERIMENTS C12.60, C12.62, C12.66–68.
Not read: three-dyadic, nine-dyadic, four-bridge, eight-bridge, unit-arcs (C12.60), XII5, XII8, XII13–XII16, the
computations' programs.
