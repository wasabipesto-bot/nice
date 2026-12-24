# Notes of builder 4 (round 11): first actions `l8_majorant`, `l23_row22`; legs L8, L9, L11, L10, L23

## State and next step

(written 2026-12-24 08:31 UTC) **All my legs are DONE: L8, L9, L11, L10, L23** (and both first actions). Each
theorem has the frozen name and statement token for token (checked by a script against
`sketch/round11/R11Layer.lean`, `R11Eight.lean`), each `R11Check<Leg>` file restates the frozen type in an
`example` closed by the theorem, compiles with exit 0 and prints `propext, Classical.choice, Quot.sound`; no
`sorry` or forbidden word; the oleans exist in `~/research/f12s-r6/build/`. Sources on ivory and eventeo are
identical (sha256: `r11-work/sha-builder4-ivory.txt`, `sha-builder4-eventeo.txt`). L27 is not mine yet: hand back.
Nothing of mine runs on eventeo.

| leg | module(s) | lines | last compile (UTC) | wall | check file |
|---|---|---:|---|---:|---|
| first actions | `R11C1Mass` (`l8_majorant`), `R11C4a` (`l23_row22`) | — | 06:44:49, 06:53 (first) | 4.7 s, 30 s | `R11CheckFA4` (08:30:00) |
| L8 C1m `tri_mass` | `R11C1Mass` | 451 | 07:19:54 | 9.8 s | `R11CheckL8` (07:23:54) |
| L9 C1 `count2P` | `R11C1Count` | 667 | 07:47:53 | 8.5 s | `R11CheckL9` (07:50:19) |
| L11 C3 `arc_hit` | `R11C3Arc` | 268 | 08:01:46 | 43.2 s | `R11CheckL11` (08:03:34) |
| L10 C2 `overlap9` | `R11C2Over` | 290 | 08:08:50 | 11.3 s | `R11CheckL10` (08:09:05) |
| L23 C4 `count_hit` | `R11C4a` (379), `R11C4b` (306), `R11C4Hit` (253) | 938 | 08:18:48, 08:24:48, 08:29:17 | 28.5, 27.6, 40.5 s | `R11CheckL23` (08:29:31) |

## L23 C4 `count_hit` (08:10 to 08:31 UTC): DONE

- `R11C4a` (imports `R11Defs`): `l23_core`, `l23_row22` (first action), `l23_cube9` (`ν³ = 9r³ ⇒ r = 0`, descent),
  `l23_sep26` (`J = V = 55`: `54³ + 9·55³ < P`), `l23_sep22` (`J = V = 700`: `0 < ν² + νr + r² ≤ 3·700² < P`),
  `l23_prog` (a progression comes within `max(β, (Mod − βL)/2)` of `Mod·ℤ`), `l23_k0` (EB §4's choice of `k₀`, `C₀`,
  in integers: `2|δ₀| ≤ max(2|4Pv₀|, 16P² − |4Pv₀|·Lk) + 8P|v₀|`).
- `R11C4b` (imports `R11C4a`, `R11C1Count`, `R11C2Over`, `R11C3Arc`): `l23_main`, the count for given widths:
  C1 + C2 give a positive weighted count; a term of positive weight lies in the supports; the arc (integer
  ceilings `c1`, `c2`, centre `z₀ = σ + 4 + c2 + R − 1`) and `l23_lift` give the hypotheses of C3; the collision
  is in both windows. `set_option maxHeartbeats 1000000 in` on `l23_main`.
- `R11C4Hit`: rows `(2, 2)` (perturbed, `H = 4⌊⌊.0375P⌋/4⌋`, `R = ⌊dP/2 − .1501P⌋`, closure `l23_core`) and
  `(2, 6)` (ordinary, `H = 4⌊⌊.04P⌋/4⌋`, `R = ⌊.41P⌋`, closure `l23_core26`), `S = ⌊.7998P − dP/2⌋`, all as in
  `consumer_check.py`; `set_option maxHeartbeats 2000000 in` on `count_hit`.
- The arc-room inequality is proved in the integer form that the proof uses (ceilings of `δ±/(4P)`), not via
  `l23_row22` (a) literally; the analytic closure (b) is `l23_core` itself.

## L10 C2 `overlap9` (08:04 to 08:10 UTC): DONE

- Imports `R11Defs`, `R10E4Mass` (`e4_normK`, `e4_w3_eq`, and the `x6_*` tools). Model: round 10's `e4_mass`.
- New: `l10_sin3` (`sin(πt) ≥ 3.14t` for `0 < t ≤ .001`, from `Real.sin_gt_sub_cube` and `3.1415 < π < 3.15`),
  `l10_Dbound`/`l10_Kbound` (the transform bound with `3.14` when `W ≤ |ν(ξ)|`, `1000W ≤ M`), `l10_reidx`
  (reindexing by a unit). Separation: `ν(−rs) + ρs ≡ 0 (mod 2P)` so `|ν| = |ρs − 2kP| ≥ V`.

## L11 C3 `arc_hit` (07:51 to 08:04 UTC): DONE

- Imports `R11Defs`, `R10E4Dig` (`e4_sqgen_hi`, `e4_sqgen_lo`, `e4_cube_eq`, `e4_divmod` used as they are).
- `l11_sq_hi`/`l11_sq_lo`: the square formula with the explicit `arcC`, `arcRho`, `arcSig`; `l11_cubeG`: the cube
  digit as `((8P+1)(G mod 64P³))/64P³`; `l11_round`: the arc condition alone bounds the remainder and so forces
  `0 ≤ r₀ < 64P³` (no edge residue lost); `l11_hit`: the phase identity (the contributor's `phase` of
  `Pair.lean`, step 2, by `linear_combination`).

## L9 C1 `count2P` (07:25 to 07:51 UTC): DONE

- File `R11C1Count` imports `R11C1Mass` (and through it `R10X6LemR`). Route: round 10's generic `ZMod M` tools
  (`x6_core`, `x6_inv`, `x6_swap`, `x6_Wexp`, `x6_S2form`, `x6_l1`, `x6_cond`, `x6_sum_tri`) at `M = 2P`;
  new: `l9_gauss` (complete sum by differencing; `2uAd = 0` iff `d ∈ {0, P}`, `l9_Lzero`; value `2√P` on the
  parity class of `u`, `0` off it), `l9_S1gen`/`l9_S1` (with `tri_mass`), the frequency `u = P` (`l9_chiQ`,
  `l9_transP`, `l9_GP`), `l9_S2` (round 10's `x6_S2` with `s` a unit: `l9_reidx`; `s` invertible mod `2P` by
  `ZMod.intCast_mul_inv_eq_one`), `l9_mass` (`κ·H²`), `l9_per` (`triPer = x6_W`).
- Warnings only (deprecated `if_pos`/`if_neg`/`push_neg`, unused simp args).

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
