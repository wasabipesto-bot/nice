# Notes of builder A, round 6 (newest leg first)

## Leg 8 (`R6Split`: D3 `split`, F2 `out_le`, G1 `line_le`): IN PROGRESS (started 16:30 UTC)

**Proposed change (leg 8), D3 `split`:** false as stated when `P.w < 0` or `P.p < 0` (same defect as D4
`axis_le`): the left side carries the axis weights `|coef p c 0|·|x_j| = |p|·x_j` and `|w|·y_i`, the base on the
right is `S·((w + U)(p + V) − wp) = S·(wV + pU + UV)`. With `P.w = −W`, `s ≥ 1` (so `axisEx = boxEx = 0`) and
`W → ∞` the right side tends to `−∞` (outEx, lineEx do not depend on `W`) while the left side is ≥ 0. Proved as
`split'` = the frozen statement plus `(hw0 : (0 : ℝ) ≤ P.w) (hp0 : (0 : ℝ) ≤ P.p)` (both consequences of
`SideOK`).

## Leg 5: DONE (2026-12-23 16:30 UTC)

C1 `master`, C2 `wt_summable` proved with the sketch's exact names and types (headers compared textually against
`R6Layer.lean`: identical). No `sorry`, no `maxHeartbeats` option. No proposed change. `Par`, `SideOK`, `wt` are
imported from `R6LayerDefs` (none defined here).

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R6Master.lean` (imports `R6Zero`, `R6LayerDefs`, `R6Arith`) | 390 | `30fef75fcf578ebf142aa208f8b5f8921912b83de79ace639b092cf303a81a16` | 0 | 26.9 s | 6701 MB |
| `src/R6CheckMaster.lean` | 6 | `bc391fcf689fd1e1a986615a0941b6f94db86e9cb4f9336e79eff77dc0edfd49` | 0 | 4.3 s | 6516 MB |

Axioms of both: `[propext, Classical.choice, Quot.sound]`. Uses builder B's A3 `den_eq` (no other A-lemma).

Exported helpers (names in no sketch): `abs_fun_nonneg`, `summable_prod_gen`, `summable_prod_abs`,
`hasSum_mul_gen`, `avg_hasSum`, `lift_bound` (the numeric core of PG (3)), `window_trim`, `fourier_product`
(HasSum over modes (i, j) of `coef p c i · coef w h j · e(iY + jV)` to `trap w h V · trap p c Y`), `tent_one`,
`master_abstract`, `rho_nonneg`.

Technical note for later legs: applying `Summable.mul_of_nonneg` / `HasSum.mul` directly to lambda terms
timed out at `whnf` (200000 heartbeats) in this Mathlib; going through the generic lemmas above with explicit
function arguments fixes it. A scratch module `R6ScratchA` (under a non-leg name) was used for this diagnosis and
deleted afterwards (source, olean, ilean, log on eventeo; scratch dir on ivory).

Proof route: R from `Lumen.Address.inverse`; window from `Lumen.Address.long`; B1 `lemmaH` with X = x³,
τ = g·u, c₀ = x³/m² − εx²/m on [lo + QT, hi − QT]; B2 `placement`; B3 `vanish` with j′ = n(v) + (x³/g)·C(k,2);
the address/cell arguments rewritten to explicit real quadratics `Vf v`, `Yf v` (cell up to an integer via
`trap_add_int`); T1 product series averaged with the tent weights (`hasSum_sum`); every mode is
`c_ij · tent T 0 (e(phase θ β γ ·))` with θ = Q²(i + jR)x³/m (`ring`), bounded by `lemmaC` with
`reduced_phase` and `den_eq`; mode 0 gives w·p (`tent_one`).


## Leg 3: DONE (2026-12-23 16:15 UTC)

B1 `lemmaH`, B2 `placement`, B3 `vanish` proved with the sketch's exact names and types (headers compared
textually against `R6Layer.lean`: identical). No `sorry`. No proposed change.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R6Zero.lean` (imports `R6Trap`, `Arc`) | 194 | `4fcd03ccca81ecbc83769d737b5a0a5b695273dcf381281ae7e7abbdc9a66720` | 0 | 11.8 s | 6601 MB |
| `src/R6CheckZero.lean` | 7 | `5565cbbac65e194ed867ea2182d6e25475d4bad8e411a3a0aa9528b2c3914d94` | 0 | 4.3 s | 6507 MB |

Axioms of each: `[propext, Classical.choice, Quot.sound]`. Does not import `R6Arith`.

Exported helpers: `affine_near` (an affine map on [a, b] comes within (|z − φ(mid)| − |κ|(b−a)/2)₊ of z),
`trap_half_zero` (|s − i| ≤ r, 2r ≤ 1 − p − c ⇒ trap p c (s − 1/2) = 0).
Proof of B1 follows XII15 Lemma H: i = round(μ/δ), y₀ from `affine_near`, k* in the class A·k ≡ −i (mod Q)
(Bézout from `Int.gcd_eq_gcd_ab`) nearest y₀; ts = c₀ + κk* − δi, n = i·b′ + A·r + A·v.
B3: trap w h V > 0 ⇒ `Inside` with witness round V (from `trap_support` and `harc`), then `Window.forbidden`.

