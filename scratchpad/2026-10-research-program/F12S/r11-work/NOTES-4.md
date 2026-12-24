# Notes of builder 4 (round 11): first actions `l8_majorant`, `l23_row22`; legs L8, L9, L11, L10, L23

## State and next step

(written 2026-12-24 07:01 UTC) Both first actions COMPILED (exit 0, axioms `propext, Classical.choice,
Quot.sound`): `l8_majorant` in `R11C1Mass` (06:44:49 UTC, 4.7 s) and `l23_row22` in `R11C4a` (06:57:12 UTC, 29.6 s;
first compile 06:53). Axioms printed by `R11CheckFA4` (07:00:35 UTC, exit 0). Next: L8 `tri_mass` in `R11C1Mass`
(after `l8_majorant`). Nothing of mine runs on eventeo.

## First actions (06:36 to 07:01 UTC)

- `l8_majorant : (3/2 : ℚ) + (Nat.choose 16 8 : ℚ)/4^8 < 1698/1000` (`decide` for `C(16, 8) = 12870`, then
  `norm_num`). File `src/R11C1Mass.lean`.
- `l23_row22` (file `src/R11C4a.lean`), my Lean form of design A.2, the design's `H`, `S`, `R` exactly:
  `N = 2P : ℕ`, `d = min(5Ec, 4P)/5 : ℚ`, `H = 4*(375P/10000/4) : ℕ`, `S = ⌊.7998P − d/2⌋`, `R = ⌊d/2 − .1501P⌋`
  (floors in ℚ), `J = V = 700`; `D = 2H/P`, `half = (d − 7 − 4H)/2`, `d0 = max 0 (1 − 2/(2P)·half) + 2/P`,
  `span = max (2D) (d0 + D)` (`s7_count` at `v₀ = 2`); conclusion (a) `0 ≤ N(1 − span) − 8 − (2R − 1)` in ℚ and
  (b) `.849·√P·H·S·R < (7/8)(H²/N)(S²R²/N − R·N²/(3.14²V²) − S·N²/(3.14²J²))` in ℝ.
  Proof: (a) reduces to `2R + 18 + 8H ≤ d` (room `.0002P − 18 ≥ 382`); (b) via `l23_core`: from
  `H ≥ .03749P`, `S ≥ .3997P`, `R ≥ .1495P`, `SR ≥ .0748P²` the bracket is `≥ 361300·SRP²/K` (K = 3.14²·700²
  = 4831204) and the claim reduces to `√P > 1384.4`, true as `√P ≥ 1414` (ratio 1.0216).
