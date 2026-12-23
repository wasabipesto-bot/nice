# NOTES-H (round 8, builder H), newest leg first

## Track N

### Leg N5 (NB checker, soundness, 7 rows, `LedgerNB`): IN PROGRESS (started 20:24 UTC)

#### (b) Generator and the seven rows' data: DONE (20:33 UTC, eventeo `~/research/f12s-r6/gen-h8/`, 45 s total)

`gen/genNB.py` (sha256 `b8a7edface3beaab`), exact arithmetic mirroring the planned checker; summary copied to
`gen/nbH/out/summaryNB.txt`. Columns in ppm (NB's §5 table in brackets):

| (g,d) | loss | base | axis | tail | joint | μ [NB] | max cap [NB max r] | max L, N with cap > 0 | dirs with cap 0 |
|---|---:|---:|---:|---:|---:|---:|---:|---|---:|
| (3,3) | 64 | 4002 | 42 | 1208 | 8897 | 4787 [4778] | 591 [222] | 4, 8 | 2506/2519 |
| (4,4) | 94 | 3408 | 53 | 1101 | 9787 | 4558 [4549] | 822 [260] | 5, 8 | 2507 |
| (4,8) | 94 | 2410 | 147 | 1356 | 12101 | 2893 [2886] | 2042 [340] | 6, 8 | 2503 |
| (7,7) | 195 | 2393 | 108 | 831 | 10474 | 4999 [4992] | 707 [210] | 5, 4 | 2510 |
| (8,8) | 237 | 2320 | 136 | 824 | 10478 | 5006 [5001] | 672 [198] | 5, 4 | 2511 |
| (9,9) | 284 | 2121 | 168 | 749 | 9750 | 5927 [5924] | 389 [142] | 4, 2 | 2514 |
| (9,27) | 284 | 1225 | 972 | 1046 | 13470 | 2003 [2009] | 3408 [276] | 7, 8 | 2505 |

main term `w·a²/g = 18999.995` ppm; `side` and both far conditions of `lines` hold in every row; every slope `C`
fits 53 bits (packed 64 per direction). The tail is with block length 64 (forced by `out_le_G` at `I = 64`); NB
took the best of 32…256, hence (9,27) is 6 ppm below NB. Caps are the crude ones of `lines` (remark 2): up to
3408, but only directions with `L ≤ 7`, `N ≤ 8` keep a cap > 0 (as in NB).
Class data (box 64, 1073 prime powers ≤ 8192 with 5 ∤ q, 2519 directions `N > 0`): 5,322,946 signed memberships
in all classes (the shared certificate lists all of them, as round 6's `certQ`), 2,621,536 in classes of size ≥ 2,
1,311,593 after the mirror halving (the per-row walk). At round 6's measured 160 µs per walked member: ≈ 210 s
per row for N4 alone (3 pieces of ≤ 90 s per row).

#### FOR BUILDER B (leg N5b): the range and form of my data (20:40 UTC; director's split of 20:3x)

- **Index range:** every table has `i, j = 1 … 4096` (chords use indices `≤ 64`, lines `k·L, k·N ≤ 64·64 = 4096`,
  masses, moments, block maxima and the axis sum run through 4096, envelope beyond). Box `I = 64`; block maxima in
  blocks of 64: block `b` = `[65 + 64b, 128 + 64b]`, `b = 0 … 62` from the table, `b ≥ 63` by the envelope.
- **No lower sine bound is needed for `y`.** My `y` table is the envelope `ys_i = ⌈Yc/i²⌉` (grid `D = 2^64`),
  with ONE rational check `Yc·2·piLoN²·7999999² ≥ D·piDen²·16000000²` (i.e. `Yc/D ≥ 1/(2π²aNB²) = Y`). Its
  soundness is `Ycoef aNB i ≤ Y/i² ≤ ys_i/D` from YOUR `Ycoef_bounds` (frozen), which I import. The true `Y_i` is
  `(1 ± 1.3·10⁻⁷)/(π²a i²)`, so the envelope loses nothing measurable. A `yUbQ` with a lower sine is not needed by
  me (do it only if you want it for something else).
- **What I would like from you, stated for an arbitrary weight `c : ℤ → ℝ`** with `EvenW c`, a table
  `v : ℕ → ℝ` with `c j ≤ v j` for `1 ≤ j ≤ 4096`, and an envelope `c n ≤ K/n²` for `n ≠ 0` (`0 ≤ K`)
  (round 6's `tl_mass`, `tl_mom`, `tl_up`, `tl_blockMax`, `tl_tele_blk2/32` in `r6-work/src/R6Check69SoundT.lean`,
  re-done for box 64):
  (B1) `Σ'_{n≠0} c n ≤ 2·Σ_{j≤4096} v j + 2K/4096`;
  (B2) `Σ'_{n≠0} √|n|·c n ≤ 2·Σ_{j≤4096} √j·v j + 4K/64`  (I pass `√j·v j ≤ sq_j·xs_j/D²`);
  (B3) `Σ'_{j:ℕ} c (64 + 1 + j) ≤ Σ_{65≤j≤4096} v j + K/4096`;
  (B4) `blockMaxSum c 64 ≤ Σ_{b<63} β b + K/(64·4033)` for any `β` with `c j ≤ β b` on block `b`;
  (B5) `blockMaxSum (fun j => √|j|·c j) 64 ≤ Σ_{b<63} β' b + K/2032` likewise (`1/(32√4033) ≤ 1/2032`);
  (B6) axis: `∀ Z₀ > 0, s ≥ 0`: `Σ'_{n≠0} c n·[√(|n|/Z₀) − s]₊ ≤ 2·Σ_{j≤4096} v j·[√(j/Z₀) − s]₊ + 4K/(64√Z₀)`;
  (B7) `axis_le_G` (type above in this file, round 6's `axis_le'` for `EvenW` weights).
  With (B1)–(B7), `out_le_G` and `Ycoef_hasSum` I assemble `budget` myself; if you prefer to state the two analytic
  conjuncts directly, the rational data are: `tailUb/D ≥ (2A(2·BMx·Ky + 2·BMsx·Vy) + V·upx·Vy) +
  (2A(2·BMy·Hx + 2·BMsy·Ux) + V·upy·Ux)` with `A = A1/D ≥ Z₀^(−1/4)`, `V = V3/D ≥ (64³/(4Z₀²))^(1/6)`,
  `Ux = 2·sx/D + 2Kx/4096`, `Hx = 2·sxq/D² + 4Kx/64`, `BMx = sbm/D + Kx/(64·4033)`, `BMsx = sbms/D² + Kx/2032`,
  `upx = 2·sx65/D + 2Kx/4096` (and the same with `y`, `Ky`); `Kx = piDen²·hd/(piLoN²·hn)` (`|coef| ≤ 1/(π²h j²)`),
  `Ky = Yc/D`; `axisUb/D ≥ (2aNB/3)·axU(x) + w·axU(y)`, `axU = 2·Σ_j xs_j·(sq_j·iZ − sN·D)₊/D³ + 4K·iZ/(64·D)`,
  `iZ/D ≥ 1/√Z₀`, `sN/D = S − b₀`.

#### (a) Statements of the pieces, their hypotheses, and the degenerate tests (written 20:30 UTC, `date -u`)

**No defect found in `R8Defs` (no primed form needed for N5).** Each field of `RowNB` was tested at degenerate
and vacuous instances (below); none is undecidable-by-ledger or false at NB's data. Two remarks for N6 (not N5):

1. `side` bounds `S` below by `√Z₀/T₀` with the FLOOR `Z₀ = ⌊M/d⌋`; for `d = 3, 7, 9, 27` (`d ∤ 16·10⁶`) this is
   smaller than NB's `√(M/d)/T₀`. N6 needs `√(m/d)/T ≤ S` for the actual `Z = m/d`, `T = ⌊(⌈m/10⌉ − 5)/2⌋`.
   Checked numerically (exact integers, `gen/nbH/zcheck.py`, ivory, 2 s): `⌊m/d⌋·T₀² ≤ Z₀·T²` for every
   `m ∈ [M, M + 2·10⁶)` and all seven `d`, and beyond that `√(m/d)/(m/20 − 3)` decreases; so `side` as frozen
   suffices, but N6 has to prove this integer monotonicity (the continuous bound `T ≥ m/20 − 3` alone FAILS by a
   relative `(2ε − 1)/Z₀` for `ε = frac(M/d) > 1/2`, i.e. `d = 9, 27`).
2. `lines` uses the crude bound `(2/√(cap+1))·(Σ_{k≤64} √k x y + tail)` (no `gcd(k, r)`, no subtraction of the
   chord part `√k c_P` that `cap.py` uses). It is always satisfiable (take `cap` large), so it cannot fail; but its
   caps are LARGER than NB's printed ones (`l ≤ 7`, `n ≤ 8`, `r ≤ 340`). Measured per row in (b) below. Whoever
   uses C12.66's caps downstream (`c12_67`, `c12_68`) must use the ledger's caps, not NB's.

Degenerate and vacuous instances (field by field):
- missing direction in `dirs`: `Bd = Cd = Ulo = 0`, `cap = 0`; `chords` then needs `0 < Ulo` (false): the row FAILS
  (builder F's finding 3, confirmed). `lines` with cap 0 needs `2·(series) < μ`: a real claim, not vacuous.
- missing prime power in `H`: `Hq = 0`; `classes` needs every class sum `≤ 0`, i.e. all its `Cd = 0`; `budget`
  counts `(0 − θ)₊ = 0`. Consistent; the checker lists every prime power anyway (`H` aligned with `ppN`).
- every cap 0: legitimate (all box directions excluded), decided by `lines`.
- empty `dirs`: `chords` fails at every `D ∈ boxDirs 64` (nonempty). `rows = []`: `LedgerNB.complete` fails.
- `d ∤ 16·10⁶`: `Z₀` is a floor; see remark 1. `d = 0` would give `Z₀ = 0` and `side`'s `2·64² < Z₀` fails.
- `θ`: `budget` uses `θ·log₂ Z₀` with `θ ≥ max Cd ≥ 0` by `chords`; `Hq − θ` truncated. Fine.
- `μ ≤ 0`: excluded by `side` (`0 < μ`).
- `budget`'s `(2a/3 − a²/g)`: positive for `g ≥ 2` at `aNB`; the checker checks `3a² ≤ 2ag` before subtracting.
- `xw 0 = |coef w h 0| = |w| = w` (w > 0 by `side`), `yw 0 = Ycoef aNB 0 = 2aNB/3` exactly (definition).

#### Planned statements (namespace `F12S.R8.NC`; encoded row `RowNc`, decoder `decN : RowNc → RowNB`)

Shared data checked once: `sq` (4096 square-root certificates), `ppN` (prime powers `≤ 8192`, `5 ∤ q`), the
x-tables `TabN` (one per distinct `(w, h)`: g = 3, 4, 7, 8, 9), the y-table (envelope `Yc/(D i²)`), the class
certificate `clsN` (box 64, port of round 6's `R6Check69N4`).

| piece | file | statement (shape) | explicit hypotheses | discharged by |
|---|---|---|---|---|
| side | `R8NCheckSoundSide` | `sideOKN r = true → (decN r).side` | none | — |
| chords | `R8NCheckSoundChords` | `tabNOK… → chordsOKN … r = true → (decN r).chords` | `hYb` = N1 `Ycoef_bounds` (frozen type) | N1 (builder B, `R8NTent`) |
| classes | `R8NCheckSoundClasses` | `ClsCertN ppN clsN → classesOKN clsN r = true → (decN r).classes` | none | — |
| budget | `R8NCheckSoundBudget` | `… budgetOKN … r = true → (decN r).budget` | `hYb`, `hYs` = N1 `Ycoef_hasSum`, `hxe` = N1 `xw_evenW`, `hye` = N1 `yw_evenW`; `out_le_G` (N2, DONE: imported); `hax` = `axis_le_G` (below) | N1; `axis_le_G`: NOT ASSIGNED in the leg table (round 6's `axis_le'` for `EvenW` weights): I prove it myself if time allows, else it stays a hypothesis |
| lines | `R8NCheckSoundLines` | `… linesOKN … r = true → (decN r).lines` | `hYb` | N1 |

`axis_le_G` (my type, modelled on round 6's `axis_le'`):

    ∀ {Z Z₀ : ℕ} {R : ℤ} (x y : ℤ → ℝ), EvenW x → EvenW y → Z₀ ≤ Z → 0 < Z₀ → IsCoprime R (Z : ℤ) → ∀ s : ℝ,
      axisExG x y s Z R ≤ y 0 * ∑' j : ℤ, (if j = 0 then 0 else x j * max 0 (√(|j|/Z₀) − s)) +
                          x 0 * ∑' i : ℤ, (if i = 0 then 0 else y i * max 0 (√(|i|/Z₀) − s))