## Leg 1: DONE (2026-12-23 16:08 UTC)

No proposed change to any frozen statement. All seven statements (T1 `trap_hasSum`, T2 `coef_abs_le`,
T3 `coef_summable`, T4 `trap_range`, `trap_support`, T5 `line_integral_lower`, T6 `coef_tails`) proved with the
sketch's exact names and types (headers compared textually against `R6Defs.lean` / `R6Ledger.lean`: identical).
No `sorry`.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R6Trap.lean` (imports `R6Base`, `WeylTop.Basic`) | 626 | `c578252e7fa5062bf98502b30e45c65d4f2fc6f7eb23f5ba4948b70e12a21ff2` | 0 | 14.3 s | 6702 MB |
| `src/R6CheckTrap.lean` | 11 | `464d8916b71a657ad2dcfe5624724e37d1192a400ed294fd35c52253dd8cf3e7` | 0 | 4.2 s | 6498 MB |

Axioms of each of the seven: `[propext, Classical.choice, Quot.sound]`.

Proof routes (deviations from the design's §2.3 list, none affecting statements):
- T1 does NOT use `fourierCoeffOn_of_hasDerivAt`/`has_pointwise_sum_fourier_series_of_summable`. It uses
  Mathlib's `hasSum_one_div_nat_pow_mul_fourier` (k = 2, Bernoulli `B₂`): for n ≠ 0,
  coef·e(ny) = (1/(4π²h n²))·[e(n(y+a)) + e(n(y−a)) − e(n(y+b)) − e(n(y−b))], a = (w−h)/2, b = (w+h)/2, so the
  series is a combination of four `B₂({·})` series; the identity w + Σ/(2h) = trap is a three-region case split
  (`trap_formula`). ℤ-sum obtained from the ℕ-sum by `HasSum.nat_add_neg` + uniqueness, using T3.
- T5: period integral of `trap` = w by splitting [−1/2, 1/2] into five pieces (`trap_period_integral`);
  then ∫U·P = ∫U − ∫U(1−P), shift to [V−1/2, V+1/2], U = 0 off [V−b, V+b], extend to ⌈N(w+h)⌉/N periods of P
  (substitution `integral_comp_mul_add`, `intervalIntegral_add_zsmul_eq`).
- T6: finite telescoping (`tele_sum`) plus a fibre count over `Int.natAbs` (`int_tail`), with `tsum_le_of_sum_le'`
  (no summability needed).
- Continuity of `trap` via `AddCircle.norm_eq` (‖(y : ℝ/ℤ)‖ = |y − round y|).

Public helper lemmas later legs may use (namespace `F12S.R6`): `trap_eq_zero` (trap = 0 when
(w+h)/2 ≤ |y − round y|), `trap_add_int`, `trap_periodic`, `trap_continuous`, `dist_eq_abs`, `trap_mid`,
`coef_neg`, `coef_eq_cos`, `trap_period_integral` (∫_t^{t+1} trap = w), `lin_int`, `natAbs_real`.

Nothing of mine left running on eventeo.

Next for A: leg 3 (`R6Zero`: B1 `lemmaH`, B2 `placement`, B3 `vanish`). Their statements use only `R6Base`
(`trap`, `gN`), `R6Trap` (T4 / `trap_eq_zero`) and `Lumen.Address` (`Window`, `phase`, `shifted`, `M`); nothing from
builder B's `R6Arith` (A1–A9) appears in them, so leg 3 can start without leg 2.

## Leg 1, step 1: R6Base

- `src/R6Base.lean`: 49 lines, sha256 `a49dcf39230b59a3dbbea869c27d9e44bb06988ede36c7356ca689a5988f4234`.
- Compiled on eventeo: exit 0, wall 4.4 s, peak 6503 MB, start 2026-12-23T15:55:57Z.
- Content: `Field69`, `trap`, `coef`, `eN`, `ZN`, `BN`, `eLo`, `eHi`, `rN`, verbatim from `R6Defs.lean`.
- Import reduced from `F12S.Remaining11` to `F12S.Defs` (which imports Mathlib; it defines `Adm`, `gN`, `dN`,
  `Long`, `InTable`, `ElevenU`, `ResidU`, `rowTbl`). `WeylTop.Basic` (`ee`) and `Lumen.Denominator` (`den`) are
  needed only by theorem statements, so they are imported by the leg files, not by `R6Base`.
- Omitted: the sketch's `example (R : Remaining11) : Field69 := R.c12_69` (not a definition; it needs
  `F12S.Remaining11`). It belongs in a check file of a later leg (e.g. `R6Check69`/`R6Final`).
