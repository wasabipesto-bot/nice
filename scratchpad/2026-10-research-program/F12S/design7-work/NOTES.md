# Design round 7: working notes (newest first)

## Probes on eventeo (`~/research/f12s-design7/probe/`, ours, advisory only; Lean re-checks every number)

All runs `nice -n 10`, one process, `timeout` ≤ 290 s, between 17:22 and 17:33 UTC (`date -u` in each call).

1. `probe.py` / `probe44*.py`: builder D's `gen69.py` (exact integer arithmetic, the checker's own operations) with
   `M = 10⁹` in `Z₀`, `S`, `b₀`, elimination, and `SideOK` re-evaluated at `16·10⁶`. Output `out1e9.txt`,
   `out44*.txt`. Every row passes (`side16`, μ > 0, `out_ok`, no survivor):
   | (g,d,Q,t) | (w/g·10⁴, p·10⁴, c·10⁴) | μ | maxcap | survivors |
   |---|---|---:|---:|---|
   | (3,3,1,6) | (850, 2500, 1250) | .007584 | 616 | none |
   | (4,4,1,6) | (650, 760, 560) | .001777 | 2168 | none (far test: μ vs 10/(3π³c·33²) ≈ .001766, margin 0.6 %) |
   | (4,8,1,6) | (850, 1200, 300) | .003863 | 1493 | none |
   | (9,9,4,3) | (650, 1600, 400) | .005767 | 304 | none |
   | (9,27,4,3) | (850, 1600, 400) | .048588 | 9 | none |
   At `M = 16·10⁶` the PG formula for `f` is negative for these small t with the choices of `choices.txt` (that is why
   they are residual there).
2. `leaf0*.py`: our copy of builder C's `leafprobe.py` covering λ ∈ [0, ⌊MS/10⁹⌋]: h = 3 one leaf per case (j ≤ 9);
   h = 4 does not finish in 100 s (the bisection does not terminate near λ = 0). Expected: as λ → 0 the drift z³Kλ
   vanishes for every j ≤ 50,000, and PG's error bounds use 1/M, not λ. **PG §5 does not extend above 10⁹ by more
   leaves**; replaced by retests at 10⁹ (3).
3. `line9.py`, `line9s.py`, `line9t.py` (floating point, Line4.OK's formula): at `M = 10⁹`, PG §4's own parameters
   kill r = 2 on (4,4,3,6), (4,8,3,6), (4,8,4,8) (cost ≈ .006–.007 against lower ≈ .037–.044) and r = 3…cap; r = 1
   survives with them (lower < 0) but is killed with other parameters: (4,4,3,6) (980, 6600, 100) margin .00397
   (cost .04803, lower .05200); (4,8,3,6) (975, 6500, 100) margin .01008; (4,8,4,8) (975, 7000, 400) margin .06469.
   At `16·10⁶` all r = 1, 2 survive (as PG §4 says).

## Compiles (`~/research/f12s-design7/compile.sh`, copy of `f12s-r6` made 17:21:48 UTC under the lock)

| file | lines | exit | UTC (inside the lock) | wall | peak | sorry decls |
|---|---:|---:|---|---:|---:|---:|
| R7Defs (1st) | — | 1 | 17:37 | — | — | dot notation on `F12S.R6.Row` for `F12S.R7.Row.*` names: fixed by writing `Row.OKM M r s` |
| R7Defs | 175 | 0 | 17:38:52–17:38:57 | 5.0 s | 6,525 MB | 0 |
| R7Layer | 98 | 0 | ≈17:40:08–17:40:13 | 4.6 s | 6,511 MB | 6 |
| R7Final | 51 | 0 | 17:41:21–17:41:25 | 4.2 s | 6,504 MB | 2 |
| R7Probe | 20 | 0 | 17:41:30–17:41:34 | 4.3 s | 6,579 MB | 0 |

`Iff.rfl` for `Row.OKM 16000000 r s ↔ r.OK s` was not tried: `((16000000 : ℕ) : ℝ)` vs the real literal is not a
cheap defeq; made a builder statement (B0).

## Reading log

Full: PROOF.md of phase-box, nonunit-box, box-descent, spaced-lifts, unit-list, progression-grid; DESIGN-ROUND6,
BRIEF-LEG6 (with updates to 17:39), conj12s README, Remaining11.lean, Lumen/DigitInputs.lean, R6Base, R6LayerDefs,
R6LedgerDefs, sketch R6Ledger, gen69.py, genlines.py, leafprobe.py, NOTES-A, NOTES-B. Part: NOTES-C (leg 13 part),
R6Row / R6Line / R6Check69Sound* (statements only), EXPERIMENTS C12.66–C12.69, C12.72; pr96/98/100 CHECK-A (grep).
