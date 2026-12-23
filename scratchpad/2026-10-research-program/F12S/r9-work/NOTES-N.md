# NOTES-N (builder N, round 9), newest leg first

**FOR L12 (builder J):** B3 `round_caps` and B4 `short_line` are compiled with their FROZEN types (no primed
form, no hypothesis). Discharge in E1: `(@fun rounds hok hne hf hl => @short_line rounds hok hne hf hl)` for
`l12_ShortLine` (compiled as an `example` in `R9CheckL8.lean`). Import `R9B4Line`.

## Follow-on: `c12_65o` narrowed to m < 10⁹ by `c12_62` — DONE (22:31 UTC, date -u)

**Finding first: the claim is right, and the narrowing is total, not partial.** The package's `c12_65o :
Lumen.UnitPairs.Ordinary` (`conj12s/Lumen/Shifts.lean`; field of `Remaining11` … `Remaining15`) is
`∀ m x (Z : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → Z ∈ [1, -1, 2, -2] →
((|Z| = 1 ∧ HZ m x Z ≤ 100) ∨ (|Z| = 2 ∧ HZ m x Z ≤ 64)) → ¬ Long (m + 1) x`. It concerns units only, and its
conclusion is exactly `c12_62`'s (`∀ m x, 10⁹ ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → ¬ Long (m + 1) x`). For
m ≥ 10⁹ it is therefore an instance of `c12_62` whatever Z and H_Z are (the Z/H conditions are extra
hypotheses and are dropped). No side condition is needed. At the boundary, m = 10⁹ goes to `c12_62`
(`10 ^ 9 ≤ m`) and the remaining part is `m < 10 ^ 9`. So nothing of `c12_65o` is left above 10⁹.
**The narrowed hypothesis** (`F12S.R9.Field65oSmall`):
`∀ m x (Z : ℤ), 16000000 ≤ m → m < 10 ^ 9 → 1 ≤ x → x < m → Nat.Coprime x m → Z ∈ ([1, -1, 2, -2] : List ℤ) →
((Z.natAbs = 1 ∧ HZ m x Z ≤ 100) ∨ (Z.natAbs = 2 ∧ HZ m x Z ≤ 64)) → ¬ Long (m + 1) x`.
The Lean step uses only the two field types, so it does not depend on the written record. The design's Part 4
says "C12.65 (b)'s recorded proof above 10⁹ is C12.62"; I did not re-read C12.65 (b)'s own text
(`contrib/lumen/unit-residuals/`) beyond that sentence.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R9Follow65o.lean` (imports `R9Defs`, `Shifts`) | 37 | `0c4231938a003ac4310a8e9dd0c9c7e09114606674cd69fe700cfcbbb7e07291` | 0 | 6.2 s (22:31 UTC) | 6,532 MB |
| `src/R9CheckFollow65o.lean` | 8 | `153c9e24de6f358bfb637eed1bd403fb68c0c13df05b398d77530e96ec40e818` | 0 | 5.9 s | 6,522 MB |
| `pkg/F12S/Remaining15n.lean` (DRAFT, not compiled: imports `F12S.Remaining15`, which waits for `R9M3`) | — | — | — | — | — |

`c12_65o_of_small : Field62 → Field65oSmall → Lumen.UnitPairs.Ordinary`, plus the converse
`small_of_c12_65o` (nothing is strengthened). Axioms: `[propext]` for both. `Field62` is `R9Defs`'s, which
`R9M3H` uses too. In `Remaining15n`, `c12_65o` is replaced in place by `c12_65oS : F12S.R9.Field65oSmall`, and
`c12_65o := c12_65o_of_small F12S.R9.c12_62_M3 R.c12_65oS`.

**README draft (two sentences):** "With `c12_62` replaced by its numeric ledger, the hypothesis `c12_65o`
(C12.65 (b), ordinary cases) is NARROWED to moduli 16·10⁶ ≤ m < 10⁹: from 10⁹ on it is an instance of
`c12_62`. It is narrowed, not discharged, and it remains a hypothesis; the package remains a Lean check of the
assembly of conjecture 12, not a Lean proof of conjecture 12."

## L8 `R9B4Line1`, `R9B4Line` (B3 `round_caps`, B4 `short_line`) — DONE (22:28 UTC, date -u)

**No change to a frozen statement.** Both proved exactly as in `sketch/round9/R9Layer.lean` (type match by
`example`s in `R9CheckL8.lean`, binders copied verbatim).

| file | lines | sha256 | compile (UTC, in lock) | exit | wall | peak |
|---|---:|---|---|---:|---:|---:|
| `src/R9B4Line1.lean` (imports `R9B2SplitA`): B3 + helpers | 416 | `4c54685276377246b0c400303ba61e3485d475cabebd8bec527069d73f38514e` | 22:14:14–22:14:40 | 0 | 26.1 s | 6,645 MB |
| `src/R9B4Line.lean` (imports `R9B4Line1`, `R9A1Master`, `R9B2Split`): B4 | 299 | `a6c417e9a0243e3caa8fcadf6152216bd1a6cfb51e72605b958f33ec8bd5bf70` | 22:25:58–22:26:10 | 0 | 11.9 s | 6,621 MB |
| `src/R9CheckL8.lean` | 68 | `6b0ff827153f762bfa4f7e54716b02d47137181737d796df3b9cbf9452e06f00` | 22:28:32–22:28:38 | 0 | 6.1 s | 6,565 MB |
| `gen/l8_test.py` (ivory, < 2 s) | 27 | `acfbc196d8d614c8cb4979e77ca719dec69d149309f4ab86684319a0a74e3837` | — | 0 | — | — |

Axioms of `round_caps`, `short_line_H`, `short_line`: `[propext, Classical.choice, Quot.sound]`. No `sorry`,
`admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`, `unsafe`. Suppliers used as compiled: A2
`master_agg` (L1), B1 `series_U2` and B2 `split_TL` (L2, builder B, DONE 22:13 UTC), round 6's `prim_dir`,
`det_dvd'`, `axis_den`, `rN_pos`, `coef_abs_le`, `coef_neg`, N1's `Ycoef_bounds`. `short_line_H` (B2 as the
explicit hypothesis `l8_SplitTL`) stays in the file; `short_line` is its one-line discharge by `split_TL`.

