# Notes of builder 4 (round 11): first actions `l8_majorant`, `l23_row22`; legs L8, L9, L11, L10, L23

## State and next step

(written 2026-12-24 07:25 UTC) **L8 DONE** (`tri_mass`, frozen statement verbatim): `src/R11C1Mass.lean`
(compiled 07:19:54 UTC, exit 0, 9.8 s, 6,634 MB), check `src/R11CheckL8.lean` (07:23:54 UTC, exit 0; axioms of
`l8_majorant` and `tri_mass`: `propext, Classical.choice, Quot.sound`); no `sorry`. First actions compiled (below).
Next: L9 `count2P` in `R11C1Count`. Nothing of mine runs on eventeo.

## L8 C1m `tri_mass` (07:01 to 07:25 UTC): DONE

- Imports `R11Defs`, `R10X6LemR` (for `x6_conv`, `x6_cardIco`). One warning (`if_pos` deprecated).
- Route: Fejér via `x6_conv` (`l8_fejer`); one parity class of `ξ` mod `2P` as the image of `k ↦ 2k + e%2`
  (`l8_parset`), `Σ_ξ e(ξm/2P) = 0` for `0 < |m| < P` (`l8_par_sum`, geometric sum); `l8_mass0` (`P·T`),
  `l8_twist` (zero); perturbed: `G_{2D} = G_D(1 + u)` (`l8_G_double`), transform `|G_D|²(|1+u|² − 1/2)`
  (`l8_pert_eq`), envelope ported from `contrib/lumen/eight-bridge/Pair.lean` (`envelope`, as `l8_envelope`
  with `y = 4x`), the majorant as `Σ_{k<17} c_k u^k ū^8` (`l8_c`, `l8_poly`), harmonics vanish as `9D ≤ P`
  (`l8_Bsum`), constant `c_8 = 3/2 + 12870/65536` bounded through `l8_majorant` (cast to ℝ).
- The `e(t)` lemmas are re-proved under `l8_` (copies of round 10's `x2_eX_*`, `o3_eX_nat_mul`), to keep the
  imports small.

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
