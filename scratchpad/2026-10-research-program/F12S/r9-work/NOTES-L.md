# Notes of builder L, round 9 (newest leg first)

## L11 `R9C6Phase` (C6 `phase_main`): DONE (2026-12-23 23:57 UTC, `date -u`), frozen statement, NO hypothesis

**No change to the frozen statement.** `F12S.R9.phase_main` in `src/R9C6Phase.lean` is the sketch's text verbatim
(whitespace-normalised comparison with `sketch/round9/R9Layer.lean`: equal) and has no extra hypothesis:
`phase_main := phase_main_H (fun hm t => tent_shift hm t) series_U2.2.2.1 …`, i.e. the two rule-3 hypotheses of
`phase_main_H` are discharged by compiled suppliers: `hC5` by builder M's C5 `tent_shift` (`R9C5Tent`, frozen
type) and `hK` (`K = Σ_{i≠0} √|i|·Y_i(aTL) ≤ LayerI.C62.KU`) by the third conjunct of builder B's B1 `series_U2`
(`R9B2SplitA`, frozen type). `hsm` (SmallOn) is taken and not used (TL §3 does not need it).

Axioms (`R9CheckL11`, 23:57:30 UTC, exit 0, 5.5 s, 6,558 MB): `phase_main`, `phase_main_H`, `l11_charge`,
`l11_S1_bound`: `[propext, Classical.choice, Quot.sound]`. No `sorry`, `admit`, `native_decide` in any `R9C6Phase*`.

Files (sources of record = `src/`, byte-identical to eventeo `~/research/f12s-r6/src/`; 2,316 lines in all):
| file | sha256 (16) | last compile (UTC) | exit | wall | peak |
|---|---|---|---:|---:|---:|
| `R9C6Phase` (final) | adbbf30888406fdb | 23:57:06 | 0 | 15.3 s | 6,686 MB |
| `R9C6Phase18` | db29feb78a6f6ab6 | 23:47:52 | 0 | 5.1 s | 6,574 MB |
| `R9C6Phase17` | f5d71451c2a8fb34 | 23:45:08 | 0 | 8.2 s | 6,622 MB |
| `R9C6Phase16` | d26177e73e4adb99 | 23:39 | 0 | — | — |
| `R9C6Phase15` | 2828c15d6a8fc10f | 22:50 | 0 | 6.1 s | 6,578 MB |
| `R9C6Phase14` | 1dc2aa4490cbb468 | 23:16:59 | 0 | 6.2 s | — |
| `R9C6Phase13` | f867434e2206a121 | 23:12:39 | 0 | 7.1 s | — |
| `R9C6Phase12` | 9c29ed840aa59e16 | 22:53 | 0 | 25.5 s | 6,708 MB |
| `R9C6Phase11` | 3301e3f4561e9a47 | 22:41 | 0 | 7.5 s | 6,596 MB |
| `R9C6Phase1`–`10` | see the table below | | 0 | | |
| `R9CheckL11` | 18656ea8310b1fd4 | 23:57:30 | 0 | 5.5 s | 6,558 MB |

Slips: one compile ran 216.7 s (> 2 min, 22:42–22:45 UTC); one orphaned `flock` killed by its PID (L1); at 23:58 UTC
one `sha256sum` listing was redirected to `/dev/shm` on ivory for an instant (removed in the same call).

## L11 history (tests, plan, per-part table; kept for the record)

