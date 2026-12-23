# Notes of builder A, round 6 (newest leg first)

## FOR THE ASSEMBLY (2026-12-23 18:29 UTC): `R6Ledger.lean`

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R6Ledger.lean` (imports `R6Final`, `R6LinesCover`, `R6Leaves69`) | 43 | `96ee942087572a067c5075666f1f50c0e72e23baa51c812aea8706a3dc1664a8` | 0 | 4.3 s | 6549 MB |
| `src/R6CheckLedger.lean` | 9 | `83a1475ed5e225abec6cdb10f699ea64a258592d545938626cd62477b9645d8e` | 0 | 4.3 s | 6539 MB |

Axioms of `ledger69_of_parts`, `c12_69_of_parts`: `[propext, Classical.choice, Quot.sound]`. Shape as builder E's
`R7Ledger` (encoded rows `rs : List C69.Row69` with `pp`, decoded by `C69.decode`; `rowsOf69 pp rs` =
`rs.map fun r => (C69.decode pp r, r.surv)`; named `rowsOf69` so as not to clash with `F12S.R7.rowsOf`).

    c12_69_of_parts (pp) (rs) (hrows_ok : ∀ e ∈ rowsOf69 pp rs, e.1.OK e.2) (hcomplete : Complete (rowsOf69 pp rs))
      (hrs : rs.map LC.survData = LC.survData69) : Field69

Used as they exist: `lines_ok := L4.lines69_ok` (builder B), `cover := cover69` (builder C, `R6Leaves69`),
`lines_cover := LC.lines_cover_of_survData pp rs hrs` (builder B, `R6LinesCover`). Still to be discharged, at M3,
with `pp := pp69`, `rs := rows69`:
- `hrows_ok`: builder D — `row_ok_of_check` (N4 `classes` soundness by builder C, N5 `budget` by B (`pp69` check,
  tail) and D (part a), assembled by D) applied to the 199 kernel-checked rows of leg 12.
- `hcomplete`: `Complete (rowsOf69 pp69 rows69)` by `decide +kernel` over the generated list (builder D's leg 12,
  or a Boolean checker + soundness if `decide` on the decoded rows is too slow).
- `hrs`: builder B's one line `rows69.map LC.survData = LC.survData69` (`rfl`/`decide +kernel`).
Then M3 is `c12_69_of_parts pp69 rows69 hrows_ok hcomplete hrs`.

## FOR BUILDER B (2026-12-23 17:44 UTC; guard `1 ≤ e.1.cap D →` added 17:50 UTC by the director's decision): the exact Lean text of `Ledger69'` (in `src/R6Final.lean`, namespace `F12S.R6`)

```lean
/-- the ledger: what the evaluator and the generator must deliver (the frozen four fields plus `lines_cover`) -/
structure Ledger69' (rows : List (Row × List (ℕ × ℤ))) (lines : List Line4) (leaves : List Leaf) : Prop where
  rows_ok : ∀ e ∈ rows, e.1.OK e.2
  complete : Complete rows
  lines_ok : ∀ l ∈ lines, l.OK
  cover : Cover leaves
  lines_cover : ∀ e ∈ rows, ∀ D ∈ e.2, 1 ≤ e.1.cap D → ∃ N : ℕ, 1 ≤ N ∧ D = (1, -(N : ℤ)) ∧ ∀ r : ℕ, 1 ≤ r → r ≤ e.1.cap D →
    (∃ l ∈ lines, l.g = e.1.g ∧ l.d = e.1.d ∧ l.Q = e.1.Q ∧ l.t = e.1.t ∧ l.N = N ∧ l.r = r) ∨
    (e.1.g = 4 ∧ (e.1.Q = 3 ∨ e.1.Q = 4) ∧ e.1.t = 2 * e.1.Q ∧ N = 1 ∧ r ≤ 2) ∨
    (e.1.g = 4 ∧ e.1.d = 4 ∧ e.1.Q = 4 ∧ e.1.t = 8)
```

`lines_cover` is about the lists only (naturals, integers, list membership): no real number, nothing about m or x.
`rN ≥ 1` is NOT asked of the data: J3 gets `1 ≤ rN Z R 1 (−N)` from `rN_pos` (`R6Split`, Z > 0).

