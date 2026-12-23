# Notes of builder G, round 8 (newest leg first)

## Track N

### N7 (`R8NLines`): DONE (2026-12-23 20:57 UTC, `date -u`); `hLines` is discharged

No change to a frozen statement. `LineBoundsNB` is my own definition from N6 and is unchanged.

**Exported** (namespace `F12S.R8`, `src/R8NLines.lean`, imports `R8NB`):
```
theorem lineBounds_of (r : RowNB) (hh : (0 : ℝ) < r.h) (hw : (0 : ℝ) ≤ r.w) : LineBoundsNB r
theorem lineBounds_ledger {rows} (hL6 : LedgerNB rows) : ∀ r ∈ rows, LineBoundsNB r      -- from side's 0 < h ≤ w
theorem c12_66_of_ledger'' {rows} (hL6 : LedgerNB rows) (hMaster : MasterSLStmt) : <the frozen C12.66 statement>
    := c12_66_of_ledger' hL6 hMaster (lineBounds_ledger hL6)
```
No table and no rational data are used, from B's `R8NYw` or from round 6. Everything is closed form.

**Inputs:**
- `|coef w h j| ≤ w` (`nl_coef_le_w`, needs `w ≥ 0`), `≤ 1/(π|j|)` (`nl_coef_le_inv`), `≤ 1/(π²hj²)` (round 6
  `coef_abs_le`).
- `0 ≤ Ycoef aNB i ≤ Y/i²` with `Y = 1/(2π²aNB²)` (N1 `Ycoef_bounds`, `aNB ≤ 1/2`).
- Three series, each proved by induction on its partial sums:
  - `Σ_{K≥1} √K/K² ≤ 3`: partial sums `≤ 3 − 2/√N`, step `1/b³ ≤ 2/a − 2/b` with `b² − a² = 1`.
  - `Σ_{K≥1} K⁻³ ≤ 5/4`: partial sums `≤ 5/4 − 1/(2N²)` from `N = 2`, step `K⁻³ ≤ ½((K−1)⁻² − K⁻²)`.
  - `Σ_{K≥65} K⁻² ≤ 1/64`: telescoping `1/(K−1) − 1/K`.

**Margin check, with the numbers** (`K = k + 1`; each line is "bound needed vs bound proved"):

| part | per-term bound | series bound used | result vs `lines`' constant |
|---|---|---|---|
| far, `L ≥ 65` | `√K·w·Y/(K²L²) = (wY/L²)·√K/K²` | `Σ √K/K² ≤ 3` (true value `ζ(3/2) ≈ 2.612`) | `2·Ser ≤ 6wY/L² ≤ 6wY/65²`: exactly the stated `6`, with 13% slack in the true sum |
| far, `|n| ≥ 65` | `√K·(1/(π²hK²n²))·Y/K² ≤ (Y/(π²hn²))·K⁻³` | `Σ K⁻³ ≤ 5/4` (true value `ζ(3) ≈ 1.202`) | `2·Ser ≤ 2·(5/4)·Y/(π²h·65²) ≤ 2·(7/5)·Y/(π²h·65²)`: `1.25 ≤ 1.4` |
| tail, `k ≥ 64` | `√K·(1/(πK|n|))·Y/(K²L²) = (Y/(πL²|n|))·√K/K³ ≤ (Y/(πL²|n|))/(8K²)` (`√K ≥ 8`) | `Σ_{K≥65} K⁻² ≤ 1/64` | tail `≤ Y/(πL²|n|·512)` vs the stated `4Y/(3πL²|n|·512)`: `1 ≤ 4/3` |