### Tests of the frozen statement against TL §3 (two-lifts PROOF.md) — no falsity found, no primed form planned
- Charge (10) = `qR`: y = σ|P| with σ = 2 − d % 2 (TL: σ = 2 for even d), Δ > 0 ⇔ `r·y²·N³ < M` ✓, the
  exceptions `excB L N (lcm r y)` = TL's (1,1)/H₀ > 24, (1,4)/H₀ > 8, (1,9) ✓. `Δ` uses M, not m: valid because
  `t² ≥ (m/r − N³y²)/L³ ≥ (M/r − N³y²)/L³`. Sign of n: if n < 0 and the parenthesis of (9) were ≤ −m/r, then
  `N³y² ≥ m/r`, contradicting `r y² N³ < M ≤ m`; so the bound holds for both signs (TL's remark) ✓.
- The zero of (9): `zero9` needs L ≤ 2 (hLN gives L ∈ {1, 2}), n ≠ 0, gcd(L, n) = 1, y ≠ 0 (P ≠ 0) ✓; then
  `recover` gives `m | H₀(x − Z)`, so `HZ m x Z ∣ H₀`; with `excB` false, H₀ ≤ 24 (N = 1) or ≤ 8 (N = 4), N = 9
  impossible: `Small4 m x`, contradicting `hS` ✓.
- δ in C1: with c the integer nearest to `PX/m + η`, `t := σm(PX/m + η − c)` is an integer ≡ yX (mod m) and
  `|t| = σ m δ` (exact, no "smallest representative" needed). (9) needs only `m | r(Lx² + n)` (from
  `r(L + nR) ≡ 0`, times x²) and `t ≡ yX` ✓. `m/T ≤ M/T₀` for `T = Tw m ≥ m/20 − 3`, m ≥ M ✓.
- gcd(PX, d) = 1: gcd(P, d) = 1 since `P ≡ k u₀/g (mod d)`, gcd(u₀, r) = 1 (C7); gcd(X, d) = 1 since d | r | m ✓.
- Lean `Pz`/`inner62` against TL: P/d = j + v₀/d with v₀ = (k u₀ mod r)/gcd(k, r) = {k u₀/r}·d ✓; k = 0: d = 1,
  P = j, (0, 0) omitted ✓; `wt k N` = 2x_{kN} (conjugate pair (−kL, −kn): H even, fejQ(−γ, −γc) = fejQ(γ, γc)) ✓;
  P = 0 at k ≥ 1 (r | k) → `qR = 1` ✓.
- Tails: k > 32 needs `x_j ≤ 1/(π|j|)` and `Y_l ≤ Y/l²` and Σ_{k≥33} k⁻³ ≤ 1/(2·32²) ✓; |j| > R₀ needs both
  arguments ≥ |j| − 32L − 1 (0 ≤ v₀/d < 1, 0 ≤ kL/m < 1) and `H(t) ≤ 1/(π² a t²)`, Σ_{j>R₀}(j−c)⁻⁴ ≤ 1/(3(R₀−c)³) ✓.
- `Cc`: axes (r(i,0) ≥ m/|i|, r(0,j) ≥ m/|j|) and EVERY √r/T term (off-line, line, origin aliases: total weight
  ≤ w + u) ✓; `Dc·√(r·max(L,N))` = (6): off the line `m | r·r(i,j)·(Lj − ni)` (pure algebra, any (i,j)) ✓.
- `hsm` (SmallOn) is NOT needed by C6 (only §2 uses it); harmless.
- R: A1 gives its own R′ (∃); R′ ≡ R (mod m) (both invert x²), and `rN m R L n`, `u₀` depend on R mod m only:
  prove the conclusion for R′ and transfer (`l11_rN_congr`, `l11_u0_congr`).
- Degenerate: r = 1 → u₀ = 0, d = 1 for every k; L + nR ≡ 0 → r = 1 ✓; (2, 1) has no zero ✓.

### Plan (helper statements; each file < 2 min)
- **`R9C6Phase1`** (arithmetic + one line mode): `l11_fejQ_tent` (fejQ as a Lumen tent), `l11_fejQ_lemmaC`
  (`fejQ T (A/d) β ≤ 1/√d + √d/T` for gcd(A, d) = 1), `l11_T_ratio` (`m/T ≤ M/T₀`), `l11_t_of_delta`,
  `l11_zero_excluded` (zero of (9) ⇒ excB true, via zero9, recover, hS), **`l11_charge`**: for d = r/gcd(k, r),
  P with gcd(P, d) = 1 and `P·m = d·(k(L + nR) + s·m)`: `fejQ (Tw m) (PX/d) ((PX/d)(k₀ + 1/m)) ≤
  qR L N r |P| d / √d + √d/Tw m`.
- **`R9C6Phase2`** (line sum): for each k ∈ [0, 32] the alias sum over s of `x_{kN} H(ξ)H(kL−ξ) fejQ` ≤ the
  finite `Σ_{|j| ≤ R₀}` of `inner62` (C5 `tent_shift` as hypothesis) + its |j| > R₀ tail + the √d/T part;
  conjugate pairing for k < 0; tail k > 32.
- **`R9C6Phase3`** (off-line): Σ over (i, j) off the line of `x_j Y_i ρ_T(r(i,j))` ≤ the axis and (6) parts of
  `Cc`, `Dc`; √r/T total ≤ √M(w+u)/T₀.
- **`R9C6Phase`** (assembly): A1 at (wR, hR), aTL; split the A1 sum into origin aliases, line modes, off-line
  modes; series bounds (u, D₁ by `R8STest.u_le_uU`, `u1_le_u1U`; K by B1 `series_U2` (3rd conjunct) as
  explicit hypothesis until `R9B2Split` is DONE); C5 `tent_shift` explicit until `R9C5Tent` is DONE.

### Proved / left (update after every compile; 22:07 UTC)
| file | lines | sha256 (16) | compile (UTC) | exit | wall | peak | contents |
|---|---:|---|---|---:|---:|---:|---|
| `R9C6Phase1` | 149 | 29d8d213e6e5cf74 | 21:36 | 0 | 7.2 s | 6,583 MB | `l11_lemmaC`, `l11_T_bounds`, `l11_rN_dvd`, `l11_rN_pos`, `l11_HZ_le`, `l11_zero_excluded` |
| `R9C6Phase2` | 184 | a6ccd4dd9724f4d1 | 22:06 | 0 | 26.1 s | 6,639 MB | `l11_line_div`, `l11_distZ`, `l11_arith10`, `l11_castR`, **`l11_charge`** (TL (8)–(10) + zero of (9) for one alias) |
| `R9C6Phase3` | 118 | 3ddb93fd6bed1caa | 21:55 | 0 | 9.6 s | 6,592 MB | `l11_le_abs`, `l11_inv_sqrt`, `l11_line_dvd`, `l11_axis_j_dvd`, `l11_offline_pt` |
| `R9C6Phase4` | 107 | 92b298d1363129f2 | 22:03 | 0 | 6.6 s | 6,584 MB | `l11_b` (def), `l11_hasSum_prod`, `l11_ite_hasSum`, `l11_b_hasSum`, `l11_b_nonneg`, `l11_off_le` |
| `R9C6Phase5` | 138 | dd9cb0ad9dc149ee | 22:10 | 0 | 9.8 s | 6,616 MB | `l11_cube_tele`, `l11_tail3_partial`, `l11_tail3`, `l11_four_tele`, `l11_tail4_partial`, `l11_Hs_le` |
| `R9C6Phase6` | 116 | 3fc6d296e84dd213 | 22:26 | 0 | 7.2 s | 6,594 MB | `l11_alias_int`, `l11_alias_real` (ξ + kL/m = (s + c) + v₀/d, c = 0 at k = 0), `l11_P_coprime` |
| `R9C6Phase7` | 109 | c1cc9a8b27b9dbb0 | 22:28 | 0 | 8.2 s | 6,610 MB | `l11_qR_bounds`, `l11_Hs_le_of`, `l11_tail4_nat`, `l11_tail4_summable`, `l11_tail4_int` |
| `R9C6Phase8` | 139 | 1306f144bb48a0d9 | 22:30 | 0 | 18.0 s | 6,606 MB | `l11_C5Type` (def: C5's frozen type), `l11_G` (def: the j-summand), `l11_G_nonneg`, `l11_G_le_inner` (C5 → `inner62`), `l11_G_tail` |
| `R9C6Phase9` | 99 | ab1a7d37790d49dd | 22:31 | 0 | 7.8 s | 6,598 MB | `l11_aR_eq`, `l11_Icc_map`, `l11_jsum` (Σ_j G ≤ Σ_i inner62 + 2/(3π⁴a²(R₀−32L−1)³)) |

| `R9C6Phase10` | 109 | 95b0f0a90f53f06a | 22:31 | 0 | 8.8 s | 6,599 MB | `l11_rN_dvd_m`, `l11_charge_t`, `l11_Hs_eps`, **`l11_line_alias`** (one alias of the mode ±k(L, n) ≤ `l11_G(±s + c)` + its √d/T) |

| `R9C6Phase11` | 0 | 3301e3f4561e9a47 | 22:41 | 0 | 7.5 s | 6,596 MB | `l11_R_unique`, `l11_gcd_shift`, `l11_rN_congr`, `l11_u0_congr`, `l11_coef_le`, `l11_Y_le`, `l11_xR_eq`, `l11_line_weights` |
| `R9C6Phase12` | 141 | 9c29ed840aa59e16 | 22:53 | 0 | 25.5 s | 6,708 MB | `l11_term` (def: A1's summand), `l11_fejQ_nonneg`, `l11_fejQ_le_one`, `l11_alias1`, `l11_term_nonneg`, `l11_term_le_xY`, `l11_sqrt_d_le`, **`l11_line_mode`** (mode εk(L,n), 1 ≤ k ≤ 32) |
| `R9C6Phase15` | 59 | 2828c15d6a8fc10f | 22:50 | 0 | 6.1 s | 6,578 MB | `l11_cube_summable`, `l11_kseries` (even series over ℤ with a cubic tail) |

Slip (22:42–22:45 UTC): one compile of `R9C6Phase12` ran 216.7 s under the lock (over the two-minute rule;
a `tsum` reindexing hit a `maxHeartbeats 1000000` defeq timeout); fixed by abstracting the summand first.

Lesson: `exact_mod_cast` from ℤ to ℝ of an inequality mentioning `LayerI.C62.M` inside the big proof caused a
KERNEL deep recursion (elaboration fine); moving the cast into the generic lemma `l11_castR` fixed it.

**State 23:08 UTC:** parts 13 (off-line per mode), 14 (`l11_main`, `l11_on_mode`, `l11_origin`), 16 (constants,
`l11_on_line`), 17 (`l11_main_series`, `l11_S1_bound`: A1's mode sum ≤ Σ main + Σ l11_b + √m/T·(w + u − wY₀)),
18 (`l11_line_weights'`, `l11_wt_succ`) and the final `R9C6Phase` (**`phase_main_H hC5 hK`**, the frozen type after
the two explicit hypotheses) are written and in their first compile round.

**Left (the remaining plan, in order; kept for the record):**
1. `R9C6Phase6` (line modes, one k): for k ∈ ℤ, `e = gcd(|k|, r)`, `d = r/e`; with `(L + nR) = g·q`, `m = g·r`,
   `q = u₀ + r·c₁`: `ξ + kL/m = j + v₀/d` with `v₀ = (|k|u₀ mod r)/e` (`Pz`'s), `j = s + c_k`; gcd(jd + v₀, d) = 1
   (from C7). Then per alias: term ≤ `x_{|k|N}·H(ξ)H(kL−ξ)·(qR(|P|, d)/√d + √d/T)` by `l11_charge`. For k < 0
   reindex s ↦ −s (H even, |P| equal). Split |j| ≤ R₀ (C5 `tent_shift` → `inner62`) / |j| > R₀ (`l11_Hs_le`,
   `l11_tail4_partial`, both signs, c = 32L + 1); k > 32 by `x_j ≤ 1/(π|j|)`, `Y_l ≤ Y/l²`, `l11_tail3`.
2. `R9C6Phase7` (assembly): A1 (`masterTL`) at (wR, hR) = (.08499, .015009), `a = aTL`; its R′ ≡ R (mod m)
   (`rN`, `u₀` depend on R mod m only); per alias bound `≤ x·HH·(β + √m/T)` with β = `1/√r(i,j)` off the line
   (`l1_mode`, `rho_le`), `qR/√d` on it (`l11_charge`), origin aliases = k = 0 row; √-part total ≤ `√M(w+u)/T₀`;
   off-line β by `l11_b` (`l11_b_hasSum`); u, D₁ by `R8STest.u_le_uU/u1_le_u1U`; K by B1 (3rd conjunct, explicit
   hypothesis until `R9B2Split` is DONE); C5 explicit until `R9C5Tent`; witnesses uR = u, D1R = D₁, KR = K.

## L1 `R9A1Master` (A1 `masterTL`, A2 `master_agg`): DONE (21:20 UTC, from date -u), frozen types, no hypothesis

**No change to a frozen statement.** `masterTL` and `master_agg` have the frozen types of
`sketch/round9/R9Layer.lean` verbatim (whitespace-normalised text compared by script) and NO hypothesis:
each is a one-liner from its `_H` form applied to track N's `nm_expansion : NMExpansion` (`R8NExpand`, builder K,
director's word 21:18 UTC). The `_H` forms (`hE : NMExpansion` explicit) stay in the file.

| file | lines | sha256 | compile (UTC, in lock) | exit | wall | peak |
|---|---:|---|---|---:|---:|---:|
| src/R9A1Master.lean (imports `R9Defs`, `R8NMaster`, `R8NTent`, `R8NMasterFinal`) | 280 | a583babab4e05dc81a37556c5ef46d2ae3a3666757b6e431abb731cfdb2da24b | 21:19:43–21:19:55 | 0 | 11.4 s | 6,605 MB |
| src/R9CheckL1.lean (axioms) | 10 | 76a2fe7e86cc8ae8e29be715185bcaf408168cd4cda094ca59ac6945b4763983 | 21:20:40–21:20:46 | 0 | 5.6 s | 6,542 MB |

Axioms: `masterTL`, `master_agg`, `masterTL_H`, `master_agg_H`, `l1_agg`, `l1_mode`, `l1_fejQ_eq`:
`[propext, Classical.choice, Quot.sound]`; `l1_gN_one`: `[propext, Quot.sound]`. No `sorry`, `native_decide`,
`admit`. One deprecation warning (`if_neg` in a `simp only` list), harmless. Four earlier compiles exited 1
(`l1_fejQ_eq`: `rfl` and `congr` timed out at whnf because `fejQ`'s `δ` is cast ℝ→ℂ as a whole while `nmFq`
casts the leaves; fixed by `congrArg` to the summand, `push_cast`, `ring_nf`). One of my queued `flock` waits
(PID 78453) was orphaned by an ssh timeout and killed by me by PID before it ran.

Consumers: L11 (`R9C6Phase`) imports `R9A1Master` and uses `masterTL`/`master_agg` directly.

### Earlier state of L1 (kept for the record): the `_H` forms, tests and proof route

**No change to a frozen statement.** Both are proved under rule 3 as `masterTL_H hE` and `master_agg_H hE`, with
`hE : F12S.R8.NMExpansion` (track N, `R8NMaster.lean`) as the one explicit hypothesis; after `hE` the types are the
frozen ones of `sketch/round9/R9Layer.lean`, verbatim (checked by script: whitespace-normalised text equal).

**Open hypothesis and who discharges it:** `hE : NMExpansion` (the expansion of SL (6) as a vanishing triple
series; track N, the builder now proving it). Group T is NOT a hypothesis here: `alias_sum`, `Ycoef_hasSum`,
`xw_evenW` from `R8NTent` are supplied directly. Final one-liners once a supplier `nm_expansion` exists:
`theorem masterTL … := masterTL_H nm_expansion …`, `theorem master_agg … := master_agg_H nm_expansion …`.

**Tests before proving (design §2.3 side conditions against the hypotheses):**
- A1 = `master_alias_H` at `g = gN m x = 1` (`l1_gN_one`: a unit has `gcd(m, x²) = 1`). Its extra hypotheses
  are derived: `16·10⁶ ≤ m` from `10⁹ ≤ m`; `w + h < 1` and `harc` at `g = 1` from `w + h < 1/10 − 5/16·10⁶`;
  `1 ≤ gN`. `ha2` is A1's own hypothesis. The let-bound `F γ` of track N is `fejQ (Tw m) γ (γ(k₀ + 1/m))`
  definitionally (`l1_fejQ_eq`). No falsity possible: A1 is a specialisation.
- A2 at `a = aTL`: `ha2` is `1/(m+1) ≤ 1/10⁹`, true for `m ≥ 10⁹` (strict at `m = 10⁹`). `Y₀ = Ycoef aTL 0 =
  2aTL/3 = Y0TL` by definition. The right side is a convergent series (summability proved, so the `tsum` is not a
  junk 0): each term ≤ `2·Y_i·x_j` (`ρ ≤ 2` from `nm_rho_le_two`, `m ≤ T²`). `rN m R` = track N's
  `rN (m / gcd(m, x³)) R` since `gcd(m, x³) = 1`. The origin alone (all other weights 0) gives `w(2a² − Y₀) ≤ 0`,
  consistent with A1 at the origin: `w a² ≤ w(Y₀ − a²)` (T1 at `i = 0`). No window parameter in either statement.

**Proof of A2 (`l1_agg`, generic in `m, T, a, w, h`):** origin aliases `s ≠ 0`: `nmFq ≤ 1`
(`nm_Fq_le_one`), then `Σ_{s≠0} w H(s)H(−s) = w(Y₀ − a²)` (T1 at `g = 1, β = 0, i = 0`,
`tsum_eq_add_tsum_ite`); modes `(i, j) ≠ 0`: `l1_mode` (Lemma C via `nm_mode_bound`, read against the exact
`nm_mode_alias` with `cU = |coef|`, `c₁ = c₂ = 0`, `g = 1`) and T1 at `β = jR/m`; then `tsum_le_tsum` twice.

Exported (prefix `l1_`): `l1_gN_one`, `l1_fejQ_eq`, `l1_mode`, `l1_agg`.