**Third disjunct (A8) — a finding, not a weakening:** the input (g, d, Q, t) = (4, 4, 4, 8) is in `InTable`
(row (4,4): step 2, bound 10 at Q = 4), outside the eleven, the residuals and the divisibility exclusion, so
`Complete` demands a row for it; its direction (1, −1) satisfies L³t² = g·N³·Q² (64 = 64), so `Row.elim` must list
it as a survivor (in the generated data with cap 6: r = 1, 2 are diagonal pairs, r = 3–6 fall under this disjunct). PG §4 does NOT retest it: it excludes the whole input by parity (A8 `no_4_4_4_8`), and
the §5 diagonal handles only r ≤ 2. Without the third disjunct, `lines_cover` would fail on the generated data for
r = 3, 4 of that row. J3 discharges the disjunct with A8.

**Check against the written proof (PG §§3–5):**
1. Every survivor has the form (1, −N): PG §3 "we need n = −N and exact equality", §4 "We have L = 1 in every
   case" (table: N = 3 for (3,3,1,9), N = 1 otherwise), so `D = (1, −N)` with `N ≥ 1`.
2. The retests are exactly the pairs (survivor, 1 ≤ r ≤ cap) except r ≤ 2 on the g = 4 diagonals (§4 table caps
   3, 9, 9, 4, 2, 1 = 28 pairs; "remaining r = 1, 2" on (4,4,3,6), (4,8,3,6), (4,8,4,8) = 6; 28 − 6 = 22 retests,
   as the design counts); those six are the second disjunct (g = 4, Q ∈ {3, 4}, t = 2Q, N = 1, r ≤ 2), which
   is the hypothesis set of I1 `diag_h` (u = ±2Q, r(1, −1) ≤ 2).
3. The input (4,4,4,8) is not in the §4 table because §4's first paragraph excludes it (A8): third disjunct.

## FLAG (2026-12-23 17:05 UTC), for leg 15: J3 `c12_69_of_ledger` is NOT provable from `Ledger69` as frozen