The first 64 terms are exactly `Σ_{k=1}^{64} √k·xw(kn)·yw(kL)` (re-indexed); the series is summable by the `K⁻³`
bound.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8NLines.lean` | 350 | `c598d59760496911b3591dd9fde08b3f609dd9b76995ac787aa64841dbff9691` | 0 | 18.9 s (20:57:24) | 6,645 MB |
| `src/R8NCheckLines.lean` | 10 | `08eb1bc97eabdeaf6fe8ea39483d0f71960143275361244b7fac60d380e8baca` | 0 | 5.5 s (20:57:52) | 6,541 MB |

Axioms of `lineBounds_of`, `lineBounds_ledger`, `c12_66_of_ledger''`: `[propext, Classical.choice, Quot.sound]`.

#### FOR THE ASSEMBLY (updated 20:58 UTC; supersedes the paragraph under N6)

The last step of track N is one line:

    c12_66_of_ledger'' (rows := rowsNB) ledgerNB_holds
      (fun hm hA hx1 hxm hg hL hh hhw hw1 harc => master_SL hm hA hx1 hxm hg hL hh hhw hw1 harc)

- `ledgerNB_holds : LedgerNB rowsNB` comes from builder H (N5) and B's N5b.
- `master_SL` comes from builder A (N3).
- Nothing else is open in N6 or N7.

`R7M3`: at 20:57:57 UTC `build/R6M3.olean` still did not exist; not compiled.

### N6 (`R8NB`): DONE against explicit hypotheses (2026-12-23 20:50 UTC, `date -u`)

**Rule-5 change (first): `nb_row_sound'` = frozen `nb_row_sound` + `(hd27 : r.d ≤ 27)`.**

Why it is needed: `split_G` needs `√Z/T ≤ S` with `Z = ⌊m/d⌋` and `T = ⌊(⌈m/10⌉ − 5)/2⌋`, for every `m ≥ 16·10⁶`.
`RowNB.side` gives this only at `m = M` (`√Z₀/T₀ ≤ S`).

- The step to every `m` is `ZT_le`, which proves `⌊m/d⌋·799997² ≤ Z₀·T²`. It splits on `k = Z − Z₀`:
  - `k = 1` needs `1/Z₀ ≤ 2/T₀`, i.e. `d ≲ 40`.
  - `k ≥ 2` needs `d·Z₀ ≥ M − 26`.
- For large `d` (e.g. `d ≈ 1000`, still allowed by `side`) the step is false just after the first jump of
  `⌊m/d⌋`, unless `S` happens to have slack.
- `r.d ≤ 27` is a decidable fact about the row. `c12_66_of_ledger'` obtains it from round 6's `gd_rows`, so its
  conclusion is the frozen one; only rule-3 hypotheses are added there.
- `hw` and `hh` are not used.

**Statements** (namespace `F12S.R8`, `src/R8NB.lean`, imports `R8NPorts`, `R8NTent`, `R8NSpacing`):
```
def MasterSLStmt : Prop      -- ∀-closed form of the sketch's master_SL (all binders and the conclusion verbatim)
def LineBoundsNB (r : RowNB) : Prop   -- for every primitive (L, n), L ≥ 1, n ≠ 0, with Ser = Σ'_k √(k+1)·xw((k+1)n)·yw((k+1)L):
    Ser ≤ Σ_{k=1}^{64} √k·xw(kn)·yw(kL) + 4Y/(3πL²|n|·64·8);
    64 < L → 2·Ser ≤ 6·w·Y/65²;   64 < |n| → 2·Ser ≤ 2Y·(7/5)/(π²·h·65²);   Y = 1/(2π²aNB²)
theorem nb_row_sound' (r) (hOK) … (hB) (hd27 : r.d ≤ 27) (hMaster : MasterSLStmt) (hLines : LineBoundsNB r) :
    <the frozen conclusion>
theorem c12_66_of_ledger' {rows} (hL6 : LedgerNB rows) (hMaster : MasterSLStmt)
    (hLines : ∀ r ∈ rows, LineBoundsNB r) : <the frozen statement>
```
Helpers: `ZT_le` (above) and `classes_int` (`r.classes`, stated for `v ∈ range q`, extended to every
`v : ℤ` coprime to `q` by reducing `v` mod `q`).

**Degenerate and vacuous instances checked:**
- `rows = []`: `LedgerNB.complete` is false, so `c12_66_of_ledger'` is vacuous.
- A row with every cap 0: the conclusion `rN ≤ 0` is impossible, so the theorem says such a row (with `OK`)
  forces branch (i); `lines` with cap 0 is still a real inequality.