Exported helpers (`F12S.R9.l8_*`): envelopes `l8_x_le_w`, `l8_x_le_inv`, `l8_y_le`, `l8_y_nonneg` (private copies
of N7's, so `R8NLines` is not imported); series `l8_ser_three`, `l8_ser_cube`, `l8_ser_tail`, `l8_Icc_range`;
terms `l8_f` (B3's summand verbatim), `l8_g`, bounds `l8_g_farL`, `l8_g_farN`, `l8_g_tail`, `l8_f_summable`,
`l8_tail_le`, `l8_le_line7`, `l8_line7_nonneg`, `l8_capOf_eq`, `l8_dir_case`; B4: `l8_SplitTL` (def),
`l8_Tw`, `l8_coprime`, `l8_axis`, `l8_collinear`, `l8_line`, `l8_le_foldr`, `l8_nextD2`, `l8_coef_abs`,
`l8_u_nonneg`, `l8_D1_nonneg`, `l8_K_nonneg`, `l8_b0_nonneg`, `l8_b1_nonneg`, `l8_one_round`, `short_line_H`.

Compile history: `R9B4Line1` failed twice (a `ring` on inverses of sums, an `nlinarith`, and "maximum recursion
depth" at applications of the round's direction field; fixed by `l8_dir_case` and `maxRecDepth 100000`, as in
`R9B2SplitA`); `R9B4Line` and the check file compiled at the first attempt. Nothing of mine left running on
eventeo; no orphaned `flock`.

### Earlier log of L8 (kept)
#### L8 — IN PROGRESS (started 21:58 UTC, date -u)

### Tests of the frozen statements (before proving) — no falsity found, no primed form planned
- B3 against TL §2/§5 and `Round62.OK`: the hypothesis `hμ` is μ ≤ (2/√r)·S, S = Σ_{K≥1} √gcd(K,r)·x_{KN}·Y_{KL}.
  * far L ≥ 33: (2/√r)√gcd(K,r) ≤ 2√K/... ≤ 2√K (r ≥ 1), x ≤ w, Y_{KL} ≤ Y/(KL)², Σ K^{-3/2} ≤ 3: line ≤ 6wY/33²,
    which OK's field `2·w2·YTL·3/33² < μ` excludes. far N ≥ 33: x_j ≤ 1/(π²h j²), √K ≤ K, Σ K⁻³ ≤ 5/4 < 7/5:
    line ≤ 2Y(5/4)/(π²h·33²) < OK's `2·YTL·(7/5)/(π²h2·33²)`. So far directions are vacuous (contradiction).
  * L, N ≤ 32: e = find? or the default ⟨L,N,0,0⟩, capOf = e.cap in both cases. r ≤ cap: done. cap < r ≤ rmax:
    S ≤ line7(√gcd(·,r)) (k ≤ 128 termwise with Y ≤ YTL/(kL)²; tail k ≥ 129: √gcd ≤ √k, x ≤ 1/(πkN),
    Σ_{k≥129} k^{-5/2} ≤ 1/(11·128) ≤ 4/(3·128·11)), contradiction with OK. r > max(cap, rmax): S ≤ line7(√·) and
    2/√r ≤ 2/√(max+1): contradiction.
  * Degenerate: round with no directions → every coprime (L,N) ≤ 32 must be excluded by the √k clause at r ≥ 1
    (OK demands it; consistent). k = 128 is in line7's finite part, 129 starts the tail. r = 1 fine.
- B4: R from A2 `master_agg` (w2, h2: w + h = .099999 < 1/10 − 5/16·10⁶); IsCoprime R m from R·x² ≡ 1. Line:
  small vectors are pairwise collinear (det_dvd' + Lagrange, as round 6 `collinear`), axes are never small
  (axis_den: m ≤ |i|·r), so the line is (L, n) with L ≥ 1, n ≠ 0 (`prim_dir`); no small vector → (1, 1).
  T = Tw m ≥ m/20 − 3 (equality at m = 10⁹). Each round: OK.1 at the true series values (B1 bounds, all ≥ 0)
  + A2 + B2 give μ ≤ line; B3 gives r ≤ cap. Induction over the rounds: round 0 has D2 = 0; round k+1 has
  D2 = nextD2(round k) ≥ cap·max(L,N) ≥ r·max(L,N) (the direction is listed since cap ≥ r ≥ 1).
- Numeric check `gen/l8_test.py` (ivory, < 2 s): envelopes x ≤ min(w, 1/(πj), 1/(π²hj²)), Y_i ≤ Y/i²; tail
  Σ_{k≥129} k^{-5/2} = 4.58e-4 ≤ 1/(11·128) = 7.10e-4 ≤ 9.47e-4; Σ k^{-3/2} = 2.61 ≤ 3; Σ k⁻³ = 1.20 ≤ 5/4;
  Tw m ≥ m/20 − 3 at six m.

### Plan (helpers, prefix l8_)
- `R9B4Line1` (imports `R9B2SplitA`): coefficient envelopes `l8_x_le_w`, `l8_x_le_inv` (copies of N7's, generic),
  `l8_y_le`; series `l8_ser_three`, `l8_ser_cube`, `l8_ser_tail` (Σ 1/(k+129)² ≤ 1/128); `l8_f` the term;
  `l8_f_le_g`, `l8_summable`; `l8_farL`, `l8_farN`; `l8_le_line7` (S ≤ line7 G for √gcd ≤ G on 1..128);
  `l8_line7_nonneg`; `l8_capOf_eq`; **B3 `round_caps`**.
- `R9B4Line` (imports `R9B4Line1`, `R9A1Master`): `l8_SplitTL` (B2's frozen type as a Prop, rule 3),
  `l8_Tw`, `l8_coprime`, `l8_collinear`, `l8_axis_not_small`, `l8_line`, `l8_one_round`, `l8_nextD2`,
  **`short_line_H`** (B4 with `hB2 : l8_SplitTL`), and the one-line final `short_line` once `split_TL` is DONE.

### Open hypotheses (rule 3)
- B2 `split_TL` (builder B, `R9B2Split`, not DONE at start: `R9B2SplitT` has a `sorry`). B1 `series_U2` is
  compiled in `R9B2SplitA` and used directly. A2 `master_agg` (L1, DONE) used directly.

### Proved / left
- Written: `src/R9B4Line1.lean` (B3 + helpers), `src/R9B4Line.lean` (B4 as `short_line_H`), `src/R9CheckL8.lean`.
- Compile log of `R9B4Line1`: two rounds of fixes (a `ring` on inverses of sums, an `nlinarith`); a "maximum
  recursion depth" at the application of the round's direction field (`hex r hcon hrm`, `hd.1`) — the
  direction case is moved into the helper `l8_dir_case` and `maxRecDepth` raised to 100000 (as `R9B2SplitA`).