`Ledger69 rows lines leaves` never links `lines` to the rows' survivors: `lines_ok` only says every listed `Line4`
is OK. With `lines = []` the ledger holds whenever the rows and leaves do, and nothing then excludes a survivor
`D ∈ e.2` with `r ≤ cap D` (row_sound's conclusion); §4 (H1 + `Line4.OK`) can only be applied to a `Line4` that
exists. Also nothing says a survivor has the form `(1, −N)` (the only form `Line4`/H1 handle), nor that the
survivors left after §4 are exactly the §5 diagonal inputs (g = 4, Q ∈ {3, 4}, t = 2Q, N = 1, r ≤ 2) that `diag_h`
needs. Proposed added field (name `lines_cover`, decidable over the generated lists):

    ∀ e ∈ rows, ∀ D ∈ e.2, ∃ N : ℕ, D = (1, -(N : ℤ)) ∧ ∀ r, 1 ≤ r → r ≤ e.1.cap D →
      (∃ l ∈ lines, l.g = e.1.g ∧ l.d = e.1.d ∧ l.Q = e.1.Q ∧ l.t = e.1.t ∧ l.N = N ∧ l.r = r) ∨
      (e.1.g = 4 ∧ (e.1.Q = 3 ∨ e.1.Q = 4) ∧ e.1.t = 2 * e.1.Q ∧ N = 1 ∧ r ≤ 2)

(to be adjusted to the exact §5 hand-over of builder C's `cover_sound`). Until decided, leg 15 proves J3 as
`c12_69_of_ledger'` from `Ledger69'` = `Ledger69` plus this field.

## Leg 15 (`R6Final`: J3): DONE (2026-12-23 18:27 UTC)

`c12_69_of_ledger' : Ledger69' rows lines leaves → Field69`, for arbitrary lists, with NO other hypothesis
(`#check` in `R6CheckFinal`). The frozen `Ledger69` / `c12_69_of_ledger` are deliberately not defined (the frozen
ledger is too weak, see the FLAG below); `Ledger69'` = the four frozen fields + `lines_cover` (text in the block FOR
BUILDER B above, with the director's guard `1 ≤ e.1.cap D`).

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R6Final.lean` (imports `R6Row`, `R6Line`, `R6DiagSound`) | 727 | `b0a83e7846bc352aa657456cfdd6d5c579dbdd7c3c127263703426990949b9bc` | 0 | 15.3 s | 6730 MB |
| `src/R6CheckFinal.lean` | 10 | `dbd1b9b66613fc44b98f4a6703c29291e7b4b232e2e0205ad4b261c121f607a6` | 0 | 4.4 s | 6530 MB |

Axioms of `c12_69_of_ledger'`, `line_contra`, `diag_contra`, `diag_case`: `[propext, Classical.choice, Quot.sound]`.
Uses builder C's `leaf_sound` from `R6DiagSound` (olean built 17:27 UTC, its check file prints the standard
axioms; `NOTES-C.md` did not yet say DONE when I imported it), `diag_h`, `cover_sound`, `mem_cases69`; builder B's
A1 `step_dvd`, A8 `no_4_4_4_8`, A4/A7 via `row_sound'`.

Route of J3: InTable ⇒ `rowTbl` is `some` ⇒ A1 gives the divisibility side condition of `Complete` ⇒ a row `e`;
`row_sound'` ⇒ R and a survivor D with `1 ≤ r(D) ≤ cap D` (`rN_pos`); `lines_cover` ⇒ D = (1, −N), N ≥ 1, and
(a) a retest `l` ⇒ `line_contra` (H1 `fixed_line'` against `Line4.OK`: sums to 64/4096 plus tails, `line_series_le`,
`ex_tail_le`, `U_le`), or (b) the diagonal ⇒ `diag_contra` (`diag_h` ⇒ h ∈ {3, 9} / 4; `diag_case` proves the digit's
data pass `caseOK`, i.e. the case is in `cases69`; λ = 1/m ∈ [lo0, S]/(MS); `cover_sound` gives a checked leaf for
ε = ±1; `leaf_sound` contradicts both branches of `Long`), or (c) (4,4,4,8) ⇒ A8.

**The (4,4,4,8) disjunct:** PG §4, first paragraph: "At g=d=4, Q=4,t=8 is impossible. Indeed 4|m and 8|X force m/4
odd by d=4, whereas C is even. Dividing (1) by 4 then gives A even, a contradiction." In Lean the case is closed
in `c12_69_of_ledger'` (third `rcases` branch) by builder B's A8 `no_4_4_4_8` (R6Arith); it is not an assumption.

**Caps in the data vs the design's count:** the design copied PG §4's table, which lists only the inputs that
reach §4 (caps 3, 9, 9, 4, 2, 1 for (3,3,1,9), (4,4,3,6), (4,8,3,6), (4,8,4,8), (4,4,6,12), (4,8,6,12)); the data
also carry the row (4,4,4,8) (cap 6), which PG discards before its table by A8, and builder D's generator recomputes
the caps (design deviation 2), so the data's caps 3, 9, 6, 2, 9, 4, 1 are PG's table plus that row with recomputed
values; the 34 pairs = 22 retests + 8 diagonal pairs (r ≤ 2 on four g = 4 rows) + 4 parity pairs.

Exported helpers: `sum_Icc_shift_nat`, `inv_pow4_tail`, `line_term_le`, `line_series_le`, `ex_tail_le`,
`tsum_split_y`, `tsum_wt_right`, `tsum_wt_left`, `ex_summable`, `sqrt4096`, `line_contra`, `gcd_cong_one`,
`caseOK_intro`, `diag_y_odd`, `diag_yh`, `diag_pos`, `diag_case`, `diag_contra`. Technical: the closing step of
`line_contra` follows builder E's recipe (`set` the finite quantities, `clear_value`, `lt_irrefl`) because
`linarith`/`trans` on the unexpanded sums hits the recursion limit.


## Leg 11 (`R6Line`: H1): DONE (2026-12-23 17:37 UTC)

**Proposed change (leg 11), H1 `fixed_line`:** not provable as frozen; proved as `fixed_line'` = frozen statement
plus `(hu : u ≠ 0) (hN : 1 ≤ l.N) (hbS : (l.b₀ : ℝ) < l.S)` (header checked by script). Reasons:
- `u ≠ 0`: `e ∣ e₊` (A2 `e_bounds`, needed for `Z ≥ M/e₊` in the off-line bound) assumes it; `t = 0` is not excluded.
- `1 ≤ N`: the second lower bound is T5 for the line `n = −N`, which needs `n ≠ 0`; with N = 0 the frozen
  `lower2` becomes `w` (division by 0) and is not implied.
- `b₀ < S` (i.e. `s > 0`): on the line the cost `ρ ≤ S + [α − s]₊` is charged as `S + α`, which needs `s ≥ 0`;
  `Line4.OK` contains `l.b₀ < l.S`, so the checker already tests it.
All three are available where H1 is used (J3: `u ≠ 0` from `Field69`, `N ≥ 1` from a box survivor, `b₀ < S` from
`Line4.OK`).

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R6Line.lean` (imports `R6Split`, `R6LedgerDefs`) | 738 | `1d36cbb2e1910be414aab5e5da2f41238b82b4349cd802e9ea9565474b448d81` | 0 | 36.8 s | 6753 MB |
| `src/R6CheckFixedLine.lean` | 7 | `b0b89088722332cc1384492429545557507a39d814bb736455d8b27b10e48547` | 0 | 4.2 s | 6520 MB |

(Check file named `R6CheckFixedLine`: `R6CheckLine` is builder B's checker module.) Axioms of `fixed_line'` and
`master_gen`: `[propext, Classical.choice, Quot.sound]`.

Proof: `master_gen` = the body of C1 for a GIVEN `R` (copied from `R6Master`, which is not modified), exposing
`HasSum F 0` for the tent-averaged modes and `‖F_ij‖ ≤ wt·ρ`. Lower bound 1: `master_abstract`, then per mode
ρ ≤ S + [α − s]₊; on the line `k(1, −N)` α = √(gcd(|k|, r)/r) exactly (`on_alpha`, A6) and the line part sums to
`2Σ_k …` (`line_B2_sum`); off the line A5 gives α ≤ √(e₊r|j|/M) + √(e₊rN|i|/M) (`off_alpha`). Lower bound 2: the
modes with `j + N·i = 0` sum to `∫₀¹ U(V + u)·P(Y + Nu) du` (`line_hasSum`: T1 product series integrated termwise by
`intervalIntegral.hasSum_integral_of_dominated_convergence`, `∫₀¹ e(a + ku) = [k = 0]e(a)`), which is ≥ lower2 by
T5 (`proj_lower`, substitution u ↦ 1 − u, n = −N); the off-line rest is bounded as for lower 1.

Exported helpers: `master_gen`, `base_eq`, `ee_integral`, `line_hasSum`, `re_le_of_hasSum`, `sqrt_add_le'`,
`off_alpha`, `on_alpha`, `max_split_half`, `sqrt_abs_nonneg_fun`, `proj_lower`, `coef_abs_le_one`, `line_B2_sum`.


## Leg 9 (`R6Row`: J1): DONE (2026-12-23 17:15 UTC)

**Proposed change (leg 9), J1 `row_sound`:** not provable as frozen: it has no `u ≠ 0`, `Row.OK` does not exclude
`r.t = 0` (with t = 0 every conjunct of `SideOK` can hold), and C1 `master` (the only route to μ ≤ lineEx) needs
`u ≠ 0`. Proved as `row_sound'` = frozen statement plus `(hu : u ≠ 0)` (header checked by script). J3 has
`u ≠ 0` from `Field69`, so nothing new for the checker. `0 ≤ θ` was NOT needed as a hypothesis: `(1, 1) ∈ boxDirs I₀`
and `Row.chords` give `0 ≤ C_(1,1) ≤ θ`; `0 ≤ P.w, P.p` come from `SideOK`.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R6Row.lean` (imports `R6Split`, `R6Joint`, `R6LedgerDefs`) | 329 | `acd33f008e2218cede09f9199a900b9c983018facc0ae3ffd5f4a0e9ddf4036c` | 0 | 25.0 s | 6655 MB |
| `src/R6CheckRow.lean` | 6 | `5eeb4be2cf7fc7630605384b87428faf26b4bb5ff08b9b8353020bf2ff67ff2f` | 0 | 4.3 s | 6514 MB |

Axioms of `row_sound'`: `[propext, Classical.choice, Quot.sound]`. Uses C1, D3 `split'`, D1/D2 via S_mono, D4
`axis_le'`, E4 `box_le'`, F2 only through the row's own `Row.budget` bound, G1 `line_le`, G2 `far_line`, G3
`line_tail`, A2 `e_bounds`, A4 `R_unit`, A7 `elim5`, T6 `coef_tails`.

Exported helpers: `sum_Icc_shift`, `even_split` (Σ_{n≠0} f = 2Σ_{1..N} f + Σ_{|n|>N} f for even f ≥ 0),
`coef_even`, `U_le`, `axis_tail_le` (the finite forms of `Row.costs` dominate the true sums), `one_one_mem_boxDirs`,
`mem_boxDirs_of`, `rN_dvd`, `classes_int` (N4 for every integer unit residue).

## Leg 8 (`R6Split`: D3, F2, G1): DONE (2026-12-23 16:56 UTC)

F2 `out_le` and G1 `line_le` proved with the sketch's exact names and types (headers compared textually: identical).
D3 proved as `split'` (proposed change below; the header equals the frozen one plus the two hypotheses, checked by
script). No `sorry`, no `maxHeartbeats` option.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R6Split.lean` (imports `R6Costs`, `R6Master`) | 1109 | `a3c13ed4b9f30ba62dba9ca921f544f091485dcbd3e230d680cee50de301e8fb` | 0 | 16.4 s | 6726 MB |
| `src/R6CheckSplit.lean` | 8 | `f08ba4f392d5fa84fa7b1456b1d49ebafc0c857827227bf4c988c933b322263c` | 0 | 4.2 s | 6518 MB |

Axioms of `split'`, `out_le`, `line_le`: `[propext, Classical.choice, Quot.sound]`. Uses builder B's D1 `rho_split`,
F1 `rank_three`, `sqrt_coef_summable`, `coef_abs_le_inv` (R6Costs), A5 `det_dvd'`, A6 `den_multiple` (R6Arith).

Exported helpers (names in no sketch): `rN_pos`, `rN_le`, `rN_neg`, `rN_mul_int` (r(k·v) for k : ℤ ≠ 0),
`alpha_nonneg`, `alpha_le_one`, `alpha_sq` (α² = gcd(Z, i + jR)/Z), `alpha_multiple` (α(k·v) ≤ √|k|/√r(v)),
`clip_nonneg`, `clip_le` (clip ≤ A₁(√|i| + √|j|)), `wt_nonneg`, `max_split1`, `max_split2`, `tsum_prod_gen`,
`tsum_split0`, `summable_le_wt`, `above_sq` (α > clip ⇒ r²(i² + j²) < Z₀), `collinear` (two modes above the clip
have det 0), `prim_dir`, `hasSum_int_even`, `gcd_shift` (gcd(Z, i + jR) = gcd(Z, j + iu), u = R⁻¹ mod Z),
`three_alpha`, `blk` (the block b beyond I, = the `Icc` of `blockMaxSum`), `blk_nonempty`, `le_blockMax`,
`blockMax_nonneg`, `blockMax_le_sum`, `blockMax_summable`, `blockMaxSum_eq`, `blockMaxSum_nonneg`, `block_bound`
(one block: at most two modes above the level V₃, by F1), `side_pos`, `side_both`, `half_bound`, `tsum_ite_nonneg`.

Proof notes. D3: ρ ≤ S + [α − s]₊ (D1) per mode; [α − s]₊ ≤ [min(α, clip) − s]₊ + [α − clip]₊ in the box and
≤ min(α, clip) + [α − clip]₊ outside (s ≥ 0); the base sum via `tsum_mul_tsum_of_summable_norm`. G1: the
alternative `lineEx = 0` when no mixed mode is above the clip; otherwise the direction of one such mode, made
primitive with L ≥ 1, carries every such mode (`collinear`, coprimality); `lineEx` is pushed onto the line by
`Function.Injective.tsum_eq` and bounded termwise, Σ over k ∈ ℤ \ {0} = 2·Σ over k ≥ 1 (`hasSum_int_even`). The
factor bookkeeping of F2 (design defect 3) checks out as frozen: the outer 2·A₁ comes from the two leaders per
block, the inner factor 2 from the two signs of the outer index (blocks on both sides), u′, v′ carry their own 2.
F2 is proved by finite partial sums (`tsum_le_of_sum_le'`), so it needs no summability of `outEx`'s integrand.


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