- A missing direction (`getD 0`): `chords` demands `0 < Ulo = 0`, so the row fails `OK`.
- The proof is by contradiction from `master_SL`:
  `w·a²/g ≤ origin + modes ≤ loss + base + axis + box + out + line`, with `line < μ`, against `budget`'s last
  conjunct.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8NB.lean` | 358 | `d8babb07cb3a672b8e6a51878e4a81898a5e6463d8b58f047a0a9ab671923253` | 0 | 24.0 s (20:49:10) | 6,644 MB |
| `src/R8NCheckNB.lean` | 11 | `18f0537962cbf08276f90b099d9e22aa2f67df64e9aa4dc634445ad6a8e691ae` | 0 | — (20:50) | 6,541 MB |

Axioms of `ZT_le`, `classes_int`, `nb_row_sound'`, `c12_66_of_ledger'`: `[propext, Classical.choice, Quot.sound]`.
`nb_row_sound'` carries `set_option maxRecDepth 20000 in` (membership in `boxDirs INB` hit the default depth).

#### FOR BUILDER H

`nb_row_sound'` consumes `hOK : r.side ∧ r.chords ∧ r.classes ∧ r.budget ∧ r.lines` with the definitions of `R8Defs`
exactly as they stand. Land each soundness theorem as `checkX … = true → r.X` for `X` = `side`, `chords`,
`classes`, `budget`, `lines` (or one theorem giving the five-way conjunction), and `LedgerNB rowsNB` as usual.
What is used of each field:
- `side`: all nine conjuncts, in their `ℚ`/`ℝ` forms.
  - `2·INB² < Z₀` gives `64·d < m` (for `loss_le'`) and `2 ≤ Z₀`.
  - `√Z₀/(M/20−3) ≤ S` and `1/(4√(M/20−3)) ≤ b₀` are used at `m = M` only.
- `chords`: for every `D ∈ boxDirs 64`, all six conjuncts (with `s = S − b₀`). `0 ≤ θ` is derived from `D = (1, 1)`.
- `classes`: as frozen (`v ∈ range q`, `Nat.Coprime v q`, the sum in `ℚ`).
- `budget`:
  - `ub` is not used.
  - `loss…≤ lossUb` is used verbatim.
  - The two `∀ {Z R}, r.Z₀ ≤ Z → IsCoprime R Z → …` conjuncts are used at `Z = m/d` and the master's `R`.
  - The last inequality is used verbatim.
  - The analytic conjuncts (axis, tail, and `base`'s tsums) are proved by builder B's N5b, not by a Boolean check.
- `lines`: the two far inequalities and the per-direction cap inequality, verbatim (after `dsimp` of `Y`).
- Every row also needs `d ≤ 27`, which `LedgerNB.complete`'s seven `(g, d)` give.

#### FOR THE ASSEMBLY (one line per leg)

- `hMaster : MasterSLStmt` is discharged by builder A's `master_SL` (N3, `R8NMaster`):
  `fun hm hA hx1 hxm hg hL hh hhw hw1 harc => master_SL hm hA hx1 hxm hg hL hh hhw hw1 harc`.
- `hL6 : LedgerNB rowsNB` is discharged by builder H (N5).
- `hLines : ∀ r ∈ rowsNB, LineBoundsNB r` is IN NO LEG. It is round 6's `line_tail`/`far_line` for the NB weights
  (`|coef w h j| ≤ min(w, 1/(π|j|), 1/(π²hj²))`, `Ycoef ≤ Y/i²` from N1). Written estimates: `Σ k^{-3/2} ≤ 2.62`
  (6 vs 5.24), `Σ k^{-7/2} ≤ 1.13` (1.4), tail `∫₆₄ k^{-5/2} = 2/(3·512)` (half the stated term). A proposed leg N7,
  `R8NLines`, `lineBounds_of (hh : 0 < h) (hw : 0 ≤ w) : LineBoundsNB r`, about 1 leg.
- Already used directly, nothing left: G1–G4 (`R8NPorts`), group T (`R8NTent`), `loss_le'` (`R8NSpacing`), round 6
  `R_unit`, `gd_rows`.

`R7M3`: at 20:50:24 UTC `build/R6M3.olean` still did not exist; not compiled.

### N2 (`R8NPorts`: G1–G4): DONE (2026-12-23 20:29 UTC, `date -u`)

No change to a frozen statement: `split_G`, `box_le_G`, `out_le_G`, `line_le_G` have the sketch's headers verbatim
(compared by script, whitespace-normalised). All four are proved; nothing is open.

**Check of the design's claim (§2.5)** that the proofs use `coef` only through what `EvenW` gives, except in
`far_line`/`line_tail`: it is TRUE for `split'`, `out_le` and `box_le'` (they use summability, `√|n|`-summability,
`coef_neg`, nonnegativity, and in `split'` the value `coef w h 0 = w`, which is `x 0` in the G form, so the
round-6 hypotheses `0 ≤ P.w`, `0 ≤ P.p` are not needed). It is FALSE in one place: `line_le`'s summability step uses
`|coef p c n| ≤ 1` (`coef_abs_le_inv`). The port replaces it with `y_i ≤ Σ' y`, which `EvenW` gives (nonnegative
and summable). The statement is unchanged.

**Degenerate values** (each statement is proved, so these are consistency checks):
- `x ≡ 0`: every `…ExG` is 0. G1's right side is `0 + 0`; G4 takes the left disjunct or a right side ≥ 0.
- `y` a single spike at `i ≠ 0`: `EvenW` forces a second spike at `-i`. With a single spike at `0` only the axis
  term is nonzero.
- `I = 0`: `boxDirs 0 = ∅` and `boxExG = 0`, so G2's right side is `θ·log₂ Z₀ + Σ max 0 (…) ≥ 0` by `hθ`. G3
  assumes `1 ≤ I`.
- `Z₀ = Z`: allowed by every `Z₀ ≤ Z` hypothesis; no step needs strictness.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8NPorts.lean` (imports `R8Defs`, `R6Split`, `R6Joint`) | 929 | `6857986b21d68338362b0bf9282c47dd3b1748d9ea7c8089bb0a62745909e17e` | 0 | 27.7 s (20:28:35) | 6,706 MB |
| `src/R8NCheckPorts.lean` | 9 | `3a85039d239c693a709d14bfd39ec1c80810857eb3029cd8cf1728282c7bbf67` | 0 | 5.7 s (20:29:48) | 6,519 MB |

Axioms of all four: `[propext, Classical.choice, Quot.sound]`. Two compiles of `R8NPorts` (G1+G2 alone at 20:26, then
all four), both exit 0.

Exported helpers (namespace `F12S.R8`, in no sketch): `wtG_nonneg wtG_summable summable_le_wtG chordG even_natAbs
clipped_dirG boxFG boxFG_neg boxExG_half half_eq_dirsG`. Round 6's generic lemmas (`rho_split`, `joint'`,
`side_both`, `half_bound`, `collinear`, `prim_dir`, `alpha_multiple`, …) are used as they are, not copied.

`R7M3`: at 20:29:53 UTC `build/R6M3.olean` did not exist; not compiled (no waiting, as instructed).

### N0 (`R8Defs`): DONE (2026-12-23 20:23 UTC, `date -u`)

`src/R8Defs.lean` = `cp` of `sketch/round8/R8Defs.lean`, byte-identical, no change needed; 165 lines, sha256
`977d96dd7328adbc26c759d9473c96b1b3c6a76836da04b2185d833637c2bb7f` (= the design's `977d96dd7328adbc`). No theorem,
no `sorry` (the word occurs only in the header comment, l. 8). Compile 20:23:13–20:23:19 UTC, exit 0, 6.2 s,
6,534 MB, empty log. `build/R8Defs.olean` exists.

## Leg S3 (`R8SRanks`): DONE (2026-12-23 20:13 UTC, `date -u`) — `hS3` of `test_sep'` is discharged

No change to a frozen statement (S3 has none in the sketch); builder A's `S3Est` (defined in `R8STest`) is TRUE as
he wrote it and is proved with exactly his definition. Degenerate values checked: `a ≤ 0` makes `S3Est` vacuous
(`1/Z ≤ a` fails); the proof needs `0 < h`, `0 < c`, `0 ≤ p ≤ 1` (for `p > 1` the tail term of `CU` has
`min(p, 1 − p) < 0`, so these are needed); `w` is free.

**Exported statements** (namespace `F12S.R8.S`, file `src/R8SRanks.lean`, imports `R8STest`):
```
theorem s3est {w h p c a : ℝ} (hh : 0 < h) (hc : 0 < c) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) : S3Est w h p c a
theorem s3est_row {w h p c : ℝ} (Qp : ℕ) (hh : 0 < h) (hc : 0 < c) (hcp : c ≤ p) (hp1 : p + c < 1) :
    S3Est w h p c (7 * Qp ^ 2 / M55)                                  -- = A's hS3, from T1's own hypotheses
theorem test_sep_full … : <the frozen test_sep plus (hfM : 2 < f * M55)>  -- = test_sep' … hfM (s3est_row Qp hh hc hcp hp1)
theorem rank_four {Z : ℕ} (hZ : 0 < Z) (y₁ y₂ y₃ y₄ B : ℤ) (h12 : y₁ < y₂) (h23 : y₂ < y₃) (h34 : y₃ < y₄)
    (hB : y₄ - y₁ ≤ B) : 27 * (G(y₁) * G(y₂) * G(y₃) * G(y₄) : ℤ) ≤ Z * B ^ 6     -- G(y) = Int.gcd Z y
```
So consumers of T1 use `test_sep_full` (or `test_sep' … (s3est_row …)`); no open hypothesis remains in T1.

Proof (divisor-ranks §1): for a finite set of modes, sum over the address index `n` outside and the cell index
`l` inside (`summable_of_sum_le`, `Real.tsum_le_of_sum_le`). At fixed `n ≠ 0` the cells are cut into the central
block `|l| ≤ 40` and blocks `40 + 80i < ±l ≤ 120 + 80i` (`bkey`); in each block `block_sum` charges ranks one and
two at `A·max y(l² + n²)^{1/4}`, rank three at `U + (V − U)·max y`, the rest at `U`, using `card_V` (≤ 2 cells
above `V`: `rank_three` of round 6) and `card_U` (≤ 3 above `U = min(V, (a³L⁶/27)^{1/8})`: `rank_four`, or
`rank_three` when `U = V`). Block values: central `Cc n` (`zc` for `|n| ≤ 4096`, using `y_l ≤ 1/(π|l|)` for
`25 ≤ |l| ≤ 40`; `min(p,1−p)·√|n|·(1 + 40²/4096²)` beyond), outer `Yb0`, `Yb1` (the `sup'` of `b0U`, `b1U` for the
first 50 blocks; telescoping `tau0`, `tau1` beyond, summing to at most the tails of `b0U`, `b1U`), with
`(l² + n²)^{1/4} ≤ √|l| + √|n|`. Then `Σ x_n·Cc n ≤ CU`, `Σ x_n ≤ uU`, `Σ √|n| x_n ≤ u1U` (A's `u_le_uU`,
`u1_le_u1U`; round 6's `coef_tails` at 4096).

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8SRanks.lean` | 1123 | `e262158ce9e077b59fd96ee2a45cbe015ca0a4ec8b0776594bff90a5468409cd` | 0 | 51.8 s (20:11:51) | 6,796 MB |
| `src/R8SCheckRanks.lean` | 14 | `37bf29a9219e5903520b9cf708412186c9198cba751dbf14b77427f75ab5b4ae` | 0 | 5.7 s (20:12:54) | 6,539 MB |

Axioms of `rank_four`, `block_sum`, `s3est`, `s3est_row`, `test_sep_full`: `[propext, Classical.choice,
Quot.sound]`. The check file also contains `example … : S3Est w h p c (7 * Qp ^ 2 / M55) := s3est_row …`.

Exported helper names (in no sketch; namespace `F12S.R8.S`): `quad_dvd rank_four kap gcd_gt cV_nonneg cV_pow6
cW_nonneg cW_pow8 no_three no_four step_min three_lt four_lt card_V card_U block_sum bkey bkey_diam bkey_zero
bkey_out y_eq_xc y_le_inv abs_sin_pl_le y_le_min rp4 le_of_pow4 sfun_le Cc tau0 tau1 Yb0 Yb1 tau0_sub tau1_sub
tele_le xcN_nonneg sup80_nonneg tau0_pos tau1_pos tau0_anti tau1_anti Yb0_nonneg Yb1_nonneg Yb0_sum key_ineq Yb1_sum
natAbs_cast_le cen_y cen_ys out_y Mb Ybk b2_nonneg Cc_nonneg Mb_nonneg Ybk_nonneg blk_bounds sum_natAbs_le
sum_ite0_le Ybk_sum Mb_sum fin_u fin_u1 fin_tail fin_CU inner_le fin_outer s3est s3est_row test_sep_full`.

Rule notes: 6 compiles of `R8SRanks` (3 with errors, fixed), each under one minute; on ivory only text edits (one
`python3 -I` string replacement, one `sed`, both sub-second); nothing of mine left running on
eventeo; files written only in `F12S/r8-work/src/` and this note (and `~/research/f12s-r6/src/`, `build/`, `logs/`
for my two files).
